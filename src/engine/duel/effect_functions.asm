Poison50PercentEffect:
	ldtx de, PoisonCheckText
	call TossCoin_BankB
	ret nc

PoisonEffect:
	lb bc, CNF_SLP_PRZ | BURNED, POISONED
	jr QueueStatusCondition

DoublePoisonEffect:
	lb bc, CNF_SLP_PRZ | BURNED, DOUBLE_POISONED
	jr QueueStatusCondition

TriplePoisonEffect:
	lb bc, CNF_SLP_PRZ | BURNED, TRIPLE_POISONED
	jr QueueStatusCondition

Paralysis50PercentEffect:
	ldtx de, ParalysisCheckText
	call TossCoin_BankB
	ret nc

ParalysisEffect:
	lb bc, PSN_DBLPSN, PARALYZED
	jr QueueStatusCondition

Confusion50PercentEffect:
	ldtx de, ConfusionCheckText
	call TossCoin_BankB
	ret nc

ConfusionEffect:
	lb bc, PSN_DBLPSN, CONFUSED
	jr QueueStatusCondition

Burn50PercentEffect:
	ldtx de, BurnCheckText
	call TossCoin_BankB
	ret nc

BurnEffect:
	lb bc, $ff ^ BURNED, BURNED
	jr QueueStatusCondition

SleepEffect:
	lb bc, PSN_DBLPSN, ASLEEP
	jr QueueStatusCondition

QueueStatusCondition:
	ldh a, [hWhoseTurn]
	ld hl, wWhoseTurn
	cp [hl]
	jr nz, .can_induce_status
	ld_de_var_hl wTempNonTurnDuelistCardID
	call IsFossilCardID
	jr z, .cant_induce_status
	cp16 ROSELIA ; Thick Skin
	jr z, .check_power
	; Zangoose's Poison Resistance prevents it from being Poisoned...
	cp16_small ZANGOOSE
	jr nz, .not_zangoose
	bit POISONED_F, c
	jr z, .can_induce_status
	jr .check_power
.not_zangoose
	jr .can_induce_status
.check_power
	; ...unless Toxic Gas is active
	call IsToxicGasActive
	jr c, .can_induce_status

.cant_induce_status
	ld a, c
	ld [wNoEffectFromWhichStatus], a
	call SetNoEffectFromStatus
	or a
	ret

.can_induce_status
	ld hl, wStatusConditionQueueIndex
	push hl
	ld e, [hl]
	ld d, $0
	ld hl, wStatusConditionQueue
	add hl, de
	call SwapTurn
	ldh a, [hWhoseTurn]
	ld [hli], a
	call SwapTurn
	ld [hl], b ; mask of status conditions not to discard on the target
	inc hl
	ld [hl], c ; status condition to inflict to the target
	pop hl
	; advance wStatusConditionQueueIndex
	inc [hl]
	inc [hl]
	inc [hl]
	scf
	ret

TossCoin_BankB:
	call TossCoin
	ret

TossCoinATimes_BankB:
	call TossCoinATimes
	ret

Serial_TossCoin:
	ld a, $1
;	fallthrough

; input:
; - a = number of coin flips
; - de = text ID
; output:
; - a = number of heads
Serial_TossCoinATimes:
	push de
	push af
	ld a, OPPACTION_TOSS_COIN_A_TIMES
	call SetOppAction_SerialSendDuelData
	pop af
	pop de
	call SerialSend8Bytes
	call TossCoinATimes
	ret

SetNoEffectFromStatus:
	ld a, EFFECT_FAILED_NO_EFFECT
	ld [wEffectFailed], a
	ret

SetWasUnsuccessful:
	ld a, EFFECT_FAILED_UNSUCCESSFUL
	ld [wEffectFailed], a
	ret

ShuffleCardsInDeck:
	call ExchangeRNG
	bank1call PlayDeckShuffleAnimation
	call ShuffleDeck
	ret

; return carry if Player is the Turn Duelist
IsPlayerTurn:
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	jr z, .player
	or a
	ret
.player
	scf
	ret

; Stores information about the attack damage for AI purposes
; taking into account poison damage between turns.
; if target poisoned
;	[wAIMinDamage] <- [wDamage]
;	[wAIMaxDamage] <- [wDamage]
; else
;	[wAIMinDamage] <- [wDamage] + d
;	[wAIMaxDamage] <- [wDamage] + e
;	[wDamage]      <- [wDamage] + a
UpdateExpectedAIDamage_AccountForPoison:
	push af
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and POISONED | DOUBLE_POISONED
	jr z, UpdateExpectedAIDamage.skip_push_af
	pop af
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ret

; Sets some variables for AI use
;	[wAIMinDamage] <- [wDamage] + d
;	[wAIMaxDamage] <- [wDamage] + e
;	[wDamage]      <- [wDamage] + a
UpdateExpectedAIDamage:
	push af

.skip_push_af
	ld hl, wDamage
	ld a, [hl]
	add d
	ld [wAIMinDamage], a
	ld a, [hl]
	add e
	ld [wAIMaxDamage], a
	pop af
	add [hl]
	ld [hl], a
	ret

; Stores information about the attack damage for AI purposes
; [wDamage]      <- a (average amount of damage)
; [wAIMinDamage] <- d (minimum)
; [wAIMaxDamage] <- e (maximum)
SetExpectedAIDamage:
	ld [wDamage], a
	xor a
	ld [wDamage + 1], a
	ld a, d
	ld [wAIMinDamage], a
	ld a, e
	ld [wAIMaxDamage], a
	ret

DrawPlayAreaScreenToShowChanges:
	ldh [hTempPlayAreaLocation_ff9d], a
	bank1call SetupPlayAreaScreen
	bank1call PrintPlayAreaCardList_EnableLCD
	bank1call InitAndPrintPlayAreaCardInformationAndLocation_WithTextBox
	ret

; deal damage to all the turn holder's benched Pokemon
; input: a = amount of damage to deal to each Pokemon
DealDamageToAllBenchedPokemon:
	ld e, a
	ld d, $00
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld b, PLAY_AREA_ARENA
	jr .skip_to_bench
.loop
	push bc
	call DealDamageToPlayAreaPokemon_RegularAnim
	pop bc
.skip_to_bench
	inc b
	dec c
	jr nz, .loop
	ret

; apply a status condition of type 1 identified by register a to the target
ApplySubstatus1ToAttackingCard:
	push af
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS1
	call GetTurnDuelistVariable
	pop af
	ld [hli], a
	ret

; apply a status condition of type 2 identified by register a to the target,
; unless prevented by wNoDamageOrEffect
ApplySubstatus2ToDefendingCard:
	push af
	call CheckNoDamageOrEffect
	jr c, .no_damage_or_effect
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetNonTurnDuelistVariable
	cp SUBSTATUS2_LOAFING_NOW
	jr z, .loafing ; don't let it attack again
	pop af
	ld [hl], a
	ld l, DUELVARS_ARENA_CARD_LAST_TURN_SUBSTATUS2
	ld [hl], a
	ret

.loafing
	pop af
	ret

.no_damage_or_effect
	pop af
	push hl
	bank1call DrawDuelMainScene
	pop hl
	ld a, l
	or h
	call nz, DrawWideTextBox_PrintText
	ret

; overwrites in wDamage, wAIMinDamage and wAIMaxDamage
; with the value in a.
SetDefiniteDamage:
	ld [wDamage], a
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	xor a
	ld [wDamage + 1], a
	ret

; overwrites wAIMinDamage and wAIMaxDamage
; with value in wDamage.
SetDefiniteAIDamage:
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ret

; outputs in hl the next position
; in hTempList to place a new card,
; and increments hCurSelectionItem.
GetNextPositionInTempList:
	push de
	ld hl, hCurSelectionItem
	ld a, [hl]
	inc [hl]
	ld e, a
	ld d, $00
	ld hl, hTempList
	add hl, de
	pop de
	ret

; creates in wDuelTempList list of attached Fire Energy cards
; that are attached to the Turn Duelist's Arena card.
CreateListOfFireEnergyAttachedToArena:
	ld a, TYPE_ENERGY_FIRE
	; fallthrough

; creates in wDuelTempList a list of cards that
; are in the Arena of the same type as input a.
; this is called to list Energy cards of a specific type
; that are attached to the Arena Pokemon.
; input:
;	a = TYPE_ENERGY_* constant
; output:
;	a = number of cards in list;
;	wDuelTempList filled with cards, terminated by $ff
CreateListOfEnergyAttachedToArena:
	ld b, a
	ld c, 0
	ld de, wDuelTempList
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	push de
	ld a, l
	bank1call IsCardEnergyOfType
	pop de
	jr nc, .next ; is same as input type?
	ld a, l
	ld [de], a
	inc de
	inc c
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop

	ld a, $ff
	ld [de], a
	ld a, c
	ret

; prints the text "<X> devolved to <Y>!" with
; the proper card names and levels.
; input:
;	d = deck index of the lower stage card
;	e = deck index of card that was devolved
PrintDevolvedCardNameAndLevelText:
	push de
	ld a, e
	call LoadCardDataToBuffer1_FromDeckIndex
	ld bc, wTxRam2
	ld hl, wLoadedCard1Name
	ld a, [hli]
	ld [bc], a
	inc bc
	ld a, [hl]
	ld [bc], a

	inc bc ; wTxRam2_b
	xor a
	ld [bc], a
	inc bc
	ld [bc], a

	ld a, d
	call LoadCardDataToBuffer1_FromDeckIndex
	ld a, 18
	call CopyCardNameAndLevel
	ld [hl], $00
	ldtx hl, PokemonDevolvedToText
	call DrawWideTextBox_WaitForInput
	pop de
	ret

; input:
; - a = PLAY_AREA_* constant of Bench Pokémon to switch to
HandleSwitchDefendingPokemonEffect:
	ld e, a
	cp $ff
	ret z ; none selected

; check Defending Pokemon's HP
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	or a
	jr nz, .switch

; if 0, handle Destiny Bond first
	push de
	bank1call HandleDestinyBondSubstatus
	pop de

.switch
	call HandleNoDamageOrEffect
	ret c ; no effect

; attack was successful, switch Defending Pokemon
	call SwapTurn
	call SwapArenaWithBenchPokemon
	call SwapTurn

	xor a
	ld [wUnused_DefendingPkmnStatus], a
	ld [wDuelDisplayedScreen], a
	inc a
	ld [wDefendingWasForcedToSwitch], a
	ret

; returns carry if Defending has No Damage or Effect
; if so, print its appropriate text.
HandleNoDamageOrEffect:
	call CheckNoDamageOrEffect
	ret nc
	ld a, l
	or h
	call nz, DrawWideTextBox_PrintText
	scf
	ret

; applies HP recovery on Pokemon after an attack
; with HP recovery effect, and handles its animation.
; input:
;	de = HP amount to recover
ApplyAndAnimateHPRecovery:
	push de
	ld hl, wUnused_HPRecoverAmount
	ld [hl], e
	inc hl
	ld [hl], d

; get Arena card's damage
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	pop de
	or a
	ret z ; return if no damage

; load correct animation
	push de
	ld a, ATK_ANIM_HEAL
	ld [wLoadedAttackAnimation], a
	lb bc, PLAY_AREA_ARENA, $1 ; arrow
	; bug, h needs to be set to hWhoseTurn
	bank1call PlayAttackAnimation

; compare HP to be restored with max HP
; if HP to be restored would cause HP to
; be larger than max HP, cap it accordingly
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	ld b, $00
	pop de
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add e
	ld e, a
	ld a, 0
	adc d
	ld d, a
	; de = damage dealt + current HP
	; bc = max HP of card
	call CompareDEtoBC
	jr c, .skip_cap
	; cap de to value in bc
	ld e, c
	ld d, b

.skip_cap
	ld [hl], e ; apply new HP to arena card
	bank1call WaitAttackAnimation
	ret

; returns carry if Play Area has no damage counters.
CheckIfPlayAreaHasAnyDamage:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_ARENA
.loop_play_area
	call GetCardDamageAndMaxHP
	or a
	ret nz ; found damage
	inc e
	dec d
	jr nz, .loop_play_area
	; no damage found
	scf
	ret

; makes a list in wDuelTempList with the deck indices
; of all basic energy cards found in Turn Duelist's Discard Pile.
CreateEnergyCardListFromDiscardPile_OnlyBasic:
	ld c, $01
	jr CreateEnergyCardListFromDiscardPile

; makes a list in wDuelTempList with the deck indices
; of all energy cards (including Double Colorless)
; found in Turn Duelist's Discard Pile.
CreateEnergyCardListFromDiscardPile_AllEnergy:
	ld c, $00
;	fallthrough

; makes a list in wDuelTempList with the deck indices
; of energy cards found in Turn Duelist's Discard Pile.
; if (c == 0), all energy cards are allowed;
; if (c != 0), double colorless energy cards are not included.
; returns carry if no energy cards were found.
CreateEnergyCardListFromDiscardPile:
; get number of cards in Discard Pile
; and have hl point to the end of the
; Discard Pile list in wOpponentDeckCards.
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_DISCARD_PILE
	call GetTurnDuelistVariable
	ld b, a
	add DUELVARS_DECK_CARDS
	ld l, a

	ld de, wDuelTempList
	inc b
	jr .next_card

.check_energy
	ld a, [hl]
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	and TYPE_ENERGY
	jr z, .next_card

; if (c != $00), then we dismiss Double Colorless
; energy cards found.
	ld a, c
	or a
	jr z, .copy
	ld a, [wLoadedCard2Type]
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr nc, .next_card

.copy
	ld a, [hl]
	ld [de], a
	inc de

; goes through Discard Pile list
; in wOpponentDeckCards in descending order.
.next_card
	dec l
	dec b
	jr nz, .check_energy

; terminating byte on wDuelTempList
	ld a, $ff
	ld [de], a

; check if any energy card was found
; by checking whether the first byte
; in wDuelTempList is $ff.
; if none were found, return carry.
	ld a, [wDuelTempList]
	cp $ff
	jr z, .set_carry
	or a
	ret

.set_carry
	scf
	ret

; returns carry if Deck is empty
CheckIfDeckIsEmpty:
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	ldtx hl, NoCardsLeftInTheDeckText
	cp DECK_SIZE
	ccf
	ret

; searches through Deck in wDuelTempList looking for
; a certain card or cards, and prints text depending
; on whether at least one was found.
; if none were found, asks the Player whether to look
; in the Deck anyway, and returns carry if No is selected.
; uses SEARCHEFFECT_* as input which determines what to search for:
;	SEARCHEFFECT_CARD_ID = search for card ID in de
;	SEARCHEFFECT_NIDORAN = search for either NidoranM or NidoranF
;	SEARCHEFFECT_BASIC_FIGHTING = search for any Basic Fighting Pokemon
;	SEARCHEFFECT_BASIC_ENERGY = search for any Basic Energy
;	SEARCHEFFECT_POKEMON = search for any Pokemon card
; input:
;	a = SEARCHEFFECT_* constant
;	de = (optional) card ID to search for in deck
;	hl = text to print if Deck has card(s)
; output:
;	carry set if refused to look at deck
LookForCardsInDeck:
	push hl
	push bc
	ld b, a
	ld a, [wDuelTempList]
	cp $ff
	jr z, .none_in_deck
	ld a, b
	ld hl, .search_table
	call JumpToFunctionInTable
	jr c, .none_in_deck
	pop bc
	pop hl
	call DrawWideTextBox_WaitForInput
	or a
	ret

.none_in_deck
	pop hl
	call LoadTxRam2
	pop hl
	ldtx hl, ThereIsNoInTheDeckText
	call DrawWideTextBox_WaitForInput
	ldtx hl, WouldYouLikeToCheckTheDeckText
	call YesOrNoMenuWithText_SetCursorToYes
	ret

.search_table
	dw .SearchDeckForCardID        ; SEARCHEFFECT_CARD_ID
	dw .set_carry                  ; not used
	dw .SearchDeckForBasicFighting ; SEARCHEFFECT_BASIC_FIGHTING
	dw .SearchDeckForBasicEnergy   ; SEARCHEFFECT_BASIC_ENERGY
	dw .SearchDeckForPokemon       ; SEARCHEFFECT_POKEMON

.set_carry
	scf
	ret

; returns carry if no card with
; same card ID as de is found in Deck
.SearchDeckForCardID
	ld hl, wDuelTempList
.loop_deck_e
	ld a, [hli]
	cp $ff
	jr z, .set_carry
	call GetCardIDFromDeckIndex_bc
	call CompareDEtoBC
	jr nz, .loop_deck_e
	or a
	ret

; returns carry if no Basic Fighting Pokemon is found in Deck
.SearchDeckForBasicFighting
	ld hl, wDuelTempList
.loop_deck_fighting
	ld a, [hli]
	cp $ff
	jr z, .set_carry
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	cp TYPE_PKMN_FIGHTING
	jr nz, .loop_deck_fighting
	ld a, [wLoadedCard2Stage]
	or a ; BASIC
	jr nz, .loop_deck_fighting
	ret

; returns carry if no Basic Energy cards are found in Deck
.SearchDeckForBasicEnergy
	ld hl, wDuelTempList
.loop_deck_energy
	ld a, [hli]
	cp $ff
	jr z, .set_carry
	call GetCardIDFromDeckIndex
	call GetCardType
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr nc, .loop_deck_energy ; Special Energy or Trainer
	and TYPE_ENERGY
	jr z, .loop_deck_energy
	or a
	ret

; returns carry if no Pokemon cards are found in Deck
.SearchDeckForPokemon
	ld hl, wDuelTempList
.loop_deck_pkmn
	ld a, [hli]
	cp $ff
	jr z, .set_carry
	call GetCardIDFromDeckIndex
	call GetCardType
	cp TYPE_ENERGY
	jr nc, .loop_deck_pkmn
	or a
	ret

; handles the Player selection of attack
; to use, i.e. Amnesia or Metronome on.
; returns carry if none selected.
; outputs:
;	d = card index of defending card
;	e = attack index selected
HandleDefendingPokemonAttackSelection:
	bank1call DrawDuelMainScene
	call SwapTurn
	xor a
	ldh [hCurSelectionItem], a

.start
	bank1call PrintAndLoadAttacksToDuelTempList
	push af
	ldh a, [hCurSelectionItem]
	ld hl, .menu_parameters
	call InitializeMenuParameters
	pop af

	ld [wNumMenuItems], a
	farcall GetAttackMenuTopRow
	ld [wMenuCursorYOffset], a
	call EnableLCD
.loop_input
	call DoFrame
	ldh a, [hKeysPressed]
	bit B_PAD_B, a
	jr nz, .set_carry
	and PAD_START
	jr nz, .open_atk_page
	call HandleMenuInput
	jr nc, .loop_input
	cp MENU_CANCEL
	jr z, .loop_input

; an attack was selected
	ldh a, [hCurMenuItem]
	add a
	ld e, a
	ld d, $00
	ld hl, wDuelTempList
	add hl, de
	ld d, [hl]
	inc hl
	ld e, [hl]
	call SwapTurn
	call .RedrawIfTallMenu
	or a
	ret

.set_carry
	call SwapTurn
	call .RedrawIfTallMenu
	scf
	ret

; a menu of 3 or 4 attacks covers part of the duel scene
.RedrawIfTallMenu:
	ld a, [wNumMenuItems]
	cp 3
	ret c
	push de
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	pop de
	ret

.open_atk_page
	ldh a, [hCurMenuItem]
	ldh [hCurSelectionItem], a
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer1_FromDeckIndex
	bank1call OpenAttackPage
	call SwapTurn
	bank1call DrawDuelMainScene
	call SwapTurn
	jr .start

.menu_parameters
	db 1, 13 ; cursor x, cursor y
	db 2 ; y displacement between items
	db 2 ; number of items
	db SYM_CURSOR_R ; cursor tile number
	db SYM_SPACE ; tile behind cursor
	dw NULL ; function pointer if non-0

; loads in hl the pointer to attack's name.
; input:
;	d = deck index of card
; 	e = attack index (0 = first attack, 1 = second attack)
GetAttackName:
	ld a, d
	call LoadCardDataToBuffer1_FromDeckIndex
	ld a, e
	call GetLoadedCard1AttackSlot
	ld bc, CARD_DATA_ATTACK1_NAME - CARD_DATA_ATTACK1
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

; returns carry if Defending Pokemon
; doesn't have an attack.
UpdateDevolvedCardHPAndStage:
	push bc
	push de
	push af
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetCardDamageAndMaxHP
	ld b, a ; store damage

	; set this card index to duelist's Play Area
	ld a, e
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	pop af
	ld [hl], a

	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, e
	add DUELVARS_ARENA_CARD_HP
	ld l, a
	ld a, [wLoadedCard2HP]
	sub b ; subtract damage from new HP
	jr nc, .got_hp
	; damage exceeds HP
	xor a ; 0 HP
.got_hp
	ld [hl], a
	ld a, e
; overwrite card stage
	add DUELVARS_ARENA_CARD_STAGE
	ld l, a
	ld a, [wLoadedCard2Stage]
	ld [hl], a
	pop de
	pop bc
	ret

; reset various status after devolving card.
ResetDevolvedCardStatus:
; if it's Arena card, clear status conditions
	ldh a, [hTempPlayAreaLocation_ff9d]
	or a
	jr nz, .skip_clear_status
	call ClearAllStatusConditions
.skip_clear_status
; reset changed color status
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_CHANGED_TYPE
	call GetTurnDuelistVariable
	ld [hl], $00
; reset flags
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_FLAGS
	ld l, a
	ld [hl], $00
	ret

; prompts the Player with a Yes/No question
; whether to quit the screen, even though
; they can select more cards from list.
; [hCurSelectionItem] holds number of cards
; that were already selected by the Player.
; input:
;	- a = total number of cards that can be selected
; output:
;	- carry set if "No" was selected
AskWhetherToQuitSelectingCards:
	ld hl, hCurSelectionItem
	sub [hl]
	ld l, a
	ld h, $00
	call LoadTxRam3
	ldtx hl, YouCanSelectMoreCardsQuitText
	call YesOrNoMenuWithText
	ret

; handles the selection of a forced switch by link/AI opponent or by the player.
; outputs the Play Area location of the chosen bench card in hTempPlayAreaLocation_ff9d.
DuelistSelectForcedSwitch:
	ld a, DUELVARS_DUELIST_TYPE
	call GetNonTurnDuelistVariable
	cp DUELIST_TYPE_LINK_OPP
	jr z, .link_opp

	cp DUELIST_TYPE_PLAYER
	jr z, .player

; AI opponent
	call SwapTurn
	bank1call AIDoAction_ForcedSwitch
	call SwapTurn

	ld a, [wPlayerAttackingAttackIndex]
	ld e, a
	ld a, [wPlayerAttackingCardIndex]
	ld d, a
	ld hl, wPlayerAttackingCardID
	ld c, [hl]
	inc hl
	ld b, [hl]
	call CopyAttackDataAndDamage_FromCardID
	call UpdateArenaCardIDsAndClearTwoTurnDuelVars
	ret

.player
	ldtx hl, SelectPkmnOnBenchToSwitchWithActiveText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	bank1call HasAlivePokemonInBench
	ld a, $01
	ld [wPlayAreaSelectAction], a
.asm_2c4c0
	bank1call OpenPlayAreaScreenForSelection
	jr c, .asm_2c4c0
	call SwapTurn
	ret

.link_opp
; get selection from link opponent
	ld a, OPPACTION_FORCE_SWITCH_ACTIVE
	call SetOppAction_SerialSendDuelData
.loop
	call SerialRecvByte
	jr nc, .received
	halt
	nop
	jr .loop
.received
	ldh [hTempPlayAreaLocation_ff9d], a
	ret

; returns in a the card index of energy card
; attached to Defending Pokemon
; that is to be discarded by the AI for an effect.
; outputs -1 is none was found.
; output:
;	a = deck index of attached energy card chosen
AIPickEnergyCardToDiscardFromDefendingPokemon:
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies

	xor a ; PLAY_AREA_ARENA
	call CreateArenaOrBenchEnergyCardList
	jr nc, .has_energy
	; no energy, return
	ld a, -1
	jr .done

.has_energy
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer1_FromDeckIndex
	ld e, COLORLESS
	ld a, [wAttachedEnergies + COLORLESS]
	or a
	jr nz, .pick_color ; has colorless attached?

	; no colorless energy attached.
	; if it's colorless Pokemon, just
	; pick any energy card at random...
	ld a, [wLoadedCard1Type]
	cp COLORLESS
	jr nc, .choose_random

	; ...if not, check if it has its
	; own color energy attached.
	; if it doesn't, pick at random.
	ld e, a
	ld d, $00
	ld hl, wAttachedEnergies
	add hl, de
	ld a, [hl]
	or a
	jr z, .choose_random

.pick_color
; pick attached card with same color as e
	ld hl, wDuelTempList
.loop_energy
	ld a, [hli]
	cp $ff
	jr z, .choose_random
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	and TYPE_PKMN
	cp e
	jr nz, .loop_energy
	dec hl

.done_chosen
	ld a, [hl]
.done
	call SwapTurn
	ret

.choose_random
	call CountCardsInDuelTempList
	ld hl, wDuelTempList
	call ShuffleCards
	jr .done_chosen

; handles AI logic to pick attack for Amnesia
AIPickAttackForAmnesia:
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ld d, a
; choose the last attack that the Defending Pokemon has enough energy for
	ld e, NUM_ATTACK_SLOTS - 1
.loop_usable
	push de
	bank1call CheckIfEnoughEnergiesForGivenAttack
	pop de
	jr nc, .chosen
	dec e
	bit 7, e
	jr z, .loop_usable
; otherwise, the first slot that is an attack and not a Pkmn Power
	ld a, d
	call LoadCardDataToBuffer2_FromDeckIndex
	ld e, FIRST_ATTACK_OR_PKMN_POWER
.loop_any
	ld a, e
	ld hl, wLoadedCard2Atk1
	call GetAttackSlotFromHL
	ld bc, CARD_DATA_ATTACK1_NAME - CARD_DATA_ATTACK1
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .next_any
	ld bc, CARD_DATA_ATTACK1_CATEGORY - (CARD_DATA_ATTACK1_NAME + 1)
	add hl, bc
	ld a, [hl]
	cp POKEMON_POWER
	jr nz, .chosen
.next_any
	inc e
	ld a, e
	cp NUM_ATTACK_SLOTS
	jr c, .loop_any
	ld e, FIRST_ATTACK_OR_PKMN_POWER
.chosen
	ld a, e
	call SwapTurn
	ret

; Return in a the PLAY_AREA_* of the non-turn holder's Pokemon card in bench with the lowest (remaining) HP.
; if multiple cards are tied for the lowest HP, the one with the highest PLAY_AREA_* is returned.
AIFindTargetForBenchAttack:
	call SwapTurn
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	lb de, PLAY_AREA_ARENA, 255
	ld b, d
	ld a, DUELVARS_BENCH1_CARD_HP
	call GetTurnDuelistVariable
	jr .start
; find Play Area location with least amount of HP
.loop_bench
	ld a, e
	cp [hl]
	jr c, .next ; skip if HP is higher
	ld e, [hl]
	ld d, b

.next
	inc hl
.start
	inc b
	dec c
	jr nz, .loop_bench

	ld a, d
	call SwapTurn
	ret

DrawSymbolOnPlayAreaCursor:
	ld c, a
	add a
	add c
	add 2
	; a = 3*a + 2
	ld c, a
	ld a, b
	ld b, 0
	call WriteByteToBGMap0
	ret

PlayAreaSelectionMenuParameters:
	db 0, 0 ; cursor x, cursor y
	db 3 ; y displacement between items
	db MAX_PLAY_AREA_POKEMON ; number of items
	db SYM_CURSOR_R ; cursor tile number
	db SYM_SPACE ; tile behind cursor
	dw NULL ; function pointer if non-0

SpitPoison_AIEffect:
	ld a, 10 / 2
	lb de, 0, 10
	jp SetExpectedAIDamage

; If heads, defending Pokemon becomes poisoned
SpitPoison_Poison50PercentEffect:
	ldtx de, PoisonCheckText
	call TossCoin_BankB
	jp c, PoisonEffect
	ld a, ATK_ANIM_SPIT_POISON_SUCCESS
	ld [wLoadedAttackAnimation], a
	call SetNoEffectFromStatus
	ret

GloomPoisonPowder_AIEffect:
	ld a, 10
	lb de, 10, 10
	jp UpdateExpectedAIDamage_AccountForPoison

; Defending Pokemon and user become confused
FoulOdorEffect:
	call ConfusionEffect
	call SwapTurn
	call ConfusionEffect
	call SwapTurn
	ret

; If heads, defending Pokemon becomes confused
ZubatSupersonicEffect:
	call Confusion50PercentEffect
	call nc, SetNoEffectFromStatus
	ret

; returns carry if no Pokemon on Bench
Teleport_CheckBench:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ldtx hl, ThereAreNoPokemonOnBenchText
	cp 2
	ret

Teleport_PlayerSelectEffect:
	ldtx hl, SelectPkmnOnBenchToSwitchWithActiveText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInBench
	ld a, $01
	ld [wPlayAreaSelectAction], a
.loop
	bank1call OpenPlayAreaScreenForSelection
	jr c, .loop
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ret

Teleport_SwitchEffect:
	ldh a, [hTemp_ffa0]
	ld e, a
	call SwapArenaWithBenchPokemon
	xor a
	ld [wDuelDisplayedScreen], a
	ret

;	fallthrough

Toxic_AIEffect:
	ld a, 20
	lb de, 20, 20
	jp UpdateExpectedAIDamage

; Defending Pokémon becomes double poisoned (takes 20 damage per turn rather than 10)
Toxic_DoublePoisonEffect:
	call DoublePoisonEffect
	ret

NidoranFFurySwipes_AIEffect:
	ld a, 30 / 2
	lb de, 0, 30
	jp SetExpectedAIDamage

NidoranFFurySwipes_MultiplierEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 3
	call TossCoinATimes_BankB
	call ATimes10
	call SetDefiniteDamage
	ret

HornHazard_AIEffect:
	ld a, 30 / 2
	lb de, 0, 30
	jp SetExpectedAIDamage

HornHazard_NoDamage50PercentEffect:
	ldtx de, DamageCheckIfTailsNoDamageText
	call TossCoin_BankB
	jr c, .heads
	xor a
	call SetDefiniteDamage
	call SetWasUnsuccessful
	ret
.heads
	ld a, ATK_ANIM_HIT
	ld [wLoadedAttackAnimation], a
	ret

NidorinaDoubleKick_AIEffect:
	ld a, 60 / 2
	lb de, 0, 60
	jp SetExpectedAIDamage

NidorinaDoubleKick_MultiplierEffect:
	ld hl, 30
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	ld e, a
	add a
	add e
	call ATimes10
	call SetDefiniteDamage
	ret

; returns carry if no Grass Energy in Play Area
EnergyTrans_CheckPlayArea:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ldh a, [hTempPlayAreaLocation_ff9d]
	call CheckIsIncapableOfUsingPkmnPower
	ret c ; cannot use Pkmn Power

; search in Play Area for at least 1 Grass Energy type
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop_deck
	ld a, [hl]
	and CARD_LOCATION_PLAY_AREA
	jr z, .next
	ld a, l
	ld b, TYPE_ENERGY_GRASS
	bank1call IsCardEnergyOfType
	ccf
	ret nc
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop_deck

; none found
	ldtx hl, NoGrassEnergyText
	scf
	ret

EnergyTrans_PrintProcedure:
	ldtx hl, ProcedureForEnergyTransferText
	bank1call DrawWholeScreenTextBox
	or a
	ret

EnergyTrans_TransferEffect:
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	jr z, .player
; not player
	bank1call SetupPlayAreaScreen
	bank1call PrintPlayAreaCardList_EnableLCD
	ret

.player
	xor a
	ldh [hCurSelectionItem], a
	bank1call SetupPlayAreaScreen

.draw_play_area
	bank1call PrintPlayAreaCardList_EnableLCD
	push af
	ldh a, [hCurSelectionItem]
	ld hl, PlayAreaSelectionMenuParameters
	call InitializeMenuParameters
	pop af
	ld [wNumMenuItems], a

; handle the action of taking a Grass Energy card
.loop_input_take
	call DoFrame
	call HandleMenuInput
	jr nc, .loop_input_take
	cp MENU_CANCEL ; b press?
	ret z

; a press
	ldh [hAIPkmnPowerEffectParam], a
	ldh [hCurSelectionItem], a
	call CheckIfCardHasGrassEnergyAttached
	jr c, .play_sfx ; no Grass attached

	ldh [hAIEnergyTransEnergyCard], a
	ldh a, [hAIEnergyTransEnergyCard] ; useless
	; temporarily take card away to draw Play Area
	call AddCardToHand
	bank1call PrintPlayAreaCardList_EnableLCD
	ldh a, [hAIPkmnPowerEffectParam]
	ld e, a
	ldh a, [hAIEnergyTransEnergyCard]
	; give card back
	call PutHandCardInPlayArea

	; draw Grass symbol near cursor
	ldh a, [hAIPkmnPowerEffectParam]
	ld b, SYM_GRASS
	call DrawSymbolOnPlayAreaCursor

; handle the action of placing a Grass Energy card
.loop_input_put
	call DoFrame
	call HandleMenuInput
	jr nc, .loop_input_put
	cp MENU_CANCEL ; b press?
	jr z, .remove_symbol

; a press
	ldh [hCurSelectionItem], a
	ldh [hAIEnergyTransPlayAreaLocation], a
	ld a, OPPACTION_6B15
	call SetOppAction_SerialSendDuelData
	ldh a, [hAIEnergyTransPlayAreaLocation]
	ld e, a
	ldh a, [hAIEnergyTransEnergyCard]
	; give card being held to this Pokemon
	call AddCardToHand
	call PutHandCardInPlayArea

.remove_symbol
	ldh a, [hAIPkmnPowerEffectParam]
	ld b, SYM_SPACE
	call DrawSymbolOnPlayAreaCursor
	call EraseCursor
	jr .draw_play_area

.play_sfx
	call PlaySFX_InvalidChoice
	jr .loop_input_take

EnergyTrans_AIEffect:
	ldh a, [hAIEnergyTransPlayAreaLocation]
	ld e, a
	ldh a, [hAIEnergyTransEnergyCard]
	call AddCardToHand
	call PutHandCardInPlayArea
	bank1call PrintPlayAreaCardList_EnableLCD
	ret

; returns carry if no Grass Energy cards
; attached to card in Play Area location of a.
; input:
;	a = PLAY_AREA_* of location to check
CheckIfCardHasGrassEnergyAttached:
	or CARD_LOCATION_PLAY_AREA
	ld e, a

	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp e
	jr nz, .next
	ld a, l
	ld b, TYPE_ENERGY_GRASS
	bank1call IsCardEnergyOfType
	jr c, .no_carry
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	scf
	ret
.no_carry
	ld a, l
	or a
	ret

; +10 damage for each Water Energy that isn't needed to pay the attack's cost, up to +20.
; other Energy pays the Colorless part of the cost first.
; input: b = Water Energy in the cost, c = Colorless Energy in the cost
ApplyExtraWaterEnergyDamageBonus:
	ld a, [wMetronomeEnergyCost]
	or a
	jr z, .not_metronome
	ld c, a ; amount of colorless needed for Metronome
	ld b, 0 ; no Water energy needed for Metronome

.not_metronome
	push bc
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	pop bc

	ld a, [wAttachedEnergies + WATER]
	sub b
	jr c, .skip_bonus
	ld d, a ; Water Energy left after paying the Water part
	ld a, [wTotalAttachedEnergies]
	sub b
	sub c
	jr c, .skip_bonus
	jr z, .skip_bonus
	; the bonus can't be more than all the Energy left, because
	; Energy that provides every type also counts as Water Energy
	cp d
	jr c, .got_amount
	ld a, d
.got_amount
	cp 3
	jr c, .less_than_3
	ld a, 2 ; cap this to 2 for bonus effect
.less_than_3
	call ATimes10
	call AddToDamage ; add 10 * a to damage

.skip_bonus
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ret

KinglerFlail_AIEffect:
	call KinglerFlail_HPCheck
	jp SetDefiniteAIDamage

KinglerFlail_HPCheck:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	call SetDefiniteDamage
	ret

GolduckHyperBeam_PlayerSelectEffect:
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	or a
	jr z, .no_energy

; draw Energy Card list screen
	ldtx hl, ChooseDiscardEnergyCardFromOpponentText
	call DrawWideTextBox_WaitForInput
	xor a ; PLAY_AREA_ARENA
	call CreateArenaOrBenchEnergyCardList
	xor a ; PLAY_AREA_ARENA
	bank1call DisplayEnergyDiscardScreen

.loop_input
	bank1call HandleEnergyDiscardMenuInput
	jr c, .loop_input

	call SwapTurn
	ldh a, [hTempCardIndex_ff98]
	ldh [hTemp_ffa0], a ; store selected card to discard
	ret

.no_energy
	call SwapTurn
	ld a, -1
	ldh [hTemp_ffa0], a
	or a
	ret

GolduckHyperBeam_AISelectEffect:
	call AIPickEnergyCardToDiscardFromDefendingPokemon
	ldh [hTemp_ffa0], a
	ret

GolduckHyperBeam_DiscardEffect:
	call HandleNoDamageOrEffect
	ret c ; return if attack had no effect

	; check if energy card was chosen to discard
	ldh a, [hTemp_ffa0]
	cp -1
	ret z ; return if none selected

	; discard Defending card's energy
	call SwapTurn
	call PutCardInDiscardPile
	ld a, DUELVARS_ARENA_CARD_LAST_TURN_EFFECT
	call GetTurnDuelistVariable
	ld [hl], LAST_TURN_EFFECT_DISCARD_ENERGY
	call SwapTurn
	ret

WailmerWaterGunEffect:
	lb bc, 1, 1
	jp ApplyExtraWaterEnergyDamageBonus

; returns carry if Defending Pokemon has no attacks
; Amnesia: the Defending Pokemon can't use the chosen attack next turn.
; any card can use AmnesiaEffectCommands.
; returns carry if the Defending Pokemon has no attacks (only Pkmn Powers or empty slots)
Amnesia_CheckAttacks:
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer2_FromDeckIndex
	ld e, FIRST_ATTACK_OR_PKMN_POWER
.loop
	ld a, e
	ld hl, wLoadedCard2Atk1
	call GetAttackSlotFromHL
	ld bc, CARD_DATA_ATTACK1_NAME - CARD_DATA_ATTACK1
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .next
	ld bc, CARD_DATA_ATTACK1_CATEGORY - (CARD_DATA_ATTACK1_NAME + 1)
	add hl, bc
	ld a, [hl]
	cp POKEMON_POWER
	jr nz, .has_attack
.next
	inc e
	ld a, e
	cp NUM_ATTACK_SLOTS
	jr c, .loop
	call SwapTurn
	ldtx hl, NoAttackMayBeChoosenText
	scf
	ret
.has_attack
	call SwapTurn
	or a
	ret

Amnesia_AISelectEffect:
	call AIPickAttackForAmnesia
	ldh [hTemp_ffa0], a
	ret

PlayerPickAttackForAmnesia:
	ldtx hl, ChooseAttackOpponentWillNotBeAbleToUseText
	call DrawWideTextBox_WaitForInput
	call HandleDefendingPokemonAttackSelection
	ld a, e
	ldh [hTemp_ffa0], a
	ret

; applies the Amnesia effect on the defending Pokemon,
; for the attack index in hTemp_ffa0.
ApplyAmnesiaToAttack:
	ld a, SUBSTATUS2_AMNESIA
	call ApplySubstatus2ToDefendingCard
	ld a, [wNoDamageOrEffect]
	or a
	ret nz ; no effect

; set selected attack as disabled
	ld a, DUELVARS_ARENA_CARD_DISABLED_ATTACK_INDEX
	call GetNonTurnDuelistVariable
	ldh a, [hTemp_ffa0]
	ld [hl], a

	ld l, DUELVARS_ARENA_CARD_LAST_TURN_EFFECT
	ld [hl], LAST_TURN_EFFECT_AMNESIA

	call IsPlayerTurn
	ret c ; return if Player

; the rest of the routine if for Opponent
; to announce which attack was used for Amnesia.
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ld d, a
	ldh a, [hTemp_ffa0]
	ld e, a
	call GetAttackName
	call LoadTxRam2
	ldtx hl, WasChosenForTheEffectOfAmnesiaText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	ret

ClampEffect:
	ld a, ATK_ANIM_HIT_EFFECT
	ld [wLoadedAttackAnimation], a
	ldtx de, SuccessCheckIfHeadsAttackIsSuccessfulText
	call TossCoin_BankB
	jp c, ParalysisEffect
; unsuccessful
	xor a ; ATK_ANIM_NONE
	ld [wLoadedAttackAnimation], a
	call SetDefiniteDamage
	call SetWasUnsuccessful
	ret

Quickfreeze_Paralysis50PercentEffect:
	ldtx de, ParalysisCheckText
	call TossCoin_BankB
	jr c, .heads

.tails
	call SetWasUnsuccessful
	bank1call DrawDuelMainScene
	bank1call PrintFailedEffectText
	call WaitForWideTextBoxInput
	ret

.heads
	call ParalysisEffect
	ldh a, [hTempPlayAreaLocation_ff9d]
;	fallthrough

; show the animation of a Poke-Power used by the Pokemon in play area location a,
; then apply the Special Condition that was just queued
ApplyPowerSpecialCondition:
	ld b, a
	ld c, $00
	ldh a, [hWhoseTurn]
	ld h, a
	bank1call PlayAttackAnimation
	bank1call PlayStatusConditionQueueAnimations
	bank1call WaitAttackAnimation
	bank1call ApplyStatusConditionQueue
	bank1call DrawDuelHUDs
	bank1call PrintFailedEffectText
	call c, WaitForWideTextBoxInput
	ret

PlayerPickFireEnergyCardToDiscard:
	call CreateListOfFireEnergyAttachedToArena
	xor a ; PLAY_AREA_ARENA
	bank1call DisplayEnergyDiscardScreen
	bank1call HandleEnergyDiscardMenuInput
	ldh a, [hTempCardIndex_ff98]
	ldh [hTemp_ffa0], a
	ret

AIPickFireEnergyCardToDiscard:
	call CreateListOfFireEnergyAttachedToArena
	ld a, [wDuelTempList]
	ldh [hTemp_ffa0], a ; pick first in list
	ret

; return carry if no Fire Energy attached
FlareonFlamethrower_CheckEnergy:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ldtx hl, NotEnoughFireEnergyText
	ld a, [wAttachedEnergies + FIRE]
	cp 1
	ret

FlareonFlamethrower_PlayerSelectEffect:
	call PlayerPickFireEnergyCardToDiscard
	ret

FlareonFlamethrower_AISelectEffect:
	call AIPickFireEnergyCardToDiscard
	ret

FlareonFlamethrower_DiscardEffect:
	ldh a, [hTemp_ffa0]
	call PutCardInDiscardPile
	ret

MagmarSmokescreenEffect:
	ld a, SUBSTATUS2_SMOKESCREEN
	call ApplySubstatus2ToDefendingCard
	ret

; return carry if no Fire Energy attached
CombuskenFlamethrower_CheckEnergy:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ldtx hl, NotEnoughFireEnergyText
	ld a, [wAttachedEnergies + FIRE]
	cp 1
	ret

CombuskenFlamethrower_PlayerSelectEffect:
	call PlayerPickFireEnergyCardToDiscard
	ret

CombuskenFlamethrower_AISelectEffect:
	call AIPickFireEnergyCardToDiscard
	ret

CombuskenFlamethrower_DiscardEffect:
	ldh a, [hTemp_ffa0]
	call PutCardInDiscardPile
	ret

FlareonRage_AIEffect:
	call FlareonRage_DamageBoostEffect
	jp SetDefiniteAIDamage

FlareonRage_DamageBoostEffect:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	call AddToDamage
	ret

; output in de the number of energy cards
; attached to the Defending Pokemon times 10.
; used for attacks that deal 10x number of energy
; cards attached to the Defending card.
GetEnergyAttachedMultiplierDamage:
	call SwapTurn
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable

	ld c, 0
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	; is in Arena
	ld a, l
	call GetCardIDFromDeckIndex
	call GetCardType
	and TYPE_ENERGY
	jr z, .next
	; is Energy attached to Arena card
	inc c
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop

	call SwapTurn
	ld l, c
	ld h, 0
	ld b, 0
	add hl, hl ; hl =  2 * c
	add hl, hl ; hl =  4 * c
	add hl, bc ; hl =  5 * c
	add hl, hl ; hl = 10 * c
	ld e, l
	ld d, h
	ret

; draws list of Energy Cards in Discard Pile
; for Player to select from.
; the Player can select up to 2 cards from the list.
; these cards are given in $ff-terminated list
; in hTempList.
HandleEnergyCardsInDiscardPileSelection:
	push hl
	xor a
	ldh [hCurSelectionItem], a
	call CreateEnergyCardListFromDiscardPile_AllEnergy
	pop hl
	jr c, .finish

	call DrawWideTextBox_WaitForInput
.loop
; draws Discard Pile screen and textbox,
; and handles Player input
	bank1call InitAndDrawCardListScreenLayout
	ldtx hl, ChooseAnEnergyCardText
	ldtx de, PlayerDiscardPileText
	bank1call SetCardListHeaderText
	bank1call DisplayCardList
	jr nc, .selected

; Player is trying to exit screen,
; but can select up to 2 cards total.
; prompt Player to confirm exiting screen.
	ld a, 2
	call AskWhetherToQuitSelectingCards
	jr c, .loop
	jr .finish

.selected
; a card was selected, so add it to list
	call GetNextPositionInTempList
	ldh a, [hTempCardIndex_ff98]
	ld [hl], a
	call RemoveCardFromDuelTempList
	or a
	jr z, .finish ; no more cards?
	ldh a, [hCurSelectionItem]
	cp 2
	jr c, .loop ; already selected 2 cards?

.finish
; place terminating byte on list
	call GetNextPositionInTempList
	ld [hl], $ff
	or a
	ret

GengarDarkMind_PlayerSelectEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	jr nc, .has_bench
; no bench Pokemon to damage.
	ld a, $ff
	ldh [hTemp_ffa0], a
	ret

.has_bench
; opens Play Area screen to select Bench Pokemon
; to damage, and store it before returning.
	ldtx hl, ChoosePkmnInTheBenchToGiveDamageText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	bank1call HasAlivePokemonInBench
.loop_input
	bank1call OpenPlayAreaScreenForSelection
	jr c, .loop_input
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	call SwapTurn
	ret

GengarDarkMind_AISelectEffect:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c ; return if no Bench Pokemon
; just pick Pokemon with lowest remaining HP.
	call AIFindTargetForBenchAttack
	ldh [hTemp_ffa0], a
	ret

GengarDarkMind_DamageBenchEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z ; no target chosen
	call SwapTurn
	ld b, a
	ld de, 10
	call DealDamageToPlayAreaPokemon_RegularAnim
	call SwapTurn
	ret

TransparencyEffect:
	scf
	ret

HypnoDarkMind_PlayerSelectEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	jr nc, .has_bench
; no bench Pokemon to damage.
	ld a, $ff
	ldh [hTemp_ffa0], a
	ret

.has_bench
; opens Play Area screen to select Bench Pokemon
; to damage, and store it before returning.
	ldtx hl, ChoosePkmnInTheBenchToGiveDamageText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	bank1call HasAlivePokemonInBench
.loop_input
	bank1call OpenPlayAreaScreenForSelection
	jr c, .loop_input
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	call SwapTurn
	ret

HypnoDarkMind_AISelectEffect:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c ; return if no Bench Pokemon
; just pick Pokemon with lowest remaining HP.
	call AIFindTargetForBenchAttack
	ldh [hTemp_ffa0], a
	ret

HypnoDarkMind_DamageBenchEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z ; no target chosen
	call SwapTurn
	ld b, a
	ld de, 10
	call DealDamageToPlayAreaPokemon_RegularAnim
	call SwapTurn
	ret

; returns carry if Turn Duelist
; has no Stage1 or Stage2 cards in Play Area.
CheckIfTurnDuelistHasEvolvedCards:
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ld d, h
	ld e, DUELVARS_ARENA_CARD_STAGE
.loop
	ld a, [hli]
	cp $ff
	jr z, .set_carry
	ld a, [de]
	inc de
	or a
	jr z, .loop ; is Basic Stage
	ret
.set_carry
	scf
	ret

; handles Player selection of an evolved card in Play Area.
; returns carry if Player cancelled operation.
HandleEvolvedCardSelection:
	bank1call HasAlivePokemonInPlayArea
.loop
	bank1call OpenPlayAreaScreenForSelection
	ret c
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	or a
	jr z, .loop ; if Basic, loop
	ret

; finds first occurrence in Play Area
; of Stage 1 or 2 card, and outputs its
; Play Area location in a, with carry set.
; if none found, don't return carry set.
FindFirstNonBasicCardInPlayArea:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a

	ld b, PLAY_AREA_ARENA
	ld l, DUELVARS_ARENA_CARD_STAGE
.loop
	ld a, [hli]
	or a
	jr nz, .not_basic
	inc b
	dec c
	jr nz, .loop
	or a
	ret
.not_basic
	ld a, b
	scf
	ret

MewtwoEnergyAbsorption_CheckDiscardPile:
	call CreateEnergyCardListFromDiscardPile_AllEnergy
	ldtx hl, ThereAreNoEnergyCardsInDiscardPileText
	ret

MewtwoEnergyAbsorption_PlayerSelectEffect:
	ldtx hl, Choose2EnergyCardsFromDiscardPileToAttachText
	call HandleEnergyCardsInDiscardPileSelection
	ret

MewtwoEnergyAbsorption_AISelectEffect:
; AI picks first 2 energy cards
	call CreateEnergyCardListFromDiscardPile_AllEnergy
	ld hl, wDuelTempList
	ld de, hTempList
	ld c, 2
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	ld [de], a
	inc de
	dec c
	jr nz, .loop
.done
	ld a, $ff ; terminating byte
	ld [de], a
	ret

MewtwoEnergyAbsorption_AddToHandEffect:
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	ret z
	push hl
	call MoveDiscardPileCardToHand
	call GetTurnDuelistVariable
	ld [hl], CARD_LOCATION_ARENA
	pop hl
	jr .loop

CuboneRage_AIEffect:
	call CuboneRage_DamageBoostEffect
	jp SetDefiniteAIDamage

CuboneRage_DamageBoostEffect:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	call AddToDamage
	ret

TripleCoin20_AIEffect:
	ld a, 60 / 2
	lb de, 0, 60
	jp SetExpectedAIDamage

TripleCoin20_MultiplierEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 3
	call TossCoinATimes_BankB
	add a
	call ATimes10
	call SetDefiniteDamage
	ret

EarthquakeEffect:
	ld a, TRUE
	ld [wIsDamageToSelf], a
	ld a, 10
	call DealDamageToAllBenchedPokemon
	ret

ElectabuzzQuickAttack_DamageBoostEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	call TossCoin_BankB
	ret nc ; return if tails
	ld a, 20
	call AddToDamage
	ret

ThunderboltEffect:
	xor a ; PLAY_AREA_ARENA
	call CreateArenaOrBenchEnergyCardList
	ld hl, wDuelTempList
; put all energy cards in Discard Pile
.loop
	ld a, [hli]
	cp $ff
	ret z
	call PutCardInDiscardPile
	jr .loop

ThunderJolt_Recoil50PercentEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, IfTailsDamageToYourselfTooText
	call TossCoin_BankB
	ldh [hTemp_ffa0], a
	ret

ThunderJolt_RecoilEffect:
	ld hl, 10
	call LoadTxRam3
	ldh a, [hTemp_ffa0]
	or a
	ret nz ; return if was heads
	ld a, 10
	call DealRecoilDamageToSelf
	ret

RaichuAgilityEffect:
	ldtx de, IfHeadsDoNotReceiveDamageOrEffectText
	call TossCoin_BankB
	ret nc ; skip if got tails
	ld a, ATK_ANIM_AGILITY_PROTECT
	ld [wLoadedAttackAnimation], a
	ld a, SUBSTATUS1_AGILITY
	call ApplySubstatus1ToAttackingCard
	ret

Gigashock_BenchDamageEffect:
	call SwapTurn
	ld hl, hTempList
.loop_selection
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	ld b, a
	ld de, 10
	call DealDamageToPlayAreaPokemon_RegularAnim
	pop hl
	jr .loop_selection
.done
	call SwapTurn
	ret

ElectrodeSonicboom_UnaffectedByColorEffect:
	ld hl, wDamage + 1
	set UNAFFECTED_BY_WEAKNESS_RESISTANCE_F, [hl]
	ret

ElectrodeSonicboom_NullEffect:
	ret

EnergySpike_AttachEnergyEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	jr z, .done

; add card to hand and attach it to the selected Pokemon
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ldh a, [hTempPlayAreaLocation_ffa1]
	ld e, a
	ldh a, [hTemp_ffa0]
	call PutHandCardInPlayArea
	call IsPlayerTurn
	jr c, .done

; not Player, so show detail screen
; and which Pokemon was chosen to attach Energy.
	ldh a, [hTempPlayAreaLocation_ffa1]
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer1_FromDeckIndex
	ld hl, wLoadedCard1Name
	ld de, wTxRam2_b
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ldh a, [hTemp_ffa0]
	ldtx hl, AttachedEnergyToPokemonText
	bank1call DisplayCardDetailScreen

.done
	call ShuffleCardsInDeck
	ret

JolteonDoubleKick_AIEffect:
	ld a, 40 / 2
	lb de, 0, 40
	jp SetExpectedAIDamage

JolteonDoubleKick_MultiplierEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	add a ; a = 2 * heads
	call ATimes10
	call SetDefiniteDamage
	ret

EeveeQuickAttack_AIEffect:
	ld a, (10 + 20) / 2
	lb de, 10, 20
	jp SetExpectedAIDamage

EeveeQuickAttack_DamageBoostEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	call TossCoin_BankB
	ret nc ; return if tails
	ld a, 10
	call AddToDamage
	ret

; these are effect commands that Mirror Move uses
; in order to mimic last turn's attack.
; it covers all possible effect steps to perform its commands
; (i.e. selection for Amnesia and Energy discarding attacks, etc)

DragoniteLv45Slam_AIEffect:
	ld a, (40 * 2) / 2
	lb de, 0, 80
	jp SetExpectedAIDamage

DragoniteLv45Slam_MultiplierEffect:
	ld hl, 40
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	add a
	add a
	call ATimes10
	call SetDefiniteDamage
	ret

ThickSkinnedEffect:
	scf
	ret

FetchEffect:
	ldtx hl, Draw1CardFromTheDeckText
	call DrawWideTextBox_WaitForInput
	bank1call DisplayDrawOneCardScreen
	call DrawCardFromDeck
	ret c ; return if deck is empty
	call AddCardToHand
	call LoadCardDataToBuffer1_FromDeckIndex
	ld a, [wDuelistType]
	cp DUELIST_TYPE_PLAYER
	ret nz
	; show card on screen if it was Player
	bank1call OpenCardPage_FromHand
	ret

; return carry if Defending Pokemon has no attacks
HurricaneEffect:
	call HandleNoDamageOrEffect
	ret c ; is unaffected

	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	or a
	ret z ; return if Pokemon was KO'd

; look at all the card locations and put all cards
; that are in the Arena in the hand.
	call SwapTurn
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop_locations
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next_card
	; card in Arena found, put in hand
	ld a, l
	call AddCardToHand
.next_card
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop_locations

; empty the Arena card slot
	ld l, DUELVARS_ARENA_CARD
	ld a, [hl]
	ld [hl], $ff
	ld l, DUELVARS_ARENA_CARD_HP
	ld [hl], 0
	call LoadCardDataToBuffer1_FromDeckIndex
	ld hl, wLoadedCard1Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2
	ldtx hl, PokemonAndAllAttachedCardsReturnedToHandText
	call DrawWideTextBox_WaitForInput
	xor a
	ld [wDuelDisplayedScreen], a
	call SwapTurn
	ret

FlingSelectEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	jr nc, .switch
	; no Bench Pokemon
	ld a, $ff
	ldh [hTemp_ffa0], a
	ret
.switch
	call DuelistSelectForcedSwitch
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ret

FlingSwitchEffect:
	ldh a, [hTemp_ffa0]
	call HandleSwitchDefendingPokemonEffect
	ret

;	fallthrough

; return carry if no Pokemon in Bench
TrainerCardAsPokemon_BenchCheck:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ldtx hl, EffectNoPokemonOnTheBenchText
	cp 2
	ret

TrainerCardAsPokemon_PlayerSelectSwitch:
	ldh a, [hTemp_ffa0]
	or a
	ret nz ; no need to switch if it's not Arena card

	ldtx hl, SelectPokemonToPlaceInTheArenaText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTempPlayAreaLocation_ffa1], a
	ret

TrainerCardAsPokemon_DiscardEffect:
	ldh a, [hTemp_ffa0]
	ld e, a
	call MovePlayAreaCardToDiscardPile
	ldh a, [hTemp_ffa0]
	or a
	jr nz, .shift_cards
	ldh a, [hTempPlayAreaLocation_ffa1]
	ld e, a
	call SwapArenaWithBenchPokemon
.shift_cards
	call ShiftAllPokemonToFirstPlayAreaSlots
	ret

; checks if there is at least one Energy card
; attached to some card in the Turn Duelist's Play Area.
; return no carry if one is found,
; and returns carry set if none is found.
CheckIfThereAreAnyEnergyCardsAttached:
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop_deck
	ld a, [hl]
	bit CARD_LOCATION_PLAY_AREA_F, a
	jr z, .next_card ; skip if not in Play Area
	ld a, l
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	cp TYPE_TRAINER
	jr z, .next_card ; skip if it's a Trainer card
	cp TYPE_ENERGY
	jr nc, .found
.next_card
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop_deck
	scf
	ret
.found
	or a
	ret

; handles Player selection for Pokemon in Play Area,
; then opens screen to choose one of the energy cards
; attached to that selected Pokemon.
; outputs the selection in:
;	[hTemp_ffa0] = play area location
;	[hTempPlayAreaLocation_ffa1] = index of energy card
HandlePokemonAndEnergySelectionScreen:
.start
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	ret c ; exit if B is pressed
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	or a
	jr nz, .has_energy
	ldtx hl, NoEnergyCardsText
	call DrawWideTextBox_WaitForInput
	jr .start ; loop back to start

.has_energy
	ldh a, [hCurMenuItem]
	bank1call CreateArenaOrBenchEnergyCardList
	ldh a, [hCurMenuItem]
	bank1call DisplayEnergyDiscardScreen
	bank1call HandleEnergyDiscardMenuInput
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ldh a, [hTempCardIndex_ff98]
	ldh [hTempPlayAreaLocation_ffa1], a
	ret

; returns carry if opponent has no energy cards attached
EnergyRemoval_EnergyCheck:
	call SwapTurn
	call CheckIfThereAreAnyEnergyCardsAttached
	ldtx hl, NoEnergyAttachedToOpponentsActiveText
	call SwapTurn
	ret

EnergyRemoval_PlayerSelection:
	ldtx hl, ChoosePokemonToRemoveEnergyFromText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	call HandlePokemonAndEnergySelectionScreen
	call SwapTurn
	ret

EnergyRemoval_AISelection:
	call AIPickEnergyCardToDiscardFromDefendingPokemon
	ret

EnergyRemoval2_DiscardEffect:
	ldtx de, TrainerCardSuccessCheckText
	call TossCoin_BankB
	ret nc ; tails
	call SwapTurn
	ldh a, [hTempPlayAreaLocation_ffa1]
	call PutCardInDiscardPile
	call SwapTurn
	call IsPlayerTurn
	ret c

; show Player which Pokemon was affected
	call SwapTurn
	ldh a, [hTemp_ffa0]
	call DrawPlayAreaScreenToShowChanges
	call SwapTurn
	ret

; return carry if no other card in hand to discard
; or if there are no Basic Energy cards in Discard Pile.
; return carry if no cards left in Deck.
EnergySearch_DeckCheck:
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	cp DECK_SIZE
	ccf
	ldtx hl, NoCardsLeftInTheDeckText
	ret

EnergySearch_PlayerSelection:
	ld a, $ff
	ldh [hTemp_ffa0], a
	call CreateDeckCardList
	ldtx hl, Choose1BasicEnergyCardFromDeckText
	ld a, SEARCHEFFECT_BASIC_ENERGY
	ldtx bc, BasicEnergyText
	call LookForCardsInDeck
	ret c ; skip showing deck

	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu
	ldtx hl, ChooseBasicEnergyCardText
	ldtx de, DuelistDeckText
	bank1call SetCardListHeaderText
.read_input
	bank1call DisplayCardList
	jr c, .try_exit ; B pressed?
	ldh a, [hTempCardIndex_ff98]
	ldh [hTemp_ffa0], a
	call CheckIfCardIsBasicEnergy
	jr c, .play_sfx
	or a
	ret
.play_sfx
	call PlaySFX_InvalidChoice
	jr .read_input

.try_exit
; check if Player can exit without selecting anything
	ld hl, wDuelTempList
.next_card
	ld a, [hli]
	cp $ff
	jr z, .exit
	call CheckIfCardIsBasicEnergy
	jr c, .next_card
	jr .read_input ; no, has to select Energy card
.exit
	ld a, $ff
	ldh [hTemp_ffa0], a
	or a
	ret

EnergySearch_AddToHandEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	jr z, .done
; add to hand
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	call IsPlayerTurn
	jr c, .done ; done if Player played card
; display card in screen
	ldh a, [hTemp_ffa0]
	ldtx hl, WasPlacedInTheHandText
	bank1call DisplayCardDetailScreen
.done
	call ShuffleCardsInDeck
	ret

; check if card index in a is a Basic Energy card.
; returns carry in case it's not.
CheckIfCardIsBasicEnergy:
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	cp TYPE_ENERGY
	jr c, .not_basic_energy
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr nc, .not_basic_energy
; is basic energy
	or a
	ret
.not_basic_energy
	scf
	ret

Potion_DamageCheck:
	call CheckIfPlayAreaHasAnyDamage
	ldtx hl, NoPokemonWithDamageCountersText
	ret

Potion_PlayerSelection:
	bank1call HasAlivePokemonInPlayArea
.read_input
	bank1call OpenPlayAreaScreenForSelection
	ret c ; exit is B was pressed
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ld e, a
	call GetCardDamageAndMaxHP
	or a
	jr z, .read_input ; no damage, loop back to start
; cap damage
	ld c, 20
	cp 20
	jr nc, .skip_cap
	ld c, a
.skip_cap
	ld a, c
	ldh [hTempPlayAreaLocation_ffa1], a
	or a
	ret

Potion_HealEffect:
	ldh a, [hTemp_ffa0]
	ldh [hTempPlayAreaLocation_ff9d], a
	ldh a, [hTempPlayAreaLocation_ffa1]
	call HealPlayAreaCardHP
	ret

; draw c cards, without showing them one by one
DrawCardsFromDeck:
	ld a, c
	bank1call DisplayDrawNCardsScreen
.draw_loop
	call DrawCardFromDeck
	jr c, .done
	call AddCardToHand
	dec c
	jr nz, .draw_loop
.done
	ret

ProfessorOaksResearchEffect:
	call DiscardPlayedCardAndShuffleHandIntoDeck
	ld c, 5
	jr DrawCardsFromDeck

DiscardPlayedCardAndShuffleHandIntoDeck:
	bank1call PutPlayedTrainerAway
;	fallthrough

ShuffleHandIntoDeck:
	call CreateHandCardList
	call SortCardsInDuelTempListByID
	ld hl, wDuelTempList
.loop_return_deck
	ld a, [hli]
	cp $ff
	jp z, ShuffleCardsInDeck
	call RemoveCardFromHand
	call ReturnCardToDeck
	jr .loop_return_deck

; return carry if Bench is full.
Fossil_BenchCheck:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp MAX_PLAY_AREA_POKEMON
	ccf
	ldtx hl, NoSpaceOnTheBenchText
	ret

Fossil_PlaceInPlayAreaEffect:
	ldh a, [hTempCardIndex_ff9f]
	call PutHandPokemonCardInPlayArea
	farcall HandleMagmaHideout
	ret

; return carry if Arena card has no status to heal.
FullHeal_StatusCheck:
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	or a
	ret nz
	ldtx hl, NotAffectedByPoisonSleepParalysisOrConfusionText
	scf
	ret

FullHeal_ClearStatusEffect:
	ld a, ATK_ANIM_FULL_HEAL
	call PlayTrainerEffectAnimation
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	ld [hl], NO_STATUS
	bank1call DrawDuelHUDs
	ret

; return carry if no Pokemon in the Bench.
Switch_BenchCheck:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ldtx hl, EffectNoPokemonOnTheBenchText
	cp 2
	ret

Switch_PlayerSelection:
	ldtx hl, SelectPkmnOnBenchToSwitchWithActiveText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ret

Switch_SwitchEffect:
	ldh a, [hTemp_ffa0]
	ld e, a
	call SwapArenaWithBenchPokemon
	ret

RareCandy_HandPlayAreaCheck:
	call CreateRareCandyCardListFromHand
	ldtx hl, NoPokemonForRareCandyText
	ret

RareCandy_PlayerSelection:
; create hand list of cards that can evolve a Basic Pokemon
	call CreateRareCandyCardListFromHand
	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu

; handle Player selection of the evolution card
	ldtx hl, PleaseSelectCardText
	ldtx de, DuelistHandText
	bank1call SetCardListHeaderText
	bank1call DisplayCardList
	ret c ; exit if B was pressed

	ldh a, [hTempCardIndex_ff98]
	ldh [hTemp_ffa0], a
	ldtx hl, ChooseBasicPokemonToEvolveText
	call DrawWideTextBox_WaitForInput

; handle Player selection of Basic card to evolve
	bank1call HasAlivePokemonInPlayArea
.read_input
	bank1call OpenPlayAreaScreenForSelection
	ret c ; exit if B was pressed
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTempPlayAreaLocation_ffa1], a
	ld e, a
	ldh a, [hTemp_ffa0]
	ld d, a
	call CheckIfCanEvolveInto_RareCandy
	jr c, .read_input ; loop back if cannot evolve this card
	or a
	ret

RareCandy_EvolveEffect:
	ldh a, [hTempCardIndex_ff9f]
	push af
	ld hl, hTemp_ffa0
	ld a, [hli]
	ldh [hTempCardIndex_ff98], a
	ld a, [hl] ; hTempPlayAreaLocation_ffa1
	ldh [hTempPlayAreaLocation_ff9d], a

; load the Basic Pokemon card name to RAM
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer1_FromDeckIndex
	ld hl, wLoadedCard1Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2

; evolve card, and if it's a Stage 2 overwrite its stage as STAGE2_WITHOUT_STAGE1
	ldh a, [hTempCardIndex_ff98]
	call EvolvePokemonCard
	ld a, [hl]
	cp STAGE2
	jr nz, .got_stage
	ld a, [wLoadedCard2Stage] ; stage of the Pokemon it evolved from
	or a ; cp BASIC
	jr nz, .got_stage
	ld [hl], STAGE2_WITHOUT_STAGE1
.got_stage

; load the evolution card's name to RAM
	ldh a, [hTempCardIndex_ff98]
	call LoadCardDataToBuffer1_FromDeckIndex
	ld a, 18
	call CopyCardNameAndLevel
	xor a
	ld [hl], a ; $0 character
	ld hl, wTxRam2_b
	ld [hli], a
	ld [hl], a

; display Pokemon picture and play sfx,
; print the corresponding card names.
	bank1call DrawLargePictureOfCard
	ld a, SFX_POKEMON_EVOLUTION
	call PlaySFX
	ldtx hl, PokemonEvolvedIntoPokemonText
	call DrawWideTextBox_WaitForInput
	bank1call ProcessPlayedPokemonCard
	pop af
	ldh [hTempCardIndex_ff9f], a
	ret

; creates list in wDuelTempList of all Stage1 and Stage2 Pokemon cards
; in the hand that can evolve a Basic Pokemon card in Play Area
; through use of Rare Candy.
; returns carry if that list is empty.
CreateRareCandyCardListFromHand:
	call CreateHandCardList
	ret c ; return if no hand cards

; check if hand evolution cards can be made
; to evolve a Basic Pokemon in the Play Area and, if so,
; add it to the wDuelTempList.
	ld hl, wDuelTempList
	ld e, l
	ld d, h
.loop_hand
	ld a, [hl]
	cp $ff
	jr z, .done
	call .CheckIfCanEvolveAnyPlayAreaBasicCard
	jr c, .next_hand_card
	ld a, [hl]
	ld [de], a
	inc de
.next_hand_card
	inc hl
	jr .loop_hand

.done
	ld a, $ff ; terminating byte
	ld [de], a
	ld a, [wDuelTempList]
	cp $ff
	scf
	ret z ; return carry if empty
	; not empty
	or a
	ret

; return carry if card in a cannot evolve any
; of the Basic Pokemon in Play Area through Rare Candy.
.CheckIfCanEvolveAnyPlayAreaBasicCard:
	push de
	ld d, a
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	cp TYPE_ENERGY
	jr nc, .set_carry ; skip if not Pokemon card
	ld a, [wLoadedCard2Stage]
	or a
	jr z, .set_carry ; skip if Basic

; check if can evolve any Play Area cards
	push hl
	push bc
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld e, PLAY_AREA_ARENA
.loop_play_area
	push bc
	push de
	call CheckIfCanEvolveInto_RareCandy
	pop de
	pop bc
	jr nc, .done_play_area
	inc e
	dec c
	jr nz, .loop_play_area
; set carry
	scf
.done_play_area
	pop bc
	pop hl
	pop de
	ret
.set_carry
	pop de
	scf
	ret

; return carry if no cards in the Bench.
ScoopUp_BenchCheck:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ldtx hl, EffectNoPokemonOnTheBenchText
	cp 2
	ret

ScoopUp_PlayerSelection:
; print text box
	ldtx hl, ChoosePokemonToScoopUpText
	call DrawWideTextBox_WaitForInput

; handle Player selection
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	ret c ; exit if B was pressed

	ldh [hTemp_ffa0], a
	or a
	ret nz ; if it wasn't the Active Pokemon, we are done

; handle switching to a Pokemon in Bench and store location selected.
	call EmptyScreen
	ldtx hl, SelectPokemonToPlaceInTheArenaText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	ldh [hTempPlayAreaLocation_ffa1], a
	ret

SuperScoopUp_ReturnToHandEffect:
	ldtx de, TrainerCardSuccessCheckText
	call TossCoin_BankB
	ret nc ; tails
;	fallthrough

; return the Pokemon at [hTemp_ffa0] and all cards attached to it to the hand.
; if it's the arena Pokemon, [hTempPlayAreaLocation_ffa1] replaces it
ReturnPokemonAndCardsToHandEffect:
	ldh a, [hTemp_ffa0]
	ld e, a
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ldh [hTempCardIndex_ff98], a

; return the Pokemon and all cards attached to it to the hand
	ld l, DUELVARS_CARD_LOCATIONS
.loop
	ld a, e
	or CARD_LOCATION_PLAY_AREA
	cp [hl]
	ld a, l
	call z, AddCardToHand
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop

; there's nothing left to discard, so this only empties the slot
	call MovePlayAreaCardToDiscardPile

; if the Pokemon was in the Arena, clear status
	ldh a, [hTemp_ffa0]
	or a
	jr nz, .skip_clear_status
	call ClearAllStatusConditions
.skip_clear_status

; if card was not played by Player, show detail screen
; and print corresponding text.
	call IsPlayerTurn
	jr c, .shift_or_switch
	ldtx hl, PokemonWasReturnedFromArenaToHandText
	ldh a, [hTemp_ffa0]
	or a
	jr z, .display_detail_screen
	ldtx hl, PokemonWasReturnedFromBenchToHandText
.display_detail_screen
	ldh a, [hTempCardIndex_ff98]
	bank1call DisplayCardDetailScreen

.shift_or_switch
; if card was in Bench, simply shift Pokemon slots...
	ldh a, [hTemp_ffa0]
	or a
	jr z, .switch
	call ShiftAllPokemonToFirstPlayAreaSlots
	ret

.switch
; ...if Pokemon was in Arena, then switch it with the selected Bench card.
	ldh a, [hTempPlayAreaLocation_ffa1]
	ld d, a
	ld e, PLAY_AREA_ARENA
	call SwapPlayAreaPokemon
	call ShiftAllPokemonToFirstPlayAreaSlots
	ret

; heal 10 damage from each of the turn duelist's damaged Pokemon
FieldMedicEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_ARENA
.loop_play_area
	ld a, e
	ldh [hTempPlayAreaLocation_ff9d], a
	call GetCardDamageAndMaxHP
	or a
	jr z, .next_pkmn
	push de
	ld a, 10
	call HealPlayAreaCardHP
	pop de
.next_pkmn
	inc e
	dec d
	jr nz, .loop_play_area
	ret

; return carry if the deck is empty, or if there are already
; 5 cards in hand (not counting the Care Package being played)
ProfessorBirch_HandDeckCheck:
	farcall GetHandSizeWithSupporter
	ldtx hl, TooManyCardsInHandText
	cp 6 + 1
	ccf
	ret c
	jp PokeBall_DeckCheck

ProfessorBirchEffect:
	farcall GetHandSizeWithSupporter
	; the played card is still in hand at this point
	cpl
	add 6 + 1 + 1 ; a = 7 - hand size
	jr DrawNCardsEffect

; draw a cards, showing each one if it is the player's turn
DrawNCardsEffect:
	ld c, a
	bank1call DisplayDrawNCardsScreen
.loop_draw
	call DrawCardFromDeck
	jr c, .done
	ldh [hTempCardIndex_ff98], a
	call AddCardToHand
	call IsPlayerTurn
	jr nc, .skip_display_screen
	push bc
	bank1call DisplayPlayerDrawCardScreen
	pop bc
.skip_display_screen
	dec c
	jr nz, .loop_draw
.done
	ret

; return carry if no cards in deck
PokeBall_DeckCheck:
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	ldtx hl, NoCardsLeftInTheDeckText
	cp DECK_SIZE
	ccf
	ret

PokeBall_PlayerSelection:
	ldtx de, TrainerCardSuccessCheckText
	call Serial_TossCoin
	ldh [hTempList], a ; store coin result
	ret nc

; create list of all Pokemon cards in deck to search for
	call CreateDeckCardList
	ldtx hl, ChooseBasicOrEvolutionPokemonCardFromDeckText
	ldtx bc, EvolutionCardText
	ld a, SEARCHEFFECT_POKEMON
	call LookForCardsInDeck
	jr c, .no_pkmn ; return if Player chose not to check deck

; handle input
	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu
	ldtx hl, ChoosePokemonCardText
	ldtx de, DuelistDeckText
	bank1call SetCardListHeaderText
.read_input
	bank1call DisplayCardList
	jr c, .try_exit ; B was pressed, check if Player can cancel operation
	ldh a, [hTempCardIndex_ff98]
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	cp TYPE_ENERGY
	jr nc, .play_sfx ; can't select non-Pokemon card
	ldh a, [hTempCardIndex_ff98]
	ldh [hTempList + 1], a
	or a
	ret

.no_pkmn
	ld a, $ff
	ldh [hTempList + 1], a
	or a
	ret

.play_sfx
	call PlaySFX_InvalidChoice
	jr .read_input

.try_exit
; Player can only exit screen if there are no cards to choose
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .no_pkmn
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2Type]
	cp TYPE_ENERGY
	jr nc, .loop
	jr .read_input

PokeBall_AddToHandEffect:
	ldh a, [hTempList]
	or a
	ret z ; return if coin toss was tails

	ldh a, [hTempList + 1]
	cp $ff
	jr z, .done ; skip if no Pokemon was chosen

; add Pokemon card to hand and show in screen if
; it wasn't the Player who played the Trainer card.
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	call IsPlayerTurn
	jr c, .done
	ldh a, [hTempList + 1]
	ldtx hl, WasPlacedInTheHandText
	bank1call DisplayCardDetailScreen
.done
	call ShuffleCardsInDeck
	ret

;	fallthrough

; return carry if non-turn duelist has no benched Pokemon
GustOfWind_BenchCheck:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ldtx hl, EffectNoPokemonOnTheBenchText
	cp 2
	ret

GustOfWind_PlayerSelection:
	ldtx hl, ChooseAPokemonToSwitchWithActivePokemonText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	call SwapTurn
	ret

PokemonReversal_SwitchEffect:
	ldtx de, TrainerCardSuccessCheckText
	call TossCoin_BankB
	ret nc ; tails
;	fallthrough

GustOfWind_SwitchEffect:
; play whirlwind animation
	ld a, ATK_ANIM_GUST_OF_WIND
	call PlayTrainerEffectAnimation

; switch Arena card
	call SwapTurn
	ldh a, [hTemp_ffa0]
	ld e, a
	call SwapArenaWithBenchPokemon
	call SwapTurn
	call ClearDamageReductionSubstatus2
	xor a
	ld [wDuelDisplayedScreen], a
	ret

; input:
;	a = attack animation to play
PlayTrainerEffectAnimation:
	ld [wLoadedAttackAnimation], a
	bank1call ResetAttackAnimationIsPlaying
	lb bc, PLAY_AREA_ARENA, $0
	ldh a, [hWhoseTurn]
	ld h, a
	bank1call PlayAttackAnimation
	bank1call WaitAttackAnimation
	ret

; heals amount of damage in register e for card in
; Play Area location in [hTempPlayAreaLocation_ff9d].
; plays healing animation and prints text with card's name.
; input:
;	e = amount of HP to heal
;	[hTempPlayAreaLocation_ff9d] = Play Area location of card to heal
HealPlayAreaCardHP:
	ld e, a
	ld d, $00

; play heal animation
	push de
	bank1call ResetAttackAnimationIsPlaying
	ld a, ATK_ANIM_HEALING_WIND_PLAY_AREA
	ld [wLoadedAttackAnimation], a
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld b, a
	ld c, $01
	ldh a, [hWhoseTurn]
	ld h, a
	bank1call PlayAttackAnimation
	bank1call WaitAttackAnimation
	pop hl

; print Pokemon card name and damage healed
	push hl
	call LoadTxRam3
	ld hl, $0000
	call LoadTxRam2
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer1_FromDeckIndex
	ld a, 18
	call CopyCardNameAndLevel
	ld [hl], $00 ; terminating character on end of the name
	ldtx hl, PokemonHealedDamageText
	call DrawWideTextBox_WaitForInput
	pop de

; heal the target Pokemon
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add e
	ld [hl], a
	ret

; ---- Hoenn cards ----

ShadowBindEffect:
	ld a, SUBSTATUS2_ACID ; can't retreat next turn
	jp ApplySubstatus2ToDefendingCard

LizardPoisonEffect:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	dec a
	jp z, SleepEffect ; 1 energy
	dec a
	jp z, PoisonEffect ; 2 energies
	dec a
	jr z, .asleep_and_poisoned ; 3 energies
	call BurnEffect ; 4 or more energies
.asleep_and_poisoned
	call PoisonEffect
	jp SleepEffect

TailRap_AIEffect:
	ld a, (50 * 2) / 2
	lb de, 0, 100
	jp SetExpectedAIDamage

TailRap_MultiplierEffect:
	ld hl, 50
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	ld c, a
	add a
	add a
	add c
	call ATimes10
	jp SetDefiniteDamage

Ambush_AIEffect:
	ld a, (30 + 60) / 2
	lb de, 30, 60
	jp SetExpectedAIDamage

Ambush_DamageBoostEffect:
	ld hl, 30
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	call TossCoin_BankB
	ret nc ; tails
	ld a, 30
	jp AddToDamage

Fireworks_CoinEffect:
	ldtx de, FireworksCheckText
	call TossCoin_BankB
	ldh [hTemp_ffa0], a ; 0 if tails
	ret

Fireworks_DiscardEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret nz ; heads
	ld b, CARD_LOCATION_ARENA
	ld de, FIRE_ENERGY
	call FindCardOrRainbowEnergyInLocation
	ret c
	jp PutCardInDiscardPile

FireStream_BenchDamageEffect:
	call SwapTurn
	ld a, 10
	call DealDamageToAllBenchedPokemon
	jp SwapTurn

; AI assumes 0 damage at worst, and leaving 10 HP at best
LifeDrain_AIEffect:
	call LifeDrain_GetDamage
	ld e, a
	ld d, 0
	srl a
	jp SetExpectedAIDamage

LifeDrainEffect:
	ldtx de, LifeDrainCheckText
	call TossCoin_BankB
	jr c, .heads
	xor a
	call SetDefiniteDamage
	jp SetWasUnsuccessful
.heads
	call LifeDrain_GetDamage
	call SetDefiniteDamage
	ld hl, wDamage + 1
	set UNAFFECTED_BY_WEAKNESS_RESISTANCE_F, [hl]
	ret

; output: a = damage that leaves the Defending Pokemon with 10 HP
LifeDrain_GetDamage:
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	or a
	ret z
	sub 10
	ret

EnergyBurst_AIEffect:
	call EnergyBurst_MultiplierEffect
	jp SetDefiniteAIDamage

EnergyBurst_MultiplierEffect:
	call GetEnergyAttachedMultiplierDamage ; Defending Pokemon
	push de
	call SwapTurn
	call GetEnergyAttachedMultiplierDamage ; Gardevoir
	call SwapTurn
	pop hl
	add hl, de
	ld a, l
	ld [wDamage], a
	ld a, h
	ld [wDamage + 1], a
	ret

; same as FindCardInLocation, but if there's no such card then look for Rainbow Energy
FindCardOrRainbowEnergyInLocation:
	call FindCardInLocation
	ret nc
	ld de, RAINBOW_ENERGY
	call FindCardInLocation
	ret nc
	farcall FindBasicEnergyOnDitto
	ret

; looks for a card in the turn duelist's deck. always finds the same one
; on both sides of a link duel, so no data has to be exchanged.
; input:
;	b = CARD_LOCATION_* to search
;	de = card ID
; output:
;	a = deck index of the card
;	carry set if not found
FindCardInLocation:
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp b
	jr nz, .next
	ld a, l
	push bc
	call GetCardIDFromDeckIndex_bc
	call CompareDEtoBC
	pop bc
	ld a, l
	ret z
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	scf
	ret

; return carry if this Pokemon already used its power this turn,
; or if it can't use powers at the moment
OncePerTurnPower_Check:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	call AndUsedPkmnPowerFlag
	jr nz, .already_used
	ldh a, [hTempPlayAreaLocation_ff9d]
	jp CheckIsIncapableOfUsingPkmnPower
.already_used
	ldtx hl, OnlyOncePerTurnText
	scf
	ret

; attach card with deck index a from the hand to Pokemon at
; hPlayAreaEffectTarget, then mark the power as used
AttachEnergyWithPower:
	push af
	ldh a, [hPlayAreaEffectTarget]
	ld e, a
	pop af
	call PutHandCardInPlayArea
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	call SetUsedPkmnPowerFlag
	ldh a, [hPlayAreaEffectTarget]
	call DrawPlayAreaScreenToShowChanges
	jp ExchangeRNG

WaterCall_Check:
	call OncePerTurnPower_Check
	ret c
	ld b, CARD_LOCATION_HAND
	ld de, WATER_ENERGY
	call FindCardInLocation
	ldtx hl, NoWaterEnergyInHandText
	ret

WaterCall_AttachEffect:
	xor a ; PLAY_AREA_ARENA
	ldh [hPlayAreaEffectTarget], a
	ld b, CARD_LOCATION_HAND
	ld de, WATER_ENERGY
	call FindCardInLocation
	ret c
	jr AttachEnergyWithPower

Firestarter_Check:
	call OncePerTurnPower_Check
	ret c
	ld b, CARD_LOCATION_DISCARD_PILE
	ld de, FIRE_ENERGY
	call FindCardInLocation
	ldtx hl, NoFireEnergyInDiscardPileText
	ret c
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp 2
	ldtx hl, EffectNoPokemonOnTheBenchText
	ret

Firestarter_PlayerSelectEffect:
	ldtx hl, ChoosePokemonToAttachEnergyCardText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	ret c ; cancelled
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hPlayAreaEffectTarget], a
	ret

Firestarter_AttachEffect:
	ld b, CARD_LOCATION_DISCARD_PILE
	ld de, FIRE_ENERGY
	call FindCardInLocation
	ret c
	call MoveDiscardPileCardToHand
	call AddCardToHand
	jr AttachEnergyWithPower

PsyShadow_Check:
	call OncePerTurnPower_Check
	ret c
	ld b, CARD_LOCATION_DECK
	ld de, PSYCHIC_ENERGY
	call FindCardInLocation
	ldtx hl, NoPsychicEnergyInDeckText
	ret

PsyShadow_PlayerSelectEffect:
	ldtx hl, ChoosePokemonToAttachEnergyCardText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInPlayArea
.loop_input
	bank1call OpenPlayAreaScreenForSelection
	ret c ; cancelled
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hPlayAreaEffectTarget], a
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	cp 20 + 1
	jr c, .too_weak
	or a
	ret
.too_weak
	call PlaySFX_InvalidChoice ; would be Knocked Out
	jr .loop_input

PsyShadow_AttachEffect:
	ld b, CARD_LOCATION_DECK
	ld de, PSYCHIC_ENERGY
	call FindCardInLocation
	ret c
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	push af
	ldh a, [hPlayAreaEffectTarget]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	sub 20
	ld [hl], a
	call ShuffleCardsInDeck
	pop af
	jp AttachEnergyWithPower

; ---- Hoenn cards, second batch ----

SignsOfEvolution_DeckCheck:
	ld b, CARD_LOCATION_DECK
	ld de, SILCOON
	call FindCardInLocation
	ret nc
	ld b, CARD_LOCATION_DECK
	ld de, BEAUTIFLY
	call FindCardInLocation
	ldtx hl, NoEvolutionCardsInDeckText
	ret

SignsOfEvolution_AddToHandEffect:
	ld a, $ff
	ldh [hTempList], a
	ldh [hTempList + 1], a
	ldh [hTempList + 2], a
	ld b, CARD_LOCATION_DECK
	ld de, SILCOON
	call FindCardInLocation
	jr c, .beautifly
	ldh [hTempList], a
	ldh [hTempList + 1], a ; overwritten if Beautifly is found too
	ld b, CARD_LOCATION_DECK
	ld de, BEAUTIFLY
	call FindCardInLocation
	jr nc, .found_second
	ld a, $ff
.found_second
	ldh [hTempList + 1], a
	jr .show_cards
.beautifly
	ld b, CARD_LOCATION_DECK
	ld de, BEAUTIFLY
	call FindCardInLocation
	jr c, .show_cards
	ldh [hTempList], a
.show_cards
	ld a, 1 ; always show the cards
	jr SearchDeck_AddToHand

; add the cards in hTempList to the hand and shuffle the deck
SearchDeck_AddToHandEffect:
	xor a
;	fallthrough

; input:
;	a = 0 to only show the cards when it's the opponent's turn
SearchDeck_AddToHand:
	ld c, a
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jp z, ShuffleCardsInDeck
	push hl
	push bc
	push af
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ld a, c
	or a
	jr nz, .show_card
	call IsPlayerTurn
	jr c, .skip_show_card
.show_card
	pop af
	push af
	ldtx hl, WasPlacedInTheHandText
	bank1call DisplayCardDetailScreen
.skip_show_card
	pop af
	pop bc
	pop hl
	jr .loop

SearchDeck_PlayerSelect1:
	lb bc, 1, FALSE
	jr SearchDeck_PlayerSelect
SearchDeck_PlayerSelect2Energy:
	lb bc, 2, TRUE
	jr SearchDeck_PlayerSelect
SearchDeck_PlayerSelect2:
	lb bc, 2, FALSE
;	fallthrough

; let the player choose cards from the deck, stopping early with the B button
; input:
;	b = number of cards
;	c = TRUE if only basic Energy cards are allowed
; output:
;	hTempList = chosen cards, $ff-terminated
SearchDeck_PlayerSelect:
	xor a
	ldh [hCurSelectionItem], a
	push bc
	call CreateDeckCardList
	pop bc
.next_card
	push bc
	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu
	ldtx hl, ChooseCardToPlaceInHandText
	ldtx de, DuelistDeckText
	bank1call SetCardListHeaderText
.loop_input
	bank1call DisplayCardList
	jr c, .done
	pop bc
	push bc
	ld a, c
	or a
	jr z, .card_allowed
	ldh a, [hTempCardIndex_ff98]
	call CheckIfCardIsBasicEnergy
	jr nc, .card_allowed
	call PlaySFX_InvalidChoice
	jr .loop_input
.card_allowed
	call GetNextPositionInTempList
	ldh a, [hTempCardIndex_ff98]
	ld [hl], a
	call RemoveCardFromDuelTempList
	pop bc
	jr c, .terminate ; deck is empty
	dec b
	jr nz, .next_card
	jr .terminate
.done
	pop bc
.terminate
	call GetNextPositionInTempList
	ld [hl], $ff
	or a
	ret

SearchDeck_AISelect1:
	lb bc, 1, FALSE
	jr SearchDeck_AISelect
SearchDeck_AISelect2Energy:
	lb bc, 2, TRUE
	jr SearchDeck_AISelect
SearchDeck_AISelect2:
	lb bc, 2, FALSE
;	fallthrough

; same as SearchDeck_PlayerSelect, but takes the first cards that are allowed
SearchDeck_AISelect:
	xor a
	ldh [hCurSelectionItem], a
	push bc
	call CreateDeckCardList
	pop bc
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .terminate
	ld e, a
	ld a, c
	or a
	jr z, .card_allowed
	push hl
	push bc
	push de
	ld a, e
	call CheckIfCardIsBasicEnergy
	pop de
	pop bc
	pop hl
	jr c, .loop
.card_allowed
	push hl
	call GetNextPositionInTempList
	ld [hl], e
	pop hl
	dec b
	jr nz, .loop
.terminate
	call GetNextPositionInTempList
	ld [hl], $ff
	ret

; can only be used against Evolved Pokemon
InvisibleHand_Check:
	ld a, DUELVARS_ARENA_CARD_STAGE
	call GetNonTurnDuelistVariable
	or a
	ldtx hl, DefendingPokemonIsNotEvolvedText
	scf
	ret z
	jp CheckIfDeckIsEmpty

Repulsion_CheckBench:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ldtx hl, EffectNoPokemonOnTheBenchText
	ret

Repulsion_CoinEffect:
	ldtx de, RepulsionCheckText
	call TossCoin_BankB
	ldh [hTemp_ffa0], a ; 0 if tails
	ret c
	jp SetWasUnsuccessful

Repulsion_ReturnEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	jp HurricaneEffect

BattleBlastEffect:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	ld a, [wAttachedEnergies + FIGHTING]
	call ATimes10
	call AddToDamage
	jp SetDefiniteAIDamage

SlackOff_CheckDamage:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	ldtx hl, NoDamageCountersText
	cp 10
	ret

SlackOffEffect:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	ld e, a
	ld d, 0
	call ApplyAndAnimateHPRecovery
;	fallthrough

; the attacking Pokemon can't attack during its owner's next turn
LoafAroundEffect:
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	ld [hl], SUBSTATUS2_LOAFING
	ret

Lunge_AIEffect:
	ld a, 30 / 2
	lb de, 0, 30
	jp SetExpectedAIDamage

MaxEnergySource_AIEffect:
	call MaxEnergySourceEffect
	jp SetDefiniteAIDamage

MaxEnergySourceEffect:
	call SwapTurn
	call GetEnergyAttachedMultiplierDamage
	call SwapTurn
	ld hl, wDamage
	ld [hl], e
	inc hl
	ld [hl], d
	ret

ContinuousHeadbutt_AIEffect:
	ld a, 40
	lb de, 0, 160
	jp SetExpectedAIDamage

ContinuousHeadbutt_MultiplierEffect:
	xor a
	ldh [hTemp_ffa0], a
	ld hl, 40
	call LoadTxRam3
.loop_coin_toss
	ldtx de, FlipUntilTailsText
	xor a
	call TossCoinATimes_BankB
	jr nc, .tails
	ld hl, hTemp_ffa0
	inc [hl]
	jr .loop_coin_toss
.tails
	ldh a, [hTemp_ffa0]
	ld l, a
	ld h, 40
	call HtimesL
	ld de, wDamage
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	ret

SlapDown_AIEffect:
	ld a, 50
	lb de, 40, 60
	jp SetExpectedAIDamage

SlapDown_DamageBoostEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	ld a, 2
	call TossCoinATimes_BankB
	call ATimes10
	jp AddToDamage

Rend_AIEffect:
	call Rend_DamageBoostEffect
	jp SetDefiniteAIDamage

Rend_DamageBoostEffect:
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	call SwapTurn
	or a
	ret z
	ld a, 20
	jp AddToDamage

DoubleSpin_AIEffect:
	ld a, 60
	lb de, 0, 120
	jp SetExpectedAIDamage

DoubleSpin_MultiplierEffect:
	ld hl, 60
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	add a
	ld c, a
	add a
	add c ; a = heads * 6
	call ATimes10
	jp SetDefiniteDamage

; heal 40 damage and fall asleep, replacing any other condition
WailmerRestEffect:
	ld de, 40
	call ApplyAndAnimateHPRecovery
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	ld [hl], ASLEEP
	bank1call DrawDuelHUDs
	ret

WailordTakeDown_RecoilEffect:
	ld a, 20
	jp DealRecoilDamageToSelf

; return carry if there are less than the needed number
; of basic Energy cards attached to the Arena Pokemon
DiscardBasicEnergy_Check1:
	ld b, 1
	jr DiscardBasicEnergy_Check
DiscardBasicEnergy_Check2:
	ld b, 2
DiscardBasicEnergy_Check:
	push bc
	call CreateBasicEnergyAttachedToArenaList
	call CountCardsInDuelTempList
	pop bc
	cp b
	ldtx hl, NotEnoughEnergyCardsText
	ret

; list basic Energy cards attached to the turn duelist's Arena Pokemon
CreateBasicEnergyAttachedToArenaList:
	xor a ; PLAY_AREA_ARENA
	call CreateArenaOrBenchEnergyCardList
;	fallthrough

; remove all cards except basic Energy from wDuelTempList
KeepBasicEnergyInDuelTempList:
	ld hl, wDuelTempList
	ld d, h
	ld e, l
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	ld b, a
	push hl
	push de
	push bc
	call CheckIfCardIsBasicEnergy
	pop bc
	pop de
	pop hl
	jr c, .loop
	ld a, b
	ld [de], a
	inc de
	jr .loop
.done
	ld [de], a
	ret

DiscardBasicEnergy_PlayerSelect1:
	ld b, 1
	jr DiscardBasicEnergy_PlayerSelect
DiscardBasicEnergy_PlayerSelect2:
	ld b, 2
DiscardBasicEnergy_PlayerSelect:
	push bc
	xor a
	ldh [hCurSelectionItem], a
	call CreateBasicEnergyAttachedToArenaList
	xor a ; PLAY_AREA_ARENA
	bank1call DisplayEnergyDiscardScreen
.loop_input
	bank1call HandleEnergyDiscardMenuInput
	pop bc
	ret c ; cancelled
	push bc
	call GetNextPositionInTempList
	ldh a, [hTempCardIndex_ff98]
	ld [hl], a
	call RemoveCardFromDuelTempList
	pop bc
	dec b
	jr nz, .next
	or a
	ret
.next
	push bc
	bank1call DisplayEnergyDiscardMenu
	jr .loop_input

DiscardBasicEnergy_AISelect:
	call CreateBasicEnergyAttachedToArenaList
	ld hl, wDuelTempList
	ld a, [hli]
	ldh [hTempList], a
	ld a, [hl]
	ldh [hTempList + 1], a
	ret

DiscardBasicEnergy_Discard2:
	ldh a, [hTempList + 1]
	call PutCardInDiscardPile
DiscardBasicEnergy_Discard1:
	ldh a, [hTempList]
	jp PutCardInDiscardPile

; output:
;	wDuelTempList = Energy cards in hand
;	carry set if there are none
ListEnergyCardsInHand:
	call CreateHandCardList
	ld hl, wDuelTempList
	ld d, h
	ld e, l
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	ld b, a
	push hl
	push de
	call LoadCardDataToBuffer2_FromDeckIndex
	pop de
	pop hl
	ld a, [wLoadedCard2Type]
	and 1 << TYPE_ENERGY_F
	jr z, .loop
	ld a, b
	ld [de], a
	inc de
	jr .loop
.done
	ld [de], a
	ld a, [wDuelTempList]
	cp $ff
	ccf
	ret z
	or a
	ret

EnergyDraw_Check:
	call OncePerTurnPower_Check
	ret c
	call CheckIfDeckIsEmpty
	ret c
	call ListEnergyCardsInHand
	ldtx hl, NoEnergyCardsInHandText
	ret

EnergyDraw_PlayerSelectEffect:
	call ListEnergyCardsInHand
	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu
	ldtx hl, ChooseTheCardToDiscardText
	ldtx de, DuelistHandText
	bank1call SetCardListHeaderText
	bank1call DisplayCardList
	ldh [hPlayAreaEffectTarget], a ; card to discard
	ret ; carry if cancelled

EnergyDraw_DiscardDrawEffect:
	ldh a, [hPlayAreaEffectTarget]
	call RemoveCardFromHand
	call PutCardInDiscardPile
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	call SetUsedPkmnPowerFlag
	ld a, 3
	jp DrawNCardsEffect

; ---- Metal Pokemon ----

DoubleStab_AIEffect:
	ld a, 20
	lb de, 0, 40
	jp SetExpectedAIDamage

DoubleStab_MultiplierEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	add a
	call ATimes10
	jp SetDefiniteDamage

LaironMagnitudeEffect:
	ld a, TRUE
	ld [wIsDamageToSelf], a
	ld a, 10
	call DealDamageToAllBenchedPokemon
	call SwapTurn
	xor a ; FALSE
	ld [wIsDamageToSelf], a
	ld a, 10
	call DealDamageToAllBenchedPokemon
	jp SwapTurn

OneTwoStrike_AIEffect:
	ld a, 50
	lb de, 30, 70
	jp SetExpectedAIDamage

OneTwoStrike_DamageBoostEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	ld a, 2
	call TossCoinATimes_BankB
	add a
	call ATimes10
	jp AddToDamage

Retaliate_AIEffect:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	ld e, a
	ld d, 0
	srl a
	jp SetExpectedAIDamage

Retaliate_DamageEffect:
	ldtx de, SuccessCheckIfHeadsAttackIsSuccessfulText
	call TossCoin_BankB
	jr c, .heads
	xor a
	call SetDefiniteDamage
	jp SetWasUnsuccessful
.heads
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	jp SetDefiniteDamage

DoubleLariat_AIEffect:
	ld a, 70
	lb de, 0, 140
	jp SetExpectedAIDamage

DoubleLariat_MultiplierEffect:
	ld hl, 70
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	ld c, a
	add a
	add a
	add a
	sub c ; a = heads * 7
	call ATimes10
	jp SetDefiniteDamage

; ---- Hoenn cards, third batch ----

Expect0To20_AIEffect:
	ld a, 20 / 2
	lb de, 0, 20
	jp SetExpectedAIDamage

SteadyPunch_AIEffect:
	ld a, 25
	lb de, 20, 30
	jp SetExpectedAIDamage

SteadyPunch_DamageBoostEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	call TossCoin_BankB
	ret nc
	ld a, 10
	jp AddToDamage

FeintAttack_PlayerSelectEffect:
	ldtx hl, ChooseOpponentsPokemonToDamageText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
	bank1call HasAlivePokemonInPlayArea
.loop_input
	bank1call OpenPlayAreaScreenForSelection
	jr c, .loop_input
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	jp SwapTurn

; go for a Benched Pokemon only if that would Knock it Out
; and the Defending Pokemon would survive
FeintAttack_AISelectEffect:
	xor a ; PLAY_AREA_ARENA
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 40 + 1
	ret c
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c
	call AIFindTargetForBenchAttack
	ld b, a
	add DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 40 + 1
	ret nc
	ld a, b
	ldh [hTemp_ffa0], a
	ret

FeintAttack_DamageEffect:
	call SwapTurn
	ldh a, [hTemp_ffa0]
	ld b, a
	ld de, 40
	call DealDamageToPlayAreaPokemon_RegularAnim
	jp SwapTurn

Blot_HealEffect:
	ld de, 10
	jp ApplyAndAnimateHPRecovery

; shuffle a random card from the opponent's hand into their deck
SurpriseEffect:
	call SwapTurn
	call CreateHandCardList
	jr c, .done ; no cards in hand
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetTurnDuelistVariable
	call Random
	ld e, a
	ld d, $00
	ld hl, wDuelTempList
	add hl, de
	ld a, [hl]
	push af
	call RemoveCardFromHand
	call ReturnCardToDeck
	pop af
	ldtx hl, WasShuffledIntoTheDeckText
	bank1call DisplayCardDetailScreen
	call ShuffleCardsInDeck
.done
	jp SwapTurn

HydroPunchEffect:
	lb bc, 1, 2
	jp ApplyExtraWaterEnergyDamageBonus

PelipperWaterGunEffect:
	lb bc, 0, 2
	jp ApplyExtraWaterEnergyDamageBonus

Charge_CheckDiscardPile:
	ld b, CARD_LOCATION_DISCARD_PILE
	ld de, LIGHTNING_ENERGY
	call FindCardInLocation
	ldtx hl, NoLightningEnergyInDiscardPileText
	ret

Charge_AttachEffect:
	ld b, CARD_LOCATION_DISCARD_PILE
	ld de, LIGHTNING_ENERGY
	call FindCardInLocation
	ret c
	push af
	call MoveDiscardPileCardToHand
	call AddCardToHand
	ld e, PLAY_AREA_ARENA
	call PutHandCardInPlayArea
	pop af
	ldtx hl, WasAttachedText
	bank1call DisplayCardDetailScreen
	ret

Gigashock2_PlayerSelectEffect:
	call Gigashock2_SelectAllIfTwoOrLess
	ret c
	call SwapTurn
	ld hl, hTempList
	ld [hl], $ff
.next
	push hl
	ldtx hl, ChoosePkmnInTheBenchToGiveDamageText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInBench
.loop_input
	bank1call OpenPlayAreaScreenForSelection
	jr c, .loop_input
	ldh a, [hTempList]
	ld c, a
	ldh a, [hTempPlayAreaLocation_ff9d]
	cp c
	jr nz, .not_chosen
	call PlaySFX_InvalidChoice
	jr .loop_input
.not_chosen
	pop hl
	ld [hli], a
	ld [hl], $ff
	ld a, l
	cp LOW(hTempList + 2)
	jr nz, .next
	jp SwapTurn

Gigashock2_AISelectEffect:
	call Gigashock2_SelectAllIfTwoOrLess
	ret c
	call AIFindTargetForBenchAttack
	ld hl, hTempList
	ld [hli], a
	cp PLAY_AREA_BENCH_1
	ld a, PLAY_AREA_BENCH_1
	jr nz, .got_second
	inc a ; PLAY_AREA_BENCH_2
.got_second
	ld [hli], a
	ld [hl], $ff
	ret

; output:
;	carry set if there was no need to choose
Gigashock2_SelectAllIfTwoOrLess:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 3 + 1
	ret nc
	ld c, a
	ld b, PLAY_AREA_BENCH_1
	ld hl, hTempList
.loop
	ld a, b
	cp c
	jr z, .done
	ld [hli], a
	inc b
	jr .loop
.done
	ld [hl], $ff
	scf
	ret

AttractCurrent_PlayerSelectEffect:
	call AttractCurrent_AISelectEffect
	ret c
	ldtx hl, ChoosePokemonToAttachEnergyCardText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInPlayArea
.loop_input
	bank1call OpenPlayAreaScreenForSelection
	jr c, .loop_input
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTempPlayAreaLocation_ffa1], a
	ret

; output:
;	carry set if there's no Energy card to attach
AttractCurrent_AISelectEffect:
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ffa1], a
	ld b, CARD_LOCATION_DECK
	ld de, LIGHTNING_ENERGY
	call FindCardInLocation
	jr nc, .found
	ld a, $ff
.found
	ldh [hTemp_ffa0], a
	ret

DriveOff_Check:
	call OncePerTurnPower_Check
	ret c
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ldtx hl, CanOnlyBeUsedInTheArenaText
	jr nz, .set_carry
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ldtx hl, EffectNoPokemonOnTheBenchText
	cp 2
	ret
.set_carry
	scf
	ret

; the opponent picks which Benched Pokemon comes out.
; in link duels it's always the first one, so that nothing has to be sent
DriveOff_SwitchEffect:
	ld a, DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	call SetUsedPkmnPowerFlag
	ld a, [wDuelType]
	cp DUELTYPE_LINK
	ld a, PLAY_AREA_BENCH_1
	jr z, .got_pokemon
	ldh a, [hTemp_ffa0]
	push af
	call SwapTurn
	bank1call AIDoAction_ForcedSwitch
	call SwapTurn
	pop af
	ldh [hTemp_ffa0], a
	ldh a, [hTempPlayAreaLocation_ff9d]
.got_pokemon
	ldh [hTemp_ffa0], a
	call GustOfWind_SwitchEffect
	bank1call DrawDuelMainScene
	ret

ToxicVibrationEffect:
	ldtx de, IfHeadsPoisonedIfTailsAsleepText
	call TossCoin_BankB
	jp c, PoisonEffect
	jp SleepEffect

ChaoticNoiseEffect:
	ldtx de, IfHeadsConfusedIfTailsAsleepText
	call TossCoin_BankB
	jp c, ConfusionEffect
	jp SleepEffect

Pester_AIEffect:
	call Pester_DamageBoostEffect
	jp SetDefiniteAIDamage

Pester_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	or a
	ret z
	ld a, 20
	jp AddToDamage

TargetSlash_AIEffect:
	call TargetSlash_DamageBoostEffect
	jp SetDefiniteAIDamage

TargetSlash_DamageBoostEffect:
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	call SwapTurn
	cp16_small SEVIPER
	ret nz
	ld a, 30
	jp AddToDamage

SuperSlash_AIEffect:
	call SuperSlash_DamageBoostEffect
	jp SetDefiniteAIDamage

SuperSlash_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_STAGE
	call GetNonTurnDuelistVariable
	or a ; cp BASIC
	ret z
	ld a, 30
	jp AddToDamage

; Seviper's Extra Poison: the Defending Pokemon is now Asleep and Poisoned,
; but only if it's a Pokemon-ex
ExtraPoison_StatusEffect:
	ld_de_var wTempNonTurnDuelistCardID
	bank1call IsPokemonExCardID
	ret nc
	call PoisonEffect
	jp SleepEffect

DeadlyPoison_PlayerSelectEffect:
	call DeadlyPoison_FindEnergy
	ccf
	ret nc ; no Grass Energy
	ldtx hl, DiscardGrassEnergyToPoisonText
	call YesOrNoMenuWithText
	jr nc, .done
	ld a, $ff
	ldh [hTemp_ffa0], a
.done
	or a
	ret

DeadlyPoison_AISelectEffect:
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and POISONED | DOUBLE_POISONED
	jr z, DeadlyPoison_FindEnergy
	ld a, $ff
	ldh [hTemp_ffa0], a
	ret

; output:
;	[hTemp_ffa0] = attached Grass Energy, or $ff and carry if there's none
DeadlyPoison_FindEnergy:
	ld b, CARD_LOCATION_ARENA
	ld de, GRASS_ENERGY
	call FindCardOrRainbowEnergyInLocation
	jr nc, .found
	ld a, $ff
.found
	ldh [hTemp_ffa0], a
	ret

DeadlyPoison_PoisonEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	call PutCardInDiscardPile
	jp PoisonEffect

Judgement_AIEffect:
	ld a, 40
	lb de, 0, 200
	jp SetExpectedAIDamage

Judgement_KnockOutEffect:
	ldtx de, IfBothHeadsKnockedOutText
	ld a, 2
	call TossCoinATimes_BankB
	cp 2
	jr z, .knock_out
	xor a
	call SetDefiniteDamage
	jp SetWasUnsuccessful
.knock_out
	ld a, 200
	call SetDefiniteDamage
	jp ElectrodeSonicboom_UnaffectedByColorEffect

; each card has one "used this turn" flag for the Power in slot 1
; and one for a Power in slots 2-4, picked by [wSelectedAttack].
GetUsedPkmnPowerMask:
	ld a, [wSelectedAttack]
	or a
	ld a, USED_PKMN_POWER_THIS_TURN
	ret z
	ld a, USED_PKMN_POWER2_THIS_TURN
	ret

; input: a = card flags. output: a = the flag for this Power, z set if unused
AndUsedPkmnPowerFlag:
	push bc
	ld b, a
	call GetUsedPkmnPowerMask
	and b
	pop bc
	ret

; sets the flag for this Power in [hl]; keeps af
SetUsedPkmnPowerFlag:
	push af
	call GetUsedPkmnPowerMask
	or [hl]
	ld [hl], a
	pop af
	ret

; ---- Pokemon-ex attacks

HealingEgg_HealEffect:
	bank1call HealingEggHeal
	ret

ChanseyExDoubleEdgeEffect:
	ld a, 60
	jp DealRecoilDamageToSelf

ElectabuzzExQuickAttack_AIEffect:
	ld a, 50
	lb de, 40, 60
	jp SetExpectedAIDamage

HitmonchanExSteadyPunch_AIEffect:
	ld a, 15
	lb de, 10, 20
	jp SetExpectedAIDamage

SkyUppercut_AIEffect:
	call SkyUppercut_IgnoreResistanceEffect
	jp SetDefiniteAIDamage

; adds back the 30 that Resistance to the attacker's type takes away
SkyUppercut_IgnoreResistanceEffect:
	xor a ; PLAY_AREA_ARENA
	call GetPlayAreaCardColor
	call TranslateColorToWR
	ld b, a
	call SwapTurn
	call GetArenaCardResistance
	call SwapTurn
	and b
	ret z
	ld a, 30
	jp AddToDamage

EnergyBall_AIEffect:
	call EnergyBall_DamageBoostEffect
	jp SetDefiniteAIDamage

; +10 for each Energy not used to pay the cost (1), up to +20
EnergyBall_DamageBoostEffect:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	sub 1
	ret c
	ret z
	cp 2
	jr c, .got_amount
	ld a, 2
.got_amount
	call ATimes10
	jp AddToDamage

DoubleScratch_AIEffect:
	ld a, 10
	lb de, 0, 20
	jp SetExpectedAIDamage

DoubleScratch_MultiplierEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 2
	call TossCoinATimes_BankB
	call ATimes10
	jp SetDefiniteDamage

; expects 10 per Pokemon in play, up to 20 per Pokemon
BeatUp_AIEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	call ATimes10
	push af
	add a
	ld e, a
	ld d, 0
	pop af
	jp SetExpectedAIDamage

BeatUp_MultiplierEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	call TossCoinATimes_BankB
	add a
	call ATimes10
	jp SetDefiniteDamage

Rend30_AIEffect:
	call Rend30_DamageBoostEffect
	jp SetDefiniteAIDamage

Rend30_DamageBoostEffect:
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	call SwapTurn
	or a
	ret z
	ld a, 30
	jp AddToDamage

MetalSurge_BenchDamageEffect:
	call SwapTurn
	ld a, 20
	call DealDamageToAllBenchedPokemon
	jp SwapTurn

Feedback_AIEffect:
	call Feedback_SetDamage
	jp SetDefiniteAIDamage

; puts 1 damage counter for each card in the opponent's hand
Feedback_DamageEffect:
	call Feedback_SetDamage
	jp ElectrodeSonicboom_UnaffectedByColorEffect

Feedback_SetDamage:
	call SwapTurn
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetTurnDuelistVariable
	call SwapTurn
	jr SetDamageToATimes10

Psystorm_AIEffect:
	call Psystorm_DamageEffect
	jp SetDefiniteAIDamage

Psystorm_DamageEffect:
	bank1call CountEnergyAttachedInBothPlayAreas
;	fallthrough

; damage = 10 * a (at most 250)
SetDamageToATimes10:
	cp 26
	jr c, .got_amount
	ld a, 25
.got_amount
	call ATimes10
	jp SetDefiniteDamage

; ---- EX Ruby & Sapphire and EX Sandstorm versions of older Pokemon

Recoil10Effect:
	ld a, 10
	jp DealRecoilDamageToSelf

BurnUp_DiscardEffect:
	ldtx de, IfTailsDiscardAllFireEnergyText
	call TossCoin_BankB
	ret c ; heads
	ld a, TYPE_ENERGY_FIRE
;	fallthrough

; discard all Energy cards attached to the Attacking Pokemon that provide a type
; input: a = TYPE_ENERGY_*
DiscardAllEnergyOfType:
	call CreateListOfEnergyAttachedToArena
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	ret z
	call PutCardInDiscardPile
	jr .loop

ChaosFlash_Check:
	call OncePerTurnPower_Check
	ret c
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret z
	ldtx hl, CanOnlyBeUsedInTheArenaText
	scf
	ret

ChaosFlash_ConfuseEffect:
	ld a, DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	call SetUsedPkmnPowerFlag
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	call SwapTurn
	call GetCardIDFromDeckIndex
	call SwapTurn
	ld_var_de wTempNonTurnDuelistCardID
	xor a
	ld [wStatusConditionQueueIndex], a
	ld [wNoDamageOrEffect], a
	ld [wEffectFailed], a
	ldtx de, ConfusionCheckText
	call TossCoin_BankB
	jp nc, Quickfreeze_Paralysis50PercentEffect.tails
	call ConfusionEffect
	xor a ; PLAY_AREA_ARENA
	jp ApplyPowerSpecialCondition

SpecialBlow_AIEffect:
	call SpecialBlow_DamageBoostEffect
	jp SetDefiniteAIDamage

SpecialBlow_DamageBoostEffect:
	call SwapTurn
	ld e, CARD_LOCATION_ARENA
	bank1call CountSpecialEnergy
	call SwapTurn
	ld a, b
	or a
	ret z
	ld a, 40
	jp AddToDamage

; these attacks do damage to a Pokemon chosen by the attacker, [hTemp_ffa0].
; for the Active Pokemon it's done as normal damage, so Weakness and Resistance apply
WaterArrow_ArenaDamageEffect:
	ld a, 20
	jr DamageIfArenaPokemonChosen

ThunderSpear_ArenaDamageEffect:
	ld a, 40
;	fallthrough

DamageIfArenaPokemonChosen:
	ld c, a
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	ld a, c
	jp SetDefiniteDamage

WaterArrow_BenchDamageEffect:
	ld de, 20
	jr DamageIfBenchedPokemonChosen

ThunderSpear_BenchDamageEffect:
	ld de, 40
;	fallthrough

DamageIfBenchedPokemonChosen:
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret z
	ld b, a
	call SwapTurn
	call DealDamageToPlayAreaPokemon_RegularAnim
	jp SwapTurn

WaterArrow_AIEffect:
	ld a, 20
	call SetDefiniteDamage
	jp SetDefiniteAIDamage

ThunderSpear_AIEffect:
	ld a, 40
	call SetDefiniteDamage
	jp SetDefiniteAIDamage

Plasma_AttachEffect:
	call Charge_CheckDiscardPile
	ret c ; no Lightning Energy
	ldtx de, IfHeadsAttachLightningEnergyText
	call TossCoin_BankB
	ret nc
	jp Charge_AttachEffect

LightningStrike_AIEffect:
	ld a, 40
	lb de, 40, 70
	jp SetExpectedAIDamage

LightningStrike_PlayerSelectEffect:
	ldtx hl, DiscardAllLightningText
	call YesOrNoMenuWithText
	ld a, FALSE
	jr c, .got_choice
	inc a ; TRUE
.got_choice
	ldh [hTemp_ffa0], a
	or a
	ret

; only discard to Knock Out the Defending Pokemon
LightningStrike_AISelectEffect:
	xor a ; FALSE
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 40 + 1
	ret c
	cp 70 + 1
	ret nc
	ld a, TRUE
	ldh [hTemp_ffa0], a
	ret

LightningStrike_DamageEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	ld a, 70
	jp SetDefiniteDamage

LightningStrike_DiscardEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	ld a, TYPE_ENERGY_LIGHTNING
	jp DiscardAllEnergyOfType

WaterArrow_AISelectEffect:
	xor a ; PLAY_AREA_ARENA
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 20 + 1
	ret c
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c
	call AIFindTargetForBenchAttack
	ld b, a
	add DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 20 + 1
	ret nc
	ld a, b
	ldh [hTemp_ffa0], a
	ret

Damage20_AIEffect:
	call Damage20Effect
	jp SetDefiniteAIDamage

Damage20Effect:
	ld a, 20
	jp SetDefiniteDamage
