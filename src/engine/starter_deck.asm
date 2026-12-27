; adds the chosen starter deck to the player's first deck configuration
; and also adds to the collection its corresponding extra cards
; input:
; - a = starter deck chosen
;   $0 = Torchic
;   $1 = Mudkip
;   $2 = Treecko
_AddStarterDeck:
	add a
	ld e, a
	ld d, 0
	ld hl, .StarterCardIDs
	add hl, de
	ld a, PLAYER_TURN
	ldh [hWhoseTurn], a
	ld a, [hli] ; main deck
	add 2
	push hl
	ld hl, sDeck1
	call CopyDeckNameAndCards
	pop hl
	call SwapTurn
	ld a, [hli] ; extra deck
	add 2
	call LoadDeck
	call SwapTurn

; wPlayerDeck = main starter deck
; wOpponentDeck = extra cards
	call EnableSRAM
	ld de, wPlayerDeck
	ld c, DECK_SIZE
.loop_main_cards
	call .GetNextCardInCollection
	res CARD_NOT_OWNED_F, [hl]
	dec c
	jr nz, .loop_main_cards

	ld de, wOpponentDeck
	ld c, 30 ; number of extra cards
.loop_extra_cards
	call .GetNextCardInCollection
	res CARD_NOT_OWNED_F, [hl]
	inc [hl]
	dec c
	jr nz, .loop_extra_cards
	call DisableSRAM
	ret

; output:
;	hl = entry in sCardCollection of the card ID at de
;	de += 2
.GetNextCardInCollection
	ld hl, sCardCollection
	ld a, [de]
	inc de
	add l
	ld l, a
	ld a, [de]
	inc de
	adc h
	ld h, a
	ret

.StarterCardIDs
	; main deck, extra cards
	db TORCHIC_AND_FRIENDS_DECK_ID, TORCHIC_EXTRA_DECK_ID
	db MUDKIP_AND_FRIENDS_DECK_ID,   MUDKIP_EXTRA_DECK_ID
	db TREECKO_AND_FRIENDS_DECK_ID,  TREECKO_EXTRA_DECK_ID

; clears saved data (card Collection/saved decks/Card Pop! data/etc)
; then adds the starter decks as saved decks
; marks all cards in Collection as not owned
InitSaveData:
; clear card and deck save data
	call EnableSRAM
	ld a, PLAYER_TURN
	ldh [hWhoseTurn], a
	ld hl, sCardAndDeckSaveData
	ld bc, sCardAndDeckSaveDataEnd - sCardAndDeckSaveData
	xor a
	call FillMemoryWithA
	ld hl, sBuiltDecks
	ld bc, sBuiltDecksEnd - sBuiltDecks
	call FillMemoryWithA

; add the starter decks
	ld a, TORCHIC_AND_FRIENDS_DECK
	ld hl, sSavedDeck1
	call CopyDeckNameAndCards
	ld a, MUDKIP_AND_FRIENDS_DECK
	ld hl, sSavedDeck2
	call CopyDeckNameAndCards
	ld a, TREECKO_AND_FRIENDS_DECK
	ld hl, sSavedDeck3
	call CopyDeckNameAndCards

; marks all cards in Collection to not owned
	call EnableSRAM
	ld hl, sCardCollection
	ld bc, CARD_COLLECTION_SIZE
	ld a, CARD_NOT_OWNED
	call FillMemoryWithA

	ld hl, sCurrentDuel
	xor a
	ld [hli], a ; sCurrentDuelValid
	ld [hli], a ; sCurrentDuelChecksum
	ld [hl], a  ; sCurrentDuelChecksum

; clears Card Pop! names
	ld hl, sCardPopNameList
	ld c, CARDPOP_NAME_LIST_MAX_ELEMS
.loop_card_pop_names
	ld [hl], $0
	ld de, NAME_BUFFER_LENGTH
	add hl, de
	dec c
	jr nz, .loop_card_pop_names

; saved configuration options
	ld a, 2
	ld [sPrinterContrastLevel], a
	ld a, TEXT_SPEED_5
	ld [sTextSpeed], a
	ld [wTextSpeed], a

; miscellaneous data
	ld a, SAVE_DATA_VERSION
	ld [sSaveDataVersion], a
	xor a
	ld [sAnimationsDisabled], a
	inc a ; TRUE
	ld [sSkipDelayAllowed], a ; hold B to skip
	xor a
	ld [s0a004], a
	ld [sTotalCardPopsDone], a
	ld [sReceivedLegendaryCards], a
	farcall InitPromotionalCardAndDeckCounterSaveData
	call DisableSRAM
	ret

; input:
;    a = Deck ID
;    hl = destination to copy
CopyDeckNameAndCards:
	push de
	push bc
	push hl
	call LoadDeck
	jr c, .done
	call .CopyDeckName
	pop hl
	call EnableSRAM
	push hl
	ld de, wDefaultText
.loop_write_name
	ld a, [de]
	inc de
	ld [hli], a
	or a
	jr nz, .loop_write_name
	pop hl

	push hl
	ld de, DECK_NAME_SIZE
	add hl, de
	ld e, l
	ld d, h
	ld hl, wPlayerDeck
	farcall PackDeck
	call DisableSRAM
	or a
.done
	pop hl
	pop bc
	pop de
	ret

.CopyDeckName
	ld hl, wDeckName
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wDefaultText
	call CopyText
	ret
