; return the turn holder's arena card's color in a, accounting for Venomoth's Shift Pokemon Power if active
GetArenaCardColor::
	xor a ; PLAY_AREA_ARENA
;	fallthrough

; input: a = play area location offset (PLAY_AREA_*) of the desired card
; return the turn holder's card's color in a, accounting for Venomoth's Shift Pokemon Power if active
; Kecleon can have several types: a is the first one, and [wMultiTypeWR] has all of them.
; use TranslateColorToWR right after this to compare with all the types
GetPlayAreaCardColor::
	push hl
	push de
	ld e, a
	xor a
	ld [wMultiTypeWR], a
	ld a, e
	bank1call HasCrystalShard
	ld a, COLORLESS
	jr c, .got_type
	ld a, e
	add DUELVARS_ARENA_CARD_CHANGED_TYPE
	call GetTurnDuelistVariable
	bit HAS_CHANGED_COLOR_F, a
	jr nz, .has_changed_color
.regular_color
	ld a, e
	farcall GetRegularCardColor
.got_type
	pop de
	pop hl
	ret
.has_changed_color
	call IsToxicGasActive
	jr c, .regular_color ; jump if Shift is ignored
	ld a, e
	add DUELVARS_ARENA_CARD_CHANGED_TYPE
	call GetTurnDuelistVariable
	pop de
	pop hl
	and $f
	ret

; return in a the weakness of the turn holder's arena or benchx Pokemon given the PLAY_AREA_* value in a
; if a == 0 and [DUELVARS_ARENA_CARD_CHANGED_WEAKNESS] != 0,
; return [DUELVARS_ARENA_CARD_CHANGED_WEAKNESS] instead
GetPlayAreaCardWeakness::
	or a
	jr z, GetArenaCardWeakness
	add DUELVARS_ARENA_CARD
	jr GetCardWeakness

; return in a the weakness of the turn holder's arena Pokemon
; if [DUELVARS_ARENA_CARD_CHANGED_WEAKNESS] != 0, return it instead
GetArenaCardWeakness::
	farcall IsWeaknessIgnored
	jr nc, .not_ignored
	xor a
	ret
.not_ignored
	ld a, DUELVARS_ARENA_CARD_CHANGED_WEAKNESS
	call GetTurnDuelistVariable
	or a
	ret nz
	ld a, DUELVARS_ARENA_CARD
;	fallthrough

GetCardWeakness::
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Weakness]
	ret

; return in a the resistance of the turn holder's arena or benchx Pokemon given the PLAY_AREA_* value in a
; if a == 0 and [DUELVARS_ARENA_CARD_CHANGED_RESISTANCE] != 0,
; return [DUELVARS_ARENA_CARD_CHANGED_RESISTANCE] instead
GetPlayAreaCardResistance::
	or a
	jr z, GetArenaCardResistance
	add DUELVARS_ARENA_CARD
	jr GetCardResistance

; return in a the resistance of the arena Pokemon
; if [DUELVARS_ARENA_CARD_CHANGED_RESISTANCE] != 0, return it instead
GetArenaCardResistance::
	; Beautifly's Withering Dust: no Resistance for Active Pokemon
	call IsToxicGasActive
	jr c, .no_withering_dust
	push de
	ld de, BEAUTIFLY
	call CountPokemonWithIDInBothPlayAreas
	pop de
	jr nc, .no_withering_dust
	xor a
	ret
.no_withering_dust
	farcall IsResistanceIgnored
	jr nc, .not_ignored
	xor a
	ret
.not_ignored
	ld a, DUELVARS_ARENA_CARD_CHANGED_RESISTANCE
	call GetTurnDuelistVariable
	or a
	ret nz
	ld a, DUELVARS_ARENA_CARD
;	fallthrough

GetCardResistance::
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Resistance]
	ret

; return nz if a Pokemon with Weakness a is weak to an attacker with type(s) b (WR_*, 0 if Colorless)
CheckWeakness::
	cp WR_COLORLESS
	jr z, .colorless
	and b
	ret
.colorless
	ld a, b
	cp 1
	sbc a
	ret

; same as GetArenaCardWeakness, but 0 if it's Colorless. for comparing with a type's WR_*
GetArenaCardTypeWeakness::
	call GetArenaCardWeakness
	inc a ; cp WR_COLORLESS
	ret z
	dec a
	ret
