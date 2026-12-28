; routines for the player's collection and decks in the save data.
; card IDs are 2 bytes everywhere, except in the decks in SRAM (see PACKED_DECK_SIZE).

; ---- packed decks

; input:
;	hl = pointer to the low byte of the card in position b (0-59) of a packed deck
; output:
;	a = high byte of its card ID (0 or 1)
GetPackedDeckCardHighByte:
	push hl
	push bc
	ld a, b
	and 7
	inc a
	push af
	; hl += DECK_SIZE - b + b / 8
	ld a, b
	srl a
	srl a
	srl a
	sub b
	add DECK_SIZE
	ld c, a
	ld b, 0
	add hl, bc
	pop af
	ld b, a
	ld a, [hl]
.loop_shift
	dec b
	jr z, .got_bit
	rrca
	jr .loop_shift
.got_bit
	and 1
	pop bc
	pop hl
	ret

; unpacks a deck to a $0000-terminated list of card IDs
; input:
;	hl = packed deck cards
;	de = where to write the list (2 * (DECK_SIZE + 1) bytes)
UnpackDeck::
	push hl
	push de
	push bc
	ld b, 0
.loop_cards
	call GetPackedDeckCardHighByte
	ld c, a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, c
	ld [de], a
	inc de
	inc b
	ld a, b
	cp DECK_SIZE
	jr nz, .loop_cards
	xor a
	ld [de], a
	inc de
	ld [de], a
	pop bc
	pop de
	pop hl
	ret

; packs a list of DECK_SIZE card IDs
; input:
;	hl = list of card IDs
;	de = where to write the packed deck cards (PACKED_DECK_SIZE bytes)
PackDeck::
	push hl
	push de
	push bc
	push hl
	ld b, DECK_SIZE
.loop_low_bytes
	ld a, [hli]
	inc hl
	ld [de], a
	inc de
	dec b
	jr nz, .loop_low_bytes
	pop hl
	inc hl
	ld b, DECK_SIZE
.loop_groups
	ld c, $80 ; this bit is shifted out after 8 cards
.loop_high_bytes
	ld a, b
	or a
	jr z, .got_bit ; no more cards, fill with 0
	dec b
	ld a, [hli]
	inc hl
	rrca
.got_bit
	rr c
	jr nc, .loop_high_bytes
	ld a, c
	ld [de], a
	inc de
	ld a, b
	or a
	jr nz, .loop_groups
	pop bc
	pop de
	pop hl
	ret

; adds a to the count of each card of a packed deck
; input:
;	hl = packed deck cards
;	bc = table of counts by card ID (wTempCardCollection or sCardCollection)
;	a = amount to add for each card (1 or -1)
AddPackedDeckToCounts::
	ld [wPackedDeckAmount], a
	ld a, c
	ld [wPackedDeckCounts + 0], a
	ld a, b
	ld [wPackedDeckCounts + 1], a
	push hl
	push de
	push bc
	ld b, 0
.loop_cards
	call GetPackedDeckCardHighByte
	ld d, a
	ld a, [hli]
	ld e, a
	or d
	jr z, .next_card ; no card in this position
	push hl
	ld hl, wPackedDeckCounts
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	ld a, [wPackedDeckAmount]
	add [hl]
	ld [hl], a
	pop hl
.next_card
	inc b
	ld a, b
	cp DECK_SIZE
	jr nz, .loop_cards
	pop bc
	pop de
	pop hl
	ret

; counts how many copies of a card are in a packed deck
; input:
;	hl = packed deck cards
;	de = card ID
; output:
;	a = number of copies
;	carry set if there are none
CountCardInPackedDeck::
	push hl
	push bc
	lb bc, 0, 0
.loop_cards
	ld a, [hl]
	cp e
	jr nz, .next_card
	call GetPackedDeckCardHighByte
	cp d
	jr nz, .next_card
	inc c
.next_card
	inc hl
	inc b
	ld a, b
	cp DECK_SIZE
	jr nz, .loop_cards
	ld a, c
	pop bc
	pop hl
	or a
	ret nz
	scf
	ret

; counts the cards of a packed deck that aren't in wTempCardCollection.
; the cards that are there get subtracted from it
; input:
;	hl = packed deck cards
; output:
;	a = number of missing cards
;	carry set if there are any
CountMissingCardsOfPackedDeck::
	push hl
	push de
	push bc
	lb bc, 0, 0
.loop_cards
	call GetPackedDeckCardHighByte
	assert LOW(wTempCardCollection) == 0
	add HIGH(wTempCardCollection)
	ld d, a
	ld a, [hli]
	ld e, a
	ld a, [de]
	and CARD_COUNT_MASK
	jr z, .missing
	dec a
	ld [de], a
	jr .next_card
.missing
	inc c
.next_card
	inc b
	ld a, b
	cp DECK_SIZE
	jr nz, .loop_cards
	ld a, c
	pop bc
	pop de
	pop hl
	or a
	ret z
	scf
	ret

; sorts a $0000-terminated list of card IDs, from lowest to highest
; input:
;	hl = list of card IDs
SortCardIDList::
	push hl
	push de
	push bc
.loop_positions
	ld a, [hli]
	ld e, a
	ld a, [hld]
	ld d, a
	or e
	jr z, .done
	push hl
	inc hl
	inc hl
; find the lowest ID from this position on, moving the others down
.loop_cards
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .got_lowest
	ld a, c
	sub e
	ld a, b
	sbc d
	jr nc, .loop_cards
	; bc < de, so swap them
	dec hl
	ld [hl], d
	dec hl
	ld [hl], e
	inc hl
	inc hl
	ld e, c
	ld d, b
	jr .loop_cards
.got_lowest
	pop hl
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	jr .loop_positions
.done
	pop bc
	pop de
	pop hl
	ret

; ---- collection

_GetAmountOfCardsOwned::
	push de
	push bc
	call EnableSRAM
	ld de, 0 ; total
	ld hl, sDeck1Cards
	ld b, NUM_DECKS
.next_deck
	call IsPackedDeckEmpty
	jr c, .skip_deck
	ld a, DECK_SIZE
	call .AddAToTotal
.skip_deck
	push de
	ld de, sDeck2Cards - sDeck1Cards
	add hl, de
	pop de
	dec b
	jr nz, .next_deck
	; de = DECK_SIZE * (no. of non-empty decks)
	ld hl, sCardCollection
	ld bc, CARD_COLLECTION_SIZE
.next_card
	ld a, [hli]
	bit CARD_NOT_OWNED_F, a
	call z, .AddAToTotal
	dec bc
	ld a, c
	or b
	jr nz, .next_card
	call DisableSRAM
	ld l, e
	ld h, d
	pop bc
	pop de
	ret

.AddAToTotal
	add e
	ld e, a
	ret nc
	inc d
	ret

_GetCardCountInCollectionAndDecks::
	push hl
	push de
	push bc
	call EnableSRAM
	ld hl, sDeck1Cards
	lb bc, 0, NUM_DECKS
.next_deck
	call CountCardInPackedDeck
	add b
	ld b, a
	push de
	ld de, sDeck2Cards - sDeck1Cards
	add hl, de
	pop de
	dec c
	jr nz, .next_deck
	; all decks done
	ld hl, sCardCollection
	add hl, de
	ld a, [hl]
	bit CARD_NOT_OWNED_F, a
	jr nz, .done
	add b ; if card seen, add b to count
.done
	and CARD_COUNT_MASK
	call DisableSRAM
	pop bc
	pop de
	pop hl
	or a
	ret nz
	scf
	ret

_GetCardCountInCollection::
	push hl
	call EnableSRAM
	ld hl, sCardCollection
	add hl, de
	ld a, [hl]
	call DisableSRAM
	pop hl
	and CARD_COUNT_MASK
	ret nz
	scf
	ret

_CreateTempCardCollection::
	call EnableSRAM
	ld hl, sCardCollection
	ld de, wTempCardCollection
	ld bc, CARD_COLLECTION_SIZE
	call CopyDataHLtoDE
	ld hl, sDeck1Name
	ld c, NUM_DECKS
.next_deck
	ld a, [hl]
	or a
	jr z, .skip_deck ; skip if empty name (empty deck)
	push hl
	push bc
	ld bc, sDeck1Cards - sDeck1Name
	add hl, bc
	ld bc, wTempCardCollection
	ld a, 1
	call AddPackedDeckToCounts
	pop bc
	pop hl
.skip_deck
	ld de, sDeck2Name - sDeck1Name
	add hl, de
	dec c
	jr nz, .next_deck
	call DisableSRAM
	ret

_AddCardToCollection::
	push hl
	push de
	push bc
	push de
	call _CreateTempCardCollection
	pop de
	call EnableSRAM
	ld hl, wTempCardCollection
	add hl, de
	ld a, [hl]
	and CARD_COUNT_MASK
	cp MAX_AMOUNT_OF_CARD
	jr nc, .already_max
	ld hl, sCardCollection
	add hl, de
	ld a, [hl]
	and CARD_COUNT_MASK
	inc a
	ld [hl], a
.already_max
	call DisableSRAM
	pop bc
	pop de
	pop hl
	ret

; how many of each card AddAllCardsToCollection makes sure that the player has, decks included
DEF ALL_CARDS_AMOUNT        EQU 4
DEF ALL_CARDS_BASIC_ENERGY  EQU 40 ; GRASS_ENERGY to PSYCHIC_ENERGY

AddAllCardsToCollection::
	call _CreateTempCardCollection
	call EnableSRAM
	ld de, 1
.loop_cards
	ld c, ALL_CARDS_BASIC_ENERGY
	cp16 PSYCHIC_ENERGY + 1
	jr c, .got_amount
	ld c, ALL_CARDS_AMOUNT
.got_amount
	ld hl, wTempCardCollection
	add hl, de
	ld a, [hl]
	and CARD_COUNT_MASK
	ld b, a
	ld a, c
	sub b
	jr z, .next_card
	jr c, .next_card
	ld b, a ; how many are missing
	ld hl, sCardCollection
	add hl, de
	ld a, [hl]
	and CARD_COUNT_MASK
	add b
	ld [hl], a
.next_card
	inc de
	cp16 NUM_CARDS + 1
	jr c, .loop_cards
	jp DisableSRAM

_RemoveCardFromCollection::
	push hl
	call EnableSRAM
	ld hl, sCardCollection
	add hl, de
	ld a, [hl]
	and CARD_COUNT_MASK
	jr z, .zero
	dec a
	ld [hl], a
.zero
	call DisableSRAM
	pop hl
	ret

_GetCardAlbumProgress::
	push hl
	call EnableSRAM
	ld bc, NUM_CARDS
	ld hl, sCardCollection + SCEPTILE_LV64
	bit CARD_NOT_OWNED_F, [hl]
	jr z, .next1
	dec bc ; if SCEPTILE_LV64 not owned
.next1
	ld hl, sCardCollection + SNEASEL_EX
	bit CARD_NOT_OWNED_F, [hl]
	jr z, .next2
	dec bc ; if SNEASEL_EX not owned
.next2
	push bc
	ld de, 0
	ld hl, sCardCollection
	ld bc, CARD_COLLECTION_SIZE
.next_card
	bit CARD_NOT_OWNED_F, [hl]
	jr nz, .skip
	inc de ; if this card owned
.skip
	inc hl
	dec bc
	ld a, c
	or b
	jr nz, .next_card
	call DisableSRAM
	pop bc
	pop hl
	ret

; ---- save data from before card IDs had 2 bytes
