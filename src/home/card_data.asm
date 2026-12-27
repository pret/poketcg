; load data of card with text id of name at de to wLoadedCard1
LoadCardDataToBuffer1_FromName::
	ldh a, [hBankROM]
	push af
	ld hl, CardPointers + CARD_POINTER_SIZE ; skip first NULL pointer
.find_card_loop
	ld a, BANK(CardPointers)
	call BankswitchROM
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .done
	ld a, [hli]
	push hl
	call BankswitchROM
	ld hl, CARD_DATA_NAME
	add hl, bc
	ld a, [hli]
	cp e
	jr nz, .no_match
	ld a, [hl]
	cp d
.no_match
	pop hl
	jr nz, .find_card_loop
	ld l, c
	ld h, b
	ld de, wLoadedCard1
	call CopyCardDataToBuffer
.done
	pop af
	call BankswitchROM
	ret

; load data of card with id at de to wLoadedCard2
LoadCardDataToBuffer2_FromCardID::
	push hl
	ld hl, wLoadedCard2
	jr LoadCardDataToHL_FromCardID

; load data of card with id at de to wLoadedCard1
LoadCardDataToBuffer1_FromCardID::
	push hl
	ld hl, wLoadedCard1
;	fallthrough

LoadCardDataToHL_FromCardID::
	push de
	push bc
	push hl
	call GetCardPointer
	pop de
	jr c, .done
	call BankpushROM2
	call CopyCardDataToBuffer
	call BankpopROM
	or a
.done
	pop bc
	pop de
	pop hl
	ret

; return in a the type (TYPE_* constant) of the card with id at de
GetCardType::
	push hl
	call GetCardPointer
	jr c, .done
	call BankpushROM2
	ld l, [hl]
	call BankpopROM
	ld a, l
	or a
.done
	pop hl
	ret

; return in de the 2-byte text id of the name of the card with id at de
GetCardName::
	push hl
	call GetCardPointer
	jr c, .done
	call BankpushROM2
	ld de, CARD_DATA_NAME
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	call BankpopROM
	or a
.done
	pop hl
	ret

; from the card id in de, returns type into a, rarity into b, and set into c
GetCardTypeRarityAndSet::
	push hl
	push de
	call GetCardPointer
	jr c, .done
	call BankpushROM2
	ld e, [hl] ; CARD_DATA_TYPE
	ld bc, CARD_DATA_RARITY
	add hl, bc
	ld b, [hl] ; CARD_DATA_RARITY
	inc hl
	ld c, [hl] ; CARD_DATA_SET
	call BankpopROM
	ld a, e
	or a
.done
	pop de
	pop hl
	ret

; return at a:hl the pointer to the data of the card with id at de
; return carry if de was 0 or out of bounds, so no pointer was returned
GetCardPointer::
	ld a, d
	or e
	scf
	ret z
	push de
	push bc
	cp16 NUM_CARDS + 1
	ccf
	jr c, .out_of_bounds
	ld l, e
	ld h, d
	add hl, hl
	add hl, de ; CARD_POINTER_SIZE = 3
	ld bc, CardPointers
	add hl, bc
	ld a, BANK(CardPointers)
	call BankpushROM2
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld c, [hl]
	call BankpopROM
	ld l, e
	ld h, d
	ld a, c
	or a
.out_of_bounds
	pop bc
	pop de
	ret

; input:
; hl = card_gfx_index
; de = where to load the card gfx to
; bc are supposed to be $30 (number of tiles of a card gfx) and TILE_SIZE respectively
; card_gfx_index = (<Name>CardGfx - CardGraphics) / 8  (using absolute ROM addresses)
; also copies the card's palette to wCardPalette
LoadCardGfx::
	ldh a, [hBankROM]
	push af
	push hl
	; first, get the bank with the card gfx is at
	srl h
	srl h
	srl h
	ld a, BANK(CardGraphics)
	add h
	call BankswitchROM
	pop hl
	; once we have the bank, get the pointer: multiply by 8 and discard the bank offset
	add hl, hl
	add hl, hl
	add hl, hl
	res 7, h
	set 6, h ; $4000 ≤ hl ≤ $7fff
	call CopyGfxData
	ld b, PAL_SIZE
	ld de, wCardPalette
.copy_card_palette
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy_card_palette
	pop af
	call BankswitchROM
	ret

; identical to CopyFontsOrDuelGraphicsTiles
CopyFontsOrDuelGraphicsTiles2::
	ld a, BANK(Fonts) ; BANK(DuelGraphics)
	call BankpushROM
	ld c, TILE_SIZE
	call CopyGfxData
	call BankpopROM
	ret

; copy the card data at hl (in the current ROM bank) to the card_data_struct at de.
; attack slots 3 and 4 of Pokemon cards are copied from ExtraAttackPointers,
; or cleared if the card has none.
CopyCardDataToBuffer::
	ld b, CARD_DATA_RETREAT_COST
	call .copy
	push hl
	; clear the extra slots
	push de
	ld b, NUM_EXTRA_ATTACK_SLOTS * ATTACK_DATA_LENGTH
	xor a
.clear_loop
	ld [de], a
	inc de
	dec b
	jr nz, .clear_loop
	pop de
	ld bc, -CARD_DATA_RETREAT_COST
	add hl, bc
	ld a, [hl] ; type
	cp TYPE_ENERGY
	jr nc, .no_extra_attacks
	ld bc, CARD_DATA_EXTRA_ATTACKS
	add hl, bc
	ld a, [hl]
	or a
	jr z, .no_extra_attacks
	; hl = [ExtraAttackPointers + 2 * a]
	ld l, a
	ld h, $0
	add hl, hl
	ld bc, ExtraAttackPointers
	add hl, bc
	ldh a, [hBankROM]
	push af
	ld a, BANK(ExtraAttackPointers)
	call BankswitchROM
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld b, NUM_EXTRA_ATTACK_SLOTS * ATTACK_DATA_LENGTH
	call .copy
	pop af
	call BankswitchROM
	jr .copy_rest
.no_extra_attacks
	ld hl, NUM_EXTRA_ATTACK_SLOTS * ATTACK_DATA_LENGTH
	add hl, de
	ld e, l
	ld d, h
.copy_rest
	pop hl
	ld b, PKMN_CARD_DATA_LENGTH - CARD_DATA_RETREAT_COST
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy
	ret

; return in hl the address of attack slot a of wLoadedCard1
GetLoadedCard1AttackSlot::
	ld hl, wLoadedCard1Atk1
;	fallthrough
; return in hl the address of attack slot a, counting from hl
GetAttackSlotFromHL::
	cp FIRST_TECHNICAL_MACHINE_SLOT
	jr nc, .technical_machine
	push bc
	ld bc, ATTACK_DATA_LENGTH
	inc a
.loop
	dec a
	jr z, .done
	add hl, bc
	jr .loop
.done
	pop bc
	ret
.technical_machine
	farcall LoadTechnicalMachineAttack
	ret
