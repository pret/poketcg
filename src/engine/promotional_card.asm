; shows screen with the promotional card and received text
; depending on input de
; if $0 = Legendary Molters, Articuno, Zapdos and Dragonite cards
; otherwise, a card ID
_ShowPromotionalCardScreen:
	push de
	lb de, $38, $9f
	call SetupText
	pop de
	ld a, e
	or d
	jr nz, .else
	ld de, RAYQUAZA_EX
	call .legendary_card_text
	ld de, SUICUNE_EX
	call .legendary_card_text
	ld de, GARDEVOIR_EX
	call .legendary_card_text
	ld de, TEAM_MAGMAS_GROUDON
.legendary_card_text
	ldtx hl, ReceivedLegendaryCardText
	jr .print_text
.else
	ldtx hl, ReceivedCardText
	cp16 BELLOSSOM
	jr z, .print_text
	cp16 SWAMPERT
	jr z, .print_text
	cp16 PIKACHU_LV12
	jr z, .print_text
	cp16 ARCANINE_LV45
	jr z, .print_text
	ldtx hl, ReceivedPromotionalCardText
.print_text
	push hl
	call LoadCardDataToBuffer1_FromCardID
	call PauseSong
	ld a, MUSIC_MEDAL
	call PlaySong
	ld hl, wLoadedCard1Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	bank1call LoadTxRam2 ; switch to bank 1, but call a home func
	ld a, PLAYER_TURN
	ldh [hWhoseTurn], a
	pop hl
	bank1call _DisplayCardDetailScreen
.loop
	call AssertSongFinished
	or a
	jr nz, .loop

	call ResumeSong
	bank1call OpenCardPage_FromHand
	ret
