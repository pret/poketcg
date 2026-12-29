; more effect functions, used with far_effect3. The functions that choose cards with a filter
; have to be in effect_functions2.asm

; ---- Ditto's Prismatic Body: basic Energy provides every type, 1 at a time

; input: a = CARD_LOCATION_*. carry if it's a Ditto of the turn holder and Toxic Gas isn't active.
; preserves all registers but af
IsPrismaticBodyAtLocation::
	bit CARD_LOCATION_PLAY_AREA_F, a
	ret z ; also nc
	push hl
	push de
	and CARD_LOCATION_PLAY_AREA - 1
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	inc a ; cp -1
	jr z, .no
	dec a
	call GetCardIDFromDeckIndex
	cp16 DITTO
	jr nz, .no
	call IsToxicGasActive
	ccf
	jr .done
.no
	or a
.done
	pop de
	pop hl
	ret

; the first step of AddAnyTypeEnergies: count basic Energy on Ditto as Energy of any type
; input: e = CARD_LOCATION_* of the Pokemon
ApplyPrismaticBody::
	ld a, e
	call IsPrismaticBodyAtLocation
	ret nc
	ld hl, wAttachedEnergies
	lb bc, 0, TYPE_ENERGY_FIRST_SPECIAL - TYPE_ENERGY
.loop
	ld a, [hl]
	add b
	ld b, a
	xor a
	ld [hli], a
	dec c
	jr nz, .loop
	ld hl, wAttachedAnyTypeEnergies
	ld a, [hl]
	add b
	ld [hl], a
	ld hl, wTotalAttachedEnergies
	ld a, [hl]
	sub b
	ld [hl], a ; it's added again as any type
	ret

; input: b = CARD_LOCATION_*
; output: a = basic Energy card there, if it's on Ditto. carry if not found
FindBasicEnergyOnDitto::
	ld a, b
	call IsPrismaticBodyAtLocation
	ccf
	ret c
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp b
	jr nz, .next
	ld a, l
	call GetCardIDFromDeckIndex
	call GetCardType
	cp TYPE_ENERGY
	jr c, .next
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr nc, .next
	ld a, l
	or a
	ret
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	scf
	ret

; ---- Ditto's Copy: the chosen attack replaces Copy in wLoadedAttack, and is used in its place

; input: b = attack slot. [wAttachedEnergies] = Energy of the Pokemon that copies
; output: d = the Defending Pokemon's deck index, e = the slot.
;         carry if Ditto doesn't have the Energy, or it's not an attack, or it's Copy
; preserves bc
Copy_CanUseSlot:
	push bc
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	ld d, a
	ld e, b
	push de
	call SwapTurn
	bank1call CheckIfEnoughEnergiesForGivenAttack
	call SwapTurn
	pop de
	jr c, .done
	push de
	ld a, e
	call GetLoadedCard1AttackSlot
	ld bc, CARD_DATA_ATTACK1_EFFECT_COMMANDS - CARD_DATA_ATTACK1
	add hl, bc
	pop de
	ld a, [hli]
	cp LOW(DittoCopyEffectCommands)
	jr nz, .can_use
	ld a, [hl]
	cp HIGH(DittoCopyEffectCommands)
	scf
	jr z, .done
.can_use
	or a
.done
	pop bc
	ret

; load the Defending Pokemon's attack e (deck index d) into wLoadedAttack
Copy_LoadAttack:
	call SwapTurn
	call CopyAttackDataAndDamage_FromDeckIndex
	jp SwapTurn

; return carry if there's no attack that can be copied
Copy_Check:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld b, 0
.loop
	call Copy_CanUseSlot
	ret nc
	inc b
	ld a, b
	cp NUM_ATTACK_SLOTS
	jr c, .loop
	ldtx hl, CantCopyAttackText
	scf
	ret

Copy_PlayerSelection:
	ldtx hl, ChooseAttackToCopyText
	call DrawWideTextBox_WaitForInput
	farcall HandleDefendingPokemonAttackSelection
	ret c ; cancelled
	push de
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	pop de
	ld b, e
	call Copy_CanUseSlot
	ldtx hl, CantCopyAttackText
	jr c, .cant_use
	ld hl, wMetronomeSelectedAttack
	ld [hl], d
	inc hl
	ld [hl], e
	call Copy_LoadAttack
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_1
	call TryExecuteEffectCommandFunction
	jr c, .cant_use
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_2
	call TryExecuteEffectCommandFunction
	ret c

; the other Game Boy loads the same attack
	call SendAttackDataToLinkOpponent
	ld a, OPPACTION_USE_METRONOME_ATTACK
	call SetOppAction_SerialSendDuelData
	ld hl, wMetronomeSelectedAttack
	ld d, [hl]
	inc hl
	ld e, [hl]
	ld c, 0 ; the copied attack's own cost counts
	call SerialSend8Bytes
	ldh a, [hTempCardIndex_ff9f]
	ld [wPlayerAttackingCardIndex], a
	ld a, [wSelectedAttack]
	ld [wPlayerAttackingAttackIndex], a
	ld_var_var wPlayerAttackingCardID, wTempCardID_ccc2
	or a
	ret

.cant_use
	call DrawWideTextBox_WaitForInput
	scf
	ret

; [wMetronomeSelectedAttack] = the usable attack that does the most damage.
; carry if there's none, and then it's $ff. changes wLoadedAttack
Copy_FindBestAttack:
	ld a, $ff
	ld [wMetronomeSelectedAttack], a
	lb bc, 0, 0 ; c = most damage + 1
.loop
	call Copy_CanUseSlot
	jr c, .next
	push bc
	push de
	call Copy_LoadAttack
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_1
	call TryExecuteEffectCommandFunction
	jr c, .cant_use
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ld a, EFFECTCMDTYPE_AI
	call TryExecuteEffectCommandFunction
	or a
.cant_use
	pop de
	pop bc
	jr c, .next
	ld a, [wAIMaxDamage]
	inc a
	cp c
	jr c, .next
	jr z, .next
	ld c, a
	ld hl, wMetronomeSelectedAttack
	ld [hl], d
	inc hl
	ld [hl], e
.next
	inc b
	ld a, b
	cp NUM_ATTACK_SLOTS
	jr c, .loop
	ld a, c
	cp 1 ; carry if none
	ret

; load the attack that Copy_FindBestAttack found
Copy_LoadBestAttack:
	ld hl, wMetronomeSelectedAttack
	ld d, [hl]
	inc hl
	ld e, [hl]
	jp Copy_LoadAttack

; the computer's estimate is that of the copied attack
Copy_AIEffect:
	ldh a, [hTempCardIndex_ff9f]
	ld d, a
	ld a, [wSelectedAttack]
	ld e, a
	push de
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	call Copy_FindBestAttack
	jr c, .none
	call Copy_LoadBestAttack
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ld a, EFFECTCMDTYPE_AI
	call TryExecuteEffectCommandFunction
	pop de
	jr Copy_RestoreAttacker
.none
	pop de
	jp CopyAttackDataAndDamage_FromDeckIndex

Copy_RestoreAttacker:
	ld a, d
	ldh [hTempCardIndex_ff9f], a
	ld a, e
	ld [wSelectedAttack], a
	ret

; choose the attack, and what that attack asks for
Copy_AISelection:
	ldh a, [hTempCardIndex_ff9f]
	ld d, a
	ld a, [wSelectedAttack]
	ld e, a
	push de
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	call Copy_FindBestAttack
	jr c, .done
	call Copy_LoadBestAttack
	ld a, EFFECTCMDTYPE_AI_SELECTION
	call TryExecuteEffectCommandFunction
.done
	pop de
	jr Copy_RestoreAttacker

; if the computer is about to use Copy, load the attack that it chose instead
Copy_AILoadAttack::
	call GeneticMemory_AILoadAttack
	ld hl, wLoadedAttackEffectCommands
	ld a, [hli]
	cp LOW(DittoCopyEffectCommands)
	ret nz
	ld a, [hl]
	cp HIGH(DittoCopyEffectCommands)
	ret nz
	ld a, [wMetronomeSelectedAttack]
	cp $ff
	ret z
	ldh a, [hTempCardIndex_ff9f]
	ld d, a
	ld a, [wSelectedAttack]
	ld e, a
	push de
	call Copy_LoadBestAttack
	pop de
	jr Copy_RestoreAttacker

; ---- Double Rainbow Energy

; the damage done to the opponent's Pokemon (de) is 10 less for each Double Rainbow Energy
; attached to the turn holder's Pokemon at b (CARD_LOCATION_*). preserves bc
ApplyDoubleRainbowPenalty::
	push bc
	push hl
	push de
	ldh a, [hWhoseTurn]
	ld h, a
	ld de, DOUBLE_RAINBOW_ENERGY
	call CountCardIDInLocation
	pop de
	call ATimes10
	ld c, a
	ld a, e
	sub c
	ld e, a
	ld a, d
	sbc 0
	ld d, a
	bit 7, d
	jr z, .done
	ld de, 0
.done
	pop hl
	pop bc
	ret

; discard the turn holder's Double Rainbow Energy if it's on a Pokemon that it can't be attached to.
; preserves bc, de and hl
DiscardDoubleRainbowEnergy::
	push bc
	push de
	push hl
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	bit CARD_LOCATION_PLAY_AREA_F, [hl]
	jr z, .next
	ld a, l
	call GetCardIDFromDeckIndex
	cp16 DOUBLE_RAINBOW_ENERGY
	jr nz, .next
	ld a, [hl]
	and CARD_LOCATION_PLAY_AREA - 1
	ld b, a
	ld a, l
	push hl
	farcall CheckEnergyCantBeAttachedTo
	pop hl
	jr nc, .next
	ld a, l
	push hl
	call PutCardInDiscardPile
	pop hl
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	pop hl
	pop de
	pop bc
	ret

; ---- Island Cave: an Energy card was attached from the hand to the Pokemon at
; [hTempPlayAreaLocation_ff9d]. preserves af, the deck index of the Energy card
HandleIslandCave::
	push af
	ldh a, [hTempPlayAreaLocation_ff9d]
	or a ; cp PLAY_AREA_ARENA
	jr nz, .done ; no Special Conditions on the Bench
	bank1call GetStadiumCardID
	cp16 ISLAND_CAVE
	jr nz, .done
	xor a ; PLAY_AREA_ARENA
	call GetPlayAreaCardColor
	call TranslateColorToWR
	and WR_WATER | WR_FIGHTING | WR_METAL
	jr z, .done
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	or a
	jr z, .done
	ld [hl], NO_STATUS
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ldtx hl, IslandCaveText
	call DrawWideTextBox_WaitForInput
.done
	pop af
	ret

; ---- moved from effect_functions2.asm

; return carry if every Pokemon in the turn holder's play area has a Pokemon Tool
Tool_PlayAreaCheck:
	call SwapTurn
	farcall IsPrimalLockActive
	call SwapTurn
	ldtx hl, CantPlayToolsDueToPrimalLockText
	ret c
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_ARENA
.loop
	bank1call GetAttachedTool
	jr nc, .can_attach
	inc e
	dec d
	jr nz, .loop
	ldtx hl, AllPokemonHaveToolText
	scf
	ret
.can_attach
	or a
	ret

; flip 3 coins and choose that many basic Energy cards.
; output: hTempList = $ff-terminated list of cards
EnergyRestore_PlayerSelection:
	ldtx de, EnergyRestoreCoinText
	ld a, 3
	farcall Serial_TossCoinATimes
	ld de, hTempList
	or a
	jr z, .done ; all tails
	ld b, a ; how many can be chosen
	push de
	push bc
	farcall CreateEnergyCardListFromDiscardPile_OnlyBasic
	pop bc
	pop de
	; count them
	ld hl, wDuelTempList
	ld c, 0
.count
	ld a, [hli]
	inc c
	cp $ff
	jr nz, .count
	dec c
	ld a, b
	cp c
	jr nc, .take_all
.select_card
	push bc
	push de
	bank1call InitAndDrawCardListScreenLayout
	ldtx hl, ChooseABasicEnergyCardText
	ldtx de, PlayerDiscardPileText
	bank1call SetCardListHeaderText
.read_input
	bank1call DisplayCardList
	jr c, .read_input ; must choose
	ldh a, [hTempCardIndex_ff98]
	call RemoveCardFromDuelTempList
	pop de
	pop bc
	ldh a, [hTempCardIndex_ff98]
	ld [de], a
	inc de
	dec b
	jr nz, .select_card
	jr .done
.take_all
	ld hl, wDuelTempList
.take_next
	ld a, [hli]
	cp $ff
	jr z, .done
	ld [de], a
	inc de
	jr .take_next
.done
	ld a, $ff
	ld [de], a
	or a
	ret

EnergyRestore_AddToHandEffect:
	ld hl, hTempList
	ld de, wDuelTempList
.loop
	ld a, [hli]
	ld [de], a
	inc de
	cp $ff
	jr z, .done
	call MoveDiscardPileCardToHand
	call AddCardToHand
	jr .loop
.done
	ld a, [wDuelTempList]
	cp $ff
	ret z ; no cards
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	ret z
	bank1call DisplayCardListDetails
	ret

PokemonNurse_HealDiscardEnergyEffect:
	ldh a, [hTemp_ffa0]
	ldh [hTempPlayAreaLocation_ff9d], a
	ld e, a
	call GetCardDamageAndMaxHP
	ld e, a
	farcall HealPlayAreaCardHP
; discard all Energy cards attached to it
	ldh a, [hTemp_ffa0]
	or CARD_LOCATION_PLAY_AREA
	ld e, a
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp e
	jr nz, .next
	push de
	ld a, l
	call GetCardIDFromDeckIndex
	call GetCardType
	pop de
	bit TYPE_ENERGY_F, a
	jr z, .next
	ld a, l
	push de
	call PutCardInDiscardPile
	pop de
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	ret

UndergroundExpedition_AddToHandEffect:
	ld hl, hTempList
	ld c, 2
.loop
	ld a, [hli]
	cp $ff
	ret z
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	dec c
	jr nz, .loop
	ld a, [hl]
	cp $ff
	ret z
	; card a goes to the bottom, below the other one
	ld b, a
	ldh a, [hWhoseTurn]
	ld h, a
	ld l, DUELVARS_DECK_CARDS + DECK_SIZE - 2
	ld a, [hli]
	cp b
	ret nz ; it's already there
	ld a, [hl]
	ld [hl], b
	dec l
	ld [hl], a
	ret

Pokenav_ReorderDeckEffect:
	ldh a, [hTempList]
	ld [wDuelTempList + 0], a
	cp $fe
	jr z, .others
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ld a, $ff
	ld [wDuelTempList + 1], a
	farcall ShowCardsToPlayer
.others
	ld hl, hTempList + 1
;	fallthrough

; put the cards of the list at hl on top of the deck. the first one ends up at the top
PutCardsOnTopOfDeck:
	ld c, 0
.take
	ld a, [hli]
	cp $ff
	jr z, .taken
	call SearchCardInDeckAndAddToHand
	inc c
	jr .take
.taken
	dec hl
	ld a, c
	or a
	ret z
.put_back
	dec hl
	ld a, [hl]
	call ReturnCardToDeck
	dec c
	jr nz, .put_back
	ret

Oracle_ReorderDeckEffect:
	; shuffling before taking them out is the same as shuffling the rest
	farcall ShuffleDeckAfterSearch
	ld hl, hTempList
	jr PutCardsOnTopOfDeck

; output:
;	[hTemp_ffa0] = the turn holder's choice, or $ff if they have no Bench
;	[hTempPlayAreaLocation_ffa1] = the opponent's choice, or $ff
WarpPoint_PlayerSelection:
	call WarpPoint_OpponentSelection
	ld a, $ff
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp 2
	jr c, .done
	ldtx hl, SelectPkmnOnBenchToSwitchWithActiveText
	call DrawWideTextBox_WaitForInput
.select
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	jr c, .select ; must choose
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
.done
	or a
	ret

WarpPoint_OpponentSelection:
	ld a, $ff
	ldh [hTempPlayAreaLocation_ffa1], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c
	ldh a, [hTempCardIndex_ff9f]
	push af
	ld a, DUELVARS_DUELIST_TYPE
	call GetNonTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	jr z, .player_or_link
	cp DUELIST_TYPE_LINK_OPP
	jr z, .player_or_link
	call SwapTurn
	bank1call AIDoAction_ForcedSwitch
	call SwapTurn
	jr .done
.player_or_link
	farcall DuelistSelectForcedSwitch
.done
	pop af
	ldh [hTempCardIndex_ff9f], a
	; the computer's decision overwrote the effect commands of Warp Point
	call LoadNonPokemonCardEffectCommands
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTempPlayAreaLocation_ffa1], a
	ret

; return carry if there's a single Pokemon, or no basic Energy attached
EnergySwitch_Check:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ldtx hl, EffectNoPokemonOnTheBenchText
	cp 2
	ret c
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	bit CARD_LOCATION_PLAY_AREA_F, [hl]
	jr z, .next
	ld a, l
	push hl
	farcall BasicEnergyFilter
	pop hl
	ccf
	ret nc
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	ldtx hl, NoBasicEnergyAttachedText
	scf
	ret

; output:
;	[hTemp_ffa0] = where it comes from
;	[hTempPlayAreaLocation_ffa1] = deck index of the Energy card
;	[hPlayAreaEffectTarget] = where it goes
EnergySwitch_PlayerSelection:
	ldtx hl, ChooseEnergyToMoveText
	call DrawWideTextBox_WaitForInput
.choose_energy
	farcall HandlePokemonAndEnergySelectionScreen
	ret c
	ldh a, [hTempPlayAreaLocation_ffa1]
	farcall BasicEnergyFilter
	jr c, .choose_target
	ldtx hl, OnlyBasicEnergyText
	call DrawWideTextBox_WaitForInput
	jr .choose_energy
.choose_target
	call EmptyScreen
	ldtx hl, ChoosePokemonToMoveEnergyToText
	call DrawWideTextBox_WaitForInput
.read_input
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	ret c
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld b, a
	ldh a, [hTemp_ffa0]
	cp b
	jr z, .read_input ; it has to be another Pokemon
	ld a, b
	ldh [hPlayAreaEffectTarget], a
	or a
	ret

DEF MAX_RETREAT_COST EQU 5 ; room in hTempRetreatCostCards

; a = Retreat Cost of the turn holder's Pokemon at [hTempPlayAreaLocation_ff9d], with everything
; in play that changes it. Team Aqua Hideout: Pokemon without Team Aqua in their names pay 1 more
ApplyRetreatCostEffects::
	call HasBalloonBerry
	jr nc, .no_balloon_berry
	xor a
	ret
.no_balloon_berry
	call ApplyHighPressureSystem
	cp MAX_RETREAT_COST
	ret nc
	push de
	push bc
	ld c, a
	push bc
	bank1call GetStadiumCardID
	pop bc
	cp16 TEAM_AQUA_HIDEOUT
	jr nz, .done
	ldh a, [hTempPlayAreaLocation_ff9d]
	farcall IsTeamAquaPokemon
	jr c, .done
	inc c
.done
	ld a, c
	pop bc
	pop de
	ret

; High Pressure System: Fire and Water Pokemon pay 1 less to retreat.
; a = Retreat Cost of the turn holder's Pokemon at [hTempPlayAreaLocation_ff9d]
ApplyHighPressureSystem:
	or a
	ret z
	push hl
	push de
	push bc
	ld c, a
	push bc
	call .IsLevitating
	pop bc
	jr c, .free
	bank1call GetStadiumCardID
	cp16 HIGH_PRESSURE_SYSTEM
	jr nz, .done
	ldh a, [hTempPlayAreaLocation_ff9d]
	call GetPlayAreaCardColor
	call TranslateColorToWR
	and WR_FIRE | WR_WATER
	jr z, .done
	dec c
.done
	ld a, c
.got_cost
	pop bc
	pop de
	pop hl
	ret
.free
	xor a
	jr .got_cost

; Beldum's Levitate: carry if the Pokemon in wLoadedCard1 is that Beldum, with any Energy attached
.IsLevitating
	ld c, TYPE_ENERGY_FIRST_SPECIAL ; basic Energy
	cp16_var wLoadedCard1ID, TENTACOOL
	jr z, .freefloating
	cp16_var wLoadedCard1ID, TEAM_AQUAS_CARVANHA_LV19
	jr z, .dark_lift
	cp16_var wLoadedCard1ID, VIBRAVA_LV35
	jr z, .levitate
	ld c, TYPE_TRAINER ; any Energy
	cp16_var wLoadedCard1ID, BELDUM_LV14
	jr nz, .not_levitating
.levitate
	call .levitate_no_check
.check_gas
	ret nc
	call IsToxicGasActive
	ccf
	ret
.levitate_no_check
	ldh a, [hTempPlayAreaLocation_ff9d]
	or CARD_LOCATION_PLAY_AREA
	ld b, a
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop_cards
	ld a, [hl]
	cp b
	jr nz, .next_card
	ld a, l
	call GetCardIDFromDeckIndex
	call GetCardType
	cp c
	jr nc, .next_card
	cp TYPE_ENERGY
	ccf
	ret c
.next_card
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop_cards
.not_levitating
	or a
	ret

; Tentacool's Freefloating: the same with no Energy
.freefloating
	ld c, TYPE_TRAINER ; any Energy
	call .levitate_no_check
	ccf
	jr .check_gas

; Team Aqua's Carvanha's Dark Lift: the same with any Darkness Energy
.dark_lift
	call IsToxicGasActive
	ccf
	ret nc
	ldh a, [hTempPlayAreaLocation_ff9d]
	or CARD_LOCATION_PLAY_AREA
	ld c, a
	ld b, TYPE_ENERGY_DARKNESS
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop_darkness
	ld a, [hl]
	cp c
	jr nz, .next_darkness
	ld a, l
	bank1call IsCardEnergyOfType
	ret c
.next_darkness
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop_darkness
	or a
	ret

; Magnetic Storm: return carry if the attacker (the opponent of the turn holder) is
; Psychic or Fighting, so that the turn holder's Resistance doesn't matter
IsResistanceIgnored::
	; Vaporeon's Aqua Sonic
	ld a, [wLoadedAttackEffectCommands + 0]
	cp LOW(VaporeonAquaSonicEffectCommands)
	jr nz, .check_stadium
	ld a, [wLoadedAttackEffectCommands + 1]
	cp HIGH(VaporeonAquaSonicEffectCommands)
	scf
	ret z
.check_stadium
	push de
	bank1call GetStadiumCardID
	cp16 MAGNETIC_STORM
	pop de
	jr nz, .no
	call SwapTurn
	call GetArenaCardColor
	call SwapTurn
	call TranslateColorToWR
	and WR_PSYCHIC | WR_FIGHTING
	scf
	ret nz
.no
	or a
	ret

; return carry if the Energy card that the player chose, [hTempCardIndex_ff98], can't be
; attached to the Pokemon at [hTempPlayAreaLocation_ff9d], with the reason in hl
CheckCantAttachEnergy::
	ldh a, [hTempPlayAreaLocation_ff9d]
	or a ; cp PLAY_AREA_ARENA
	call z, IsFreezeLocked
	ret c
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld b, a
	ldh a, [hTempCardIndex_ff98]
;	fallthrough

; same, for the card with deck index a and the turn holder's Pokemon at b (PLAY_AREA_*).
; preserves bc
CheckEnergyCantBeAttachedTo::
	call GetCardIDFromDeckIndex
	cp16 MAGMA_ENERGY
	jr z, .magma_energy
	cp16 AQUA_ENERGY
	jr z, .aqua_energy
	cp16 DOUBLE_RAINBOW_ENERGY
	jr z, .double_rainbow
	cp16 BOOST_ENERGY
	jr nz, .can_attach
	ld a, b
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	or a ; cp BASIC
	jr nz, .can_attach
	ldtx hl, OnlyToEvolvedPokemonText
	scf
	ret
.double_rainbow
	ldtx hl, OnlyToEvolvedNotExText
	push hl
	ld a, b
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	or a ; cp BASIC
	scf
	jr z, .got_result
	ld a, b
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	push bc
	farcall CheckPokemonExCardID
	pop bc
.got_result
	pop hl
	ret
.magma_energy
	ld a, b
	farcall IsTeamMagmaPokemon
	ldtx hl, OnlyToTeamMagmaPokemonText
	ccf
	ret
.aqua_energy
	ld a, b
	farcall IsTeamAquaPokemon
	ldtx hl, OnlyToTeamAquaPokemonText
	ccf
	ret
.can_attach
	or a
	ret

; Warp Energy: when the player attaches it from the hand to the arena Pokemon, choose the
; Benched Pokemon that replaces it.
; input: [hTemp_ffa0] = the Energy card, [hTempPlayAreaLocation_ffa1] = where it was attached
; output: [hWarpEnergyTarget] = PLAY_AREA_*, or $ff if there's no switch
WarpEnergy_PlayerSelection::
	ld a, $ff
	ldh [hWarpEnergyTarget], a
	ldh a, [hTempPlayAreaLocation_ffa1]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	ldh a, [hTemp_ffa0]
	call GetCardIDFromDeckIndex
	cp16 WARP_ENERGY
	ret nz
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp 2
	ret c
	ldtx hl, SelectPkmnOnBenchToSwitchWithActiveText
	call DrawWideTextBox_WaitForInput
.select
	bank1call HasAlivePokemonInBench
	bank1call OpenPlayAreaScreenForSelection
	jr c, .select
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hWarpEnergyTarget], a
	ldh a, [hTempPlayAreaLocation_ffa1]
	ldh [hTempPlayAreaLocation_ff9d], a
	ldh a, [hTemp_ffa0]
	ldh [hTempCardIndex_ff98], a
	ret

; Fire Veil: if the Defending Pokemon has it and was just damaged by an attack,
; the Attacking Pokemon (the turn holder's) is now Burned
HandleFireVeil::
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	ret z
	ld hl, wDealtDamage
	ld a, [hli]
	or [hl]
	ret z
	ld_de_var wTempNonTurnDuelistCardID
	cp16 GROWLITHE
	jr z, .fire_veil
	cp16 ARCANINE_LV45
	ret nz
.fire_veil
	call IsToxicGasActive
	ret c
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	or a
	ret z ; Knocked Out
	ld l, DUELVARS_ARENA_CARD_STATUS
	bit BURNED_F, [hl]
	ret nz
	set BURNED_F, [hl]
	ld l, DUELVARS_ARENA_CARD
	ld a, [hl]
	call LoadCardDataToBuffer2_FromDeckIndex
	ld hl, wLoadedCard2Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2
	bank1call DrawDuelHUDs
	ldtx hl, IsNowBurnedByFireVeilText
	jp DrawWideTextBox_WaitForInput

; discard the Pokemon Tools attached to the Pokemon of the opponent of Aerodactyl ex
HandlePrimalLock:
	call .TurnHolder
	call SwapTurn
	call .TurnHolder
	jp SwapTurn

.TurnHolder
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	or a
	ret z ; no Pokemon yet, during the duel setup
	push af
	call SwapTurn
	farcall IsPrimalLockActive
	call SwapTurn
	pop de ; d = number of Pokemon in play. doesn't change carry
	ret nc
	ld e, PLAY_AREA_ARENA
.loop
	bank1call GetAttachedTool
	jr nc, .next
	push de
	call PutCardInDiscardPile
	pop de
.next
	inc e
	dec d
	jr nz, .loop
	ret

; put the Pokemon in hTempList from the deck onto the Bench, as Basic Pokemon even if
; they aren't, and shuffle the deck
PutChosenCardsOnBenchEffect:
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	push af
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	call PutHandPokemonCardInPlayArea
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	ld [hl], BASIC
	farcall IsPlayerTurn2
	jr c, .skip_show_card
	pop af
	push af
	ldtx hl, PlacedOnTheBenchText
	bank1call DisplayCardDetailScreen
.skip_show_card
	pop af
	pop hl
	jr .loop
.done
	farcall ShuffleDeckAfterSearch
	ret

; the computer looks for a card that evolves one of its Pokemon first
FastEvolution_AISelection:
	farcall FastEvolution_SetUp
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .any
	push hl
	push af
	call .EvolvesAnyPokemon
	pop bc
	pop hl
	jr nc, .loop
	ld a, b
	farcall AddChosenCard
	ret
.any
	ld c, 1
	farcall AIChooseCards
	ret

.EvolvesAnyPokemon
	push af
	farcall EvolutionCardFilter
	pop bc
	ret nc
	ld d, b
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld e, PLAY_AREA_ARENA
.loop_play_area
	push bc
	push de
	call CheckIfCanEvolveInto
	pop de
	pop bc
	ccf
	ret c
	inc e
	dec c
	jr nz, .loop_play_area
	ret ; nc

; remove the highest Stage card of the turn holder's Pokemon at PLAY_AREA_* a.
; output: e = deck index of that card, which still has to be put somewhere.
;         carry if the Pokemon isn't Evolved or can't be affected
DevolvePokemon:
	ldh [hTempPlayAreaLocation_ff9d], a
	or a ; cp PLAY_AREA_ARENA
	jr nz, .can_affect
	farcall HandleNoDamageOrEffect
	ret c
.can_affect
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	or a ; cp BASIC
	scf
	ret z
	bank1call GetCardOneStageBelow
	ld a, d
	cp $ff
	scf
	ret z
	farcall PrintDevolvedCardNameAndLevelText
	ld a, d
	farcall UpdateDevolvedCardHPAndStage
	farcall ResetDevolvedCardStatus
; a Pokemon put into play by Team Assembly or Influence is a Basic Pokemon again
	push de
	ld a, CARD_LOCATION_DISCARD_PILE
	call .MoveRemovedCard ; so that it isn't counted
	bank1call GetCardOneStageBelow
	jr c, .got_stage
	ld a, d
	cp $ff
	jr nz, .got_stage
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	ld [hl], BASIC
.got_stage
	pop de
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
	ret

.MoveRemovedCard
	ld b, a
	ld a, e
	call GetTurnDuelistVariable
	ld [hl], b
	ret

LurePoison_SwitchAndPoisonEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	jr z, .poison
	ld e, a
	push de
	farcall HandleNoDamageOrEffect
	pop de
	ret c
	call SwapTurn
	call SwapArenaWithBenchPokemon
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld_var_de wTempNonTurnDuelistCardID
	call SwapTurn
	xor a
	ld [wNoDamageOrEffect], a ; that was about the other Pokemon
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
.poison
	farcall PoisonEffect
	ret

; on heads, discard a card at random from the opponent's hand
DiscardRandomCardFromHandEffect:
	ldtx de, IfHeadsDiscardFromHandText
	ld a, 1
	farcall TossCoinATimes_BankB
	or a
	ret z ; tails
	call SwapTurn
	call DiscardRandomCardFromOwnHand
	jp SwapTurn

; the turn holder discards a card at random
DiscardRandomCardFromOwnHand:
	call CreateHandCardList
	ret c ; no cards in hand
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetTurnDuelistVariable
	call Random
	ld e, a
	ld d, 0
	ld hl, wDuelTempList
	add hl, de
	ld a, [hl]
	push af
	call RemoveCardFromHand
	call PutCardInDiscardPile
	pop af
	ldtx hl, WasDiscardedText
	bank1call DisplayCardDetailScreen
	ret

; 10 damage (30 for Kirlia) if the amounts of Energy of the two Active Pokemon are different
LinkBlast_DamageEffect:
	ld a, 10
	jr LinkBlast_Damage

LinkBlast30_DamageEffect:
	ld a, 30
;	fallthrough

LinkBlast_Damage:
	push af
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	push af
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	call SwapTurn
	pop af
	ld hl, wTotalAttachedEnergies
	cp [hl]
	jr z, .same_amount
	pop af
	farcall SetDefiniteDamage
	ret
.same_amount
	pop af
	ret

; a Pokemon got an Energy card from the hand: Natural Cure removes its Special Conditions,
; and Natural Remedy 1 damage counter
; input: a = deck index of the Energy, [hTempPlayAreaLocation_ff9d] = the Pokemon
HandleNaturalCureAndRemedy::
	farcall UpdateHPBonuses ; Kecleon's type may be different
	farcall HandleIslandCave
	call GetCardIDFromDeckIndex
	ld b, d
	ld c, e ; bc = ID of the Energy
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld hl, .Pokemon
.loop
	ld a, [hli]
	or [hl]
	ret z ; end of the list
	dec hl
	ld a, [hli]
	cp e
	ld a, [hli]
	jr nz, .next
	cp d
	jr nz, .next
	ld a, [hli]
	cp c
	ret nz ; another type of Energy
	ld a, [hl]
	cp b
	ret nz
	call IsToxicGasActive
	ret c
	cp16 SWAMPERT_LV46
	jr z, .natural_remedy
	ldh a, [hTempPlayAreaLocation_ff9d]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	or a
	ret z
	ld [hl], NO_STATUS
	ldtx hl, NaturalCureText
.print
	push hl
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	pop hl
	jp DrawWideTextBox_WaitForInput
.next
	inc hl
	inc hl
	jr .loop

.natural_remedy
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetCardDamageAndMaxHP
	or a
	ret z ; not damaged
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add 10
	ld [hl], a
	ldtx hl, NaturalRemedyText
	jr .print

.Pokemon ; and the type of Energy it needs
	dw COMBUSKEN_LV29, FIRE_ENERGY
	dw GROVYLE_LV27, GRASS_ENERGY
	dw MARSHTOMP_LV28, WATER_ENERGY
	dw SWAMPERT_LV46, WATER_ENERGY
	dw 0 ; end

; discard if there's Energy to spare, and the Defending Pokemon will still
; be there and isn't Burned yet
BurningClaw_AISelection:
	farcall BurningClaw_FindEnergy
	ret c
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and BURNED
	jr nz, .dont_discard
	ld l, DUELVARS_ARENA_CARD_HP
	ld a, [hl]
	cp 40 + 1
	jr c, .dont_discard
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	cp 3 + 1
	ret nc
.dont_discard
	ld a, $ff
	ldh [hTemp_ffa0], a
	ret

RapidSpin_AISelection:
	ld a, [wSelectedAttack]
	push af
	farcall AIDecideBenchPokemonToSwitchTo
	jr nc, .got_pokemon
	ld a, $ff ; no Bench
.got_pokemon
	ldh [hTemp_ffa0], a
	pop af
	ld [wSelectedAttack], a
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	ret

RapidSpin_SwitchEffect:
	; Strikes Back and similar Bodies hit Baltoy, not the Pokemon that replaces it
	; (bank1call because it calls a bank 1 function directly)
	bank1call HandleStrikesBack_AgainstResidualAttack
	xor a
	ld [wDealtDamage], a
	ldh a, [hTempPlayAreaLocation_ffa1]
	farcall HandleSwitchDefendingPokemonEffect
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	or a
	ret z ; Baltoy was Knocked Out
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	ld e, a
	call SwapArenaWithBenchPokemon
	xor a
	ld [wDuelDisplayedScreen], a
	ret

FanAway_ReturnEnergyEffect:
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	set USED_PKMN_POWER_THIS_TURN_F, [hl]
	ldtx de, IfHeadsReturnEnergyText
	call TossCoin
	ldh [hAIPkmnPowerEffectParam], a
	ret nc
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_LINK_OPP
	jr z, .link_opp
	and DUELIST_TYPE_AI_OPP
	jr nz, .got_energy
; player
	ldh a, [hTemp_ffa0]
	push af
	farcall GolduckHyperBeam_PlayerSelectEffect
	ldh a, [hTemp_ffa0]
	ldh [hPlayAreaEffectTarget], a
	ld b, a
	pop af
	ldh [hTemp_ffa0], a
	ld a, b
	call SerialSend8Bytes
	jr .got_energy
.link_opp
	call SerialRecv8Bytes
	ldh [hPlayAreaEffectTarget], a
.got_energy
	ldh a, [hPlayAreaEffectTarget]
	call SwapTurn
	call AddCardToHand
	call SwapTurn
	ldtx hl, WasReturnedToHandText
	bank1call DisplayCardDetailScreen
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	call ExchangeRNG
	ret

Psyimpact_DamageCountersEffect:
	ld c, FALSE
	jr PutDamageCounterOnOpponentsPokemon

PainAmplifier_DamageCountersEffect:
	ld c, TRUE
;	fallthrough

; 1 damage counter on each of the opponent's Pokemon, or if c = TRUE, only on those
; that already have some.
PutDamageCounterOnOpponentsPokemon:
	push bc
	farcall HandleNoDamageOrEffect
	pop bc
	ld e, PLAY_AREA_ARENA
	jr nc, .start
	inc e ; the Active Pokemon is protected
.start
	call SwapTurn
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
.loop
	ld a, e
	cp d
	jr nc, .done
	push de
	push bc
	ld a, c
	or a ; FALSE
	jr z, .put_counter
	push de
	call GetCardDamageAndMaxHP
	pop de
	or a
	jr z, .next
.put_counter
	farcall PutDamageCounterOnPokemon
.next
	pop bc
	pop de
	inc e
	jr .loop
.done
	jp SwapTurn

; the same for the Active Pokemon, after an attack. the turn holder is the attacker.
; this is also where Poison Payback happens
GetStrikeBackDamage::
	call HandlePoisonPayback
;	fallthrough

GetStrikeBackDamageAmount:
	push hl
	push de
	push bc
	ld_de_var wTempNonTurnDuelistCardID
	ld hl, .StrikeBackCards
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .got_damage
	call CompareDEtoBC
	ld a, [hli]
	jr nz, .loop
.got_damage
	ld [wStrikeBackDamage], a
	pop bc
	pop de
	pop hl
	ret

.StrikeBackCards
	dwb CLAW_FOSSIL, 10
	dwb CARVANHA, 10
	dwb MACHOKE, 10
	dwb SHARPEDO, 20
	dw 0 ; end

; Poison Payback (Cacnea and Cacturne): the Attacking Pokemon is now Poisoned.
; turn holder = attacker. preserves all registers except af
HandlePoisonPayback:
	push hl
	push de
	push bc
	call .Handle
	pop bc
	pop de
	pop hl
	ret

.Handle
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	ret z
	ld hl, wDealtDamage
	ld a, [hli]
	or [hl]
	ret z
	ld_de_var wTempNonTurnDuelistCardID
	cp16 CACNEA_LV12
	jr z, .has_body
	cp16 CACTURNE
	ret nz
.has_body
	call IsToxicGasActive
	ret c
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	or a
	ret z ; the attacker was Knocked Out
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 ZANGOOSE ; Poison Resistance
	ret z
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	bit POISONED_F, a
	ret nz
	and CNF_SLP_PRZ | BURNED
	or POISONED
	ld [hl], a
	ldtx hl, PoisonPaybackText
	jp DrawWideTextBox_WaitForInput

; +10 for each Energy attached to all of the opponent's Pokemon
EnergyCrush_DamageEffect:
	call SwapTurn
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	lb bc, 0, PLAY_AREA_ARENA ; b = total
.loop
	push bc
	push de
	ld e, c
	call GetPlayAreaCardAttachedEnergies
	pop de
	pop bc
	ld a, [wTotalAttachedEnergies]
	add b
	ld b, a
	inc c
	dec d
	jr nz, .loop
	call SwapTurn
	ld a, b
	cp 23
	jr c, .got_energy
	ld a, 23 ; the most that fits in a byte
.got_energy
	or a
	ret z
	call ATimes10
	jp AddToDamage

StrikeAndRunEffect:
	call PutChosenCardsOnBenchEffect
;	fallthrough

; choose whether to switch the Active Pokemon. [hTemp_ffa0] = the Benched Pokemon, or $ff
MaySwitchActiveEffect:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp 2
	ret c ; no Bench
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_LINK_OPP
	jr z, .link_opp
	and DUELIST_TYPE_AI_OPP
	jr nz, .ai
; player
	bank1call DrawDuelMainScene
	ldtx hl, SwitchDunsparceText
	call YesOrNoMenuWithText
	jr c, .send ; No
	farcall Teleport_PlayerSelectEffect
.send
	ldh a, [hTemp_ffa0]
	call SerialSend8Bytes
	jr .switch
.link_opp
	call SerialRecv8Bytes
	ldh [hTemp_ffa0], a
	jr .switch
.ai
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	farcall CheckIfDefendingPokemonCanKnockOut
	call c, RapidSpin_AISelection
.switch
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	farcall Teleport_SwitchEffect
	ret

; color of a Pokemon without a changed type.
; input: a = PLAY_AREA_*. preserves all registers except af
GetRegularCardColor::
	push hl
	push de
	push bc
	ld c, a
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 KECLEON
	jr z, .kecleon
.printed_type
	push de
	call GetSecondType
	pop de
	call GetCardType
	cp TYPE_TRAINER
	jr nz, .done
	ld a, COLORLESS
.done
	pop bc
	pop de
	pop hl
	ret

; Energy Variation: every type of basic Energy attached to it.
; output: a = the first of them, [wMultiTypeWR] = all of them
.kecleon
	call IsToxicGasActive
	jr c, .printed_type
	ld a, c
	or CARD_LOCATION_PLAY_AREA
	ld c, a
	lb de, COLORLESS, 0 ; first type, all types
	ldh a, [hWhoseTurn]
	ld h, a
	ld l, DUELVARS_CARD_LOCATIONS
.loop
	ld a, [hl]
	cp c
	jr nz, .next
	push de
	ld a, l
	call GetCardIDFromDeckIndex
	call GetCardType
	pop de
	cp TYPE_ENERGY
	jr c, .next
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr nc, .next
	sub TYPE_ENERGY
	cp d
	jr nc, .got_first
	ld d, a
.got_first
	push hl
	add LOW(InvertedPowersOf2)
	ld l, a
	ld a, HIGH(InvertedPowersOf2)
	adc 0
	ld h, a
	ld a, [hl]
	pop hl
	or e
	ld e, a
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	ld a, e
	ld [wMultiTypeWR], a
	ld a, d
	jr .done

LunarEclipse_Check:
	ld de, SOLROCK
	ldtx hl, SolrockNotInPlayText
	jr Eclipse_Check

SolarEclipse_Check:
	ld de, LUNATONE
	ldtx hl, LunatoneNotInPlayText
;	fallthrough

; return carry if the Power can't be used. de = the Pokemon that must be in play
Eclipse_Check:
	push hl
	push de
	farcall OncePerTurnPower_Check
	pop de
	jr c, .cant_use
	call CountPokemonWithIDInBothPlayAreas
	pop hl
	ccf
	ret
.cant_use
	pop de
	ret

LunarEclipse_ChangeTypeEffect:
	ld b, DARKNESS
	ldtx hl, LunarEclipseText
	jr Eclipse_ChangeTypeEffect

SolarEclipse_ChangeTypeEffect:
	ld b, FIRE
	ldtx hl, SolarEclipseText
;	fallthrough

; the type is back to normal at the end of the turn: see ClearEclipses
Eclipse_ChangeTypeEffect:
	push hl
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	set USED_PKMN_POWER_THIS_TURN_F, [hl]
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_CHANGED_TYPE
	ld l, a
	ld a, b
	or HAS_CHANGED_COLOR
	ld [hl], a
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	pop hl
	jp DrawWideTextBox_WaitForInput

; at the end of the turn
ClearEclipses::
; Addictive Pollen ends with the turn too
	ldh a, [hWhoseTurn]
	ld hl, wAddictivePollen
	cp [hl]
	jr nz, .not_pollen
	ld [hl], 0
.not_pollen
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	or a
	ret z
	ld c, a
	ld b, PLAY_AREA_ARENA
.loop
	ld a, b
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 LUNATONE
	jr z, .clear
	cp16 SOLROCK
	jr nz, .next
.clear
	ld a, b
	add DUELVARS_ARENA_CARD_CHANGED_TYPE
	call GetTurnDuelistVariable
	ld [hl], 0
.next
	inc b
	dec c
	jr nz, .loop
	ret

HandleNoDamageOrEffectSubstatus_::
	xor a
	ld [wNoDamageOrEffect], a
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	ret z
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS1
	call GetTurnDuelistVariable
	ld e, NO_DAMAGE_OR_EFFECT_FLY
	ldtx hl, NoDamageOrEffectDueToFlyText
	cp SUBSTATUS1_FLY
	jr z, .no_damage_or_effect
	ld e, NO_DAMAGE_OR_EFFECT_BARRIER
	ldtx hl, NoDamageOrEffectDueToBarrierText
	cp SUBSTATUS1_BARRIER
	jr z, .no_damage_or_effect
	ld e, NO_DAMAGE_OR_EFFECT_AGILITY
	ldtx hl, NoDamageOrEffectDueToAgilityText
	cp SUBSTATUS1_AGILITY
	jr z, .no_damage_or_effect
	call IsToxicGasActive
	ccf
	ret nc
	cp16_var wTempNonTurnDuelistCardID, REGICE_EX
	ld a, NO_EFFECT_CRYSTAL_BODY
	jr z, .only_effects
	; Dustox's Protective Dust only prevents effects
	cp16_var wTempNonTurnDuelistCardID, DUSTOX
	jr nz, .pkmn_power
	ld a, NO_EFFECT_PROTECTIVE_DUST
.only_effects
	ld [wNoDamageOrEffect], a
	or a
	ret
.pkmn_power
	ld_de_var wTempNonTurnDuelistCardID
	cp16 WOBBUFFET
	jr z, .safeguard
	cp16 NINETALES
	jr z, .safeguard
	cp16 SHEDINJA
	jr z, .wonder_guard
	or a
	ret
.wonder_guard
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	call IsAttackerEvolvedOrEx
	ret nc
	ld e, NO_DAMAGE_OR_EFFECT_WONDER_GUARD
	ldtx hl, NoDamageOrEffectDueToWonderGuardText
	jr .no_damage_or_effect
.no_damage_or_effect
	ld a, e
	ld [wNoDamageOrEffect], a
	scf
	ret
.safeguard
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	; prevent everything from the attacks of Pokemon-ex
	ld_de_var wTempTurnDuelistCardID
	farcall CheckPokemonExCardID
	ret nc
	ld e, NO_DAMAGE_OR_EFFECT_SAFEGUARD
	ldtx hl, NoDamageOrEffectDueToSafeguardText
	jr .no_damage_or_effect

; the Safeguard and Neutralizing Shield part, for a Pokemon in the play area
; that's being damaged. return carry if that's prevented
HandlePlayAreaNoDamage::
	ld a, [wNoDamageOrEffect]
	push af
	call HandleNoDamageOrEffectSubstatus_.pkmn_power
	jr c, .prevented
	call IsBenchDamagePrevented
	jr c, .prevented
	pop af
	or a
	ret
.prevented
	ld a, [wTempPlayAreaLocation_cceb]
	or a ; cp PLAY_AREA_ARENA
	jr z, .arena
	pop af
	ld [wNoDamageOrEffect], a ; the Active Pokemon isn't protected
	scf
	ret
.arena
	pop af
	scf
	ret

MetalHook_SwitchEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	ld e, a
	push de
	farcall HandleNoDamageOrEffect
	pop de
	ret c
	call SwapTurn
	call SwapArenaWithBenchPokemon
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld_var_de wTempNonTurnDuelistCardID
	call HandleNoDamageOrEffectSubstatus_ ; for the new Pokemon
	call SwapTurn
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ret

; use the effect of a Supporter in the opponent's hand.
; both the choice of the card and its own choices are sent in link duels
SupernaturalEffect:
	ld hl, wLoadedAttackEffectCommands
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	ld a, TRUE
	ld [wUsingSupernatural], a
	call .UseSupporter
	xor a
	ld [wUsingSupernatural], a
	pop hl
	ld a, l
	ld [wLoadedAttackEffectCommands + 0], a
	ld a, h
	ld [wLoadedAttackEffectCommands + 1], a
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
	ret

.UseSupporter
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_LINK_OPP
	jr z, .link_opp
	and DUELIST_TYPE_AI_OPP
	jr nz, .ai

.player
	call SwapTurn
	farcall OpponentsSupporter_SetUp
	farcall ChooseCards
	call SwapTurn
	ldh a, [hTempList]
	ld [wSupernaturalCard], a
	cp $ff
	jr z, .player_chose
	call .LoadEffect
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_1
	call TryExecuteEffectCommandFunction
	jr nc, .can_use
	call DrawWideTextBox_WaitForInput
	jr .player
.can_use
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_2
	call TryExecuteEffectCommandFunction
	jr c, .player
.player_chose
	ld a, [wSupernaturalCard]
	call SerialSend8Bytes
	cp $ff
	ret z
	ld a, EFFECTCMDTYPE_REQUIRE_SELECTION
	call TryExecuteEffectCommandFunction
	farcall SendTempList
	jr .execute

.link_opp
	call SerialRecv8Bytes
	ld [wSupernaturalCard], a
	cp $ff
	ret z
	call .LoadEffect
	farcall RecvTempList
	jr .show_card

.ai
	call Supernatural_AIChooseCard
	ld [wSupernaturalCard], a
	cp $ff
	ret z
	ld a, EFFECTCMDTYPE_AI_SELECTION
	call TryExecuteEffectCommandFunction
.show_card
	ld a, [wSupernaturalCard]
	call SwapTurn
	ldtx hl, UsedTheEffectOfText
	bank1call DisplayCardDetailScreen
	call SwapTurn
.execute
	ld a, EFFECTCMDTYPE_BEFORE_DAMAGE
	jp TryExecuteEffectCommandFunction

; load the effect commands of the opponent's card with deck index a
.LoadEffect
	call SwapTurn
	call LoadCardDataToBuffer1_FromDeckIndex
	call SwapTurn
	ld a, [wLoadedCard1EffectCommands + 0]
	ld [wLoadedAttackEffectCommands + 0], a
	ld a, [wLoadedCard1EffectCommands + 1]
	ld [wLoadedAttackEffectCommands + 1], a
	ret

; output: a = the best Supporter that the computer can use now, or $ff.
;         its effect commands are loaded
Supernatural_AIChooseCard:
	ld hl, .Supporters
.loop
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	or e
	jr z, .none
	push hl
	call SwapTurn
	call .FindInHand
	call SwapTurn
	jr nc, .next
	push af
	call SupernaturalEffect.LoadEffect
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_1
	call TryExecuteEffectCommandFunction
	jr c, .cant_use
	pop af
	pop hl
	ret
.cant_use
	pop af
.next
	pop hl
	jr .loop
.none
	ld a, $ff
	ret

; carry and a = deck index if card ID de is in the turn holder's hand
.FindInHand
	push de
	ld a, [wSupporterFromDiscardPile]
	or a
	jr z, .hand
	call CreateDiscardPileCardList
	jr .got_list
.hand
	call CreateHandCardList
.got_list
	pop bc
	ld hl, wDuelTempList
.find_loop
	ld a, [hli]
	cp $ff
	ret z ; nc
	push af
	call GetCardIDFromDeckIndex
	call CompareDEtoBC
	jr z, .found
	pop af
	jr .find_loop
.found
	pop af
	scf
	ret

.Supporters
	dw STEVENS_ADVICE
	dw PROFESSOR_BIRCH
	dw TV_REPORTER
	dw LANETTES_NET_SEARCH
	dw UNDERGROUND_EXPEDITION
	dw LADY_OUTING
	dw 0 ; end

; output: carry if the card in buffer 2 is a Baby Pokemon,
;         and hl = name of the Pokemon it evolves into
GetBabyEvolutionName:
	push de
	push bc
	ld a, [wLoadedCard2ID + 0]
	ld e, a
	ld a, [wLoadedCard2ID + 1]
	ld d, a
	ld hl, .Babies
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .done ; nc
	call CompareDEtoBC
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	jr nz, .loop
	ld l, c
	ld h, b
	scf
.done
	pop bc
	pop de
	ret

.Babies
	dw PICHU
	tx PikachuName
	dw AZURILL
	tx MarillName
	dw ELEKID
	tx ElectabuzzName
	dw WYNAUT
	tx WobbuffetName
	dw IGGLYBUFF
	tx JigglypuffName
	dw 0 ; end

BabyEvolution_EvolveEffect:
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_LINK_OPP
	jr z, .link_opp
	and DUELIST_TYPE_AI_OPP
	jr nz, .ai
; player
	ldh a, [hTemp_ffa0]
	push af
	farcall BabyEvolution_SetUp
	farcall ChooseCards
	pop af
	ld b, a
	ldh a, [hTempList]
	call SerialSend8Bytes
	jr .got_card
.link_opp
	call SerialRecv8Bytes
	push af
	ldh a, [hTemp_ffa0]
	ld b, a
	pop af
	jr .got_card
.ai
	ldh a, [hTemp_ffa0]
	ld b, a
	ldh a, [hPlayAreaEffectTarget]
.got_card
	; a = card, b = play area location
	ldh [hTemp_ffa0], a
	ld a, b
	ldh [hTempPlayAreaLocation_ffa1], a
	push bc
	farcall RareCandy_EvolveEffect
	pop bc
; remove all damage counters
	ld e, b
	push bc
	call GetCardDamageAndMaxHP
	pop bc
	ld c, a
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add c
	ld [hl], a
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	call ExchangeRNG
	ret

; the computer doesn't Knock Out its own Pokemon with this
EnergyRetrieval_AISelection:
	farcall AIChoosePokemonForEnergy
	push bc
	farcall EnergyRetrieval_SetUp
	pop bc
	push bc
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	ld c, 2
	cp 20 + 1
	jr nc, .choose
	dec c
	cp 10 + 1
	jr c, .done
.choose
	farcall AIChooseCards
.done
	pop bc
	ld a, b
	ldh [hTempList + 3], a
	ret

EnergyRetrieval_AttachEffect:
	ld c, 0
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .attached
	push hl
	push bc
	push af
	call MoveDiscardPileCardToHand
	call AddCardToHand
	ldh a, [hTempList + 3]
	ld e, a
	pop af
	push af
	call PutHandCardInPlayArea
	pop af
	ldtx hl, WasAttachedText
	bank1call DisplayCardDetailScreen
	pop bc
	pop hl
	inc c
	jr .loop
.attached
	ld a, c
	or a
	ret z
	call ATimes10
	push af
	farcall UpdateHPBonuses
	ld a, ATK_ANIM_BENCH_HIT
	ld [wLoadedAttackAnimation], a
	ldh a, [hTempList + 3]
	ld b, a
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld_var_de wTempNonTurnDuelistCardID
	pop af
	ld e, a
	ld d, 0
	ld c, 0
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	push hl
	bank1call PlayAttackAnimation_DealAttackDamageSimple
	pop hl
	jp PrintKnockedOutIfHLZero

; Pokemon with two types: [wMultiTypeWR] = both. input: de = card ID
GetSecondType:
	ld hl, .DualTypes
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	ret z
	call CompareDEtoBC
	ld a, [hli]
	jr nz, .loop
	ld [wMultiTypeWR], a
	ret

.DualTypes
	dwb TEAM_AQUAS_MANECTRIC, WR_LIGHTNING | WR_DARKNESS
	dwb TEAM_AQUAS_KYOGRE, WR_WATER | WR_DARKNESS
	dwb METAGROSS, WR_PSYCHIC | WR_METAL
	dwb TEAM_MAGMAS_GROUDON,  WR_FIGHTING | WR_DARKNESS
	dwb TEAM_MAGMAS_CLAYDOL,  WR_PSYCHIC | WR_DARKNESS
	dwb TEAM_AQUAS_CACTURNE, WR_GRASS | WR_DARKNESS
	dwb TEAM_AQUAS_CACNEA, WR_GRASS | WR_DARKNESS
	dwb TEAM_AQUAS_CRAWDAUNT_LV40, WR_WATER | WR_DARKNESS
	dwb TEAM_AQUAS_SHARPEDO_LV42, WR_WATER | WR_DARKNESS
	dwb TEAM_AQUAS_WALREIN, WR_WATER | WR_DARKNESS
	dwb TEAM_MAGMAS_AGGRON, WR_FIGHTING | WR_DARKNESS
	dwb TEAM_MAGMAS_RHYDON_LV44, WR_FIGHTING | WR_DARKNESS
	dwb TEAM_MAGMAS_HOUNDOOM_LV40, WR_FIRE | WR_DARKNESS
	dwb TEAM_MAGMAS_TORKOAL, WR_FIRE | WR_DARKNESS
	dwb DARK_CELEBI, WR_GRASS | WR_DARKNESS
	dwb JIRACHI_LV28, WR_PSYCHIC | WR_METAL
	dw 0 ; end

; +20 for each basic Energy that isn't needed to pay the cost (1 Colorless), up to 4
HyperPump_DamageBoostEffect:
	farcall CountBasicEnergyOnArenaCard
	ld e, PLAY_AREA_ARENA
	push bc
	call GetPlayAreaCardAttachedEnergies
	pop bc
	ld a, [wTotalAttachedEnergies]
	or a
	ret z
	dec a
	cp c
	jr nc, .got_number
	ld c, a ; one of the basic Energy cards pays the cost
.got_number
	ld a, c
	cp 4
	jr c, .got_boost
	ld a, 4
.got_boost
	or a
	ret z
	add a
	call ATimes10
	jp AddToDamage

; damage to a Benched Pokemon, then on heads the opponent discards an Energy from the target
CrushingWave_AfterDamageEffect:
	farcall ThunderSpear_BenchDamageEffect
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	jr nz, .can_affect
	farcall HandleNoDamageOrEffect
	ret c
.can_affect
	ldtx de, CrushingWaveCoinText
	call TossCoin
	ret nc
;	fallthrough

; the opponent of the turn holder discards an Energy card from their Pokemon at [hTemp_ffa0]
OpponentDiscardsEnergy:
	call SwapTurn
	ldh a, [hTemp_ffa0]
	call CreateArenaOrBenchEnergyCardList
	jr c, .done ; no Energy
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	jr nz, .first_card
	ld a, [wDuelType]
	cp DUELTYPE_LINK
	jr z, .first_card
; the player chooses
	ldtx hl, ChooseEnergyToDiscardText
	call DrawWideTextBox_WaitForInput
	ldh a, [hTemp_ffa0]
	bank1call DisplayEnergyDiscardScreen
.loop_input
	bank1call HandleEnergyDiscardMenuInput
	jr c, .loop_input
	ldh a, [hTempCardIndex_ff98]
	jr .discard
; so that nothing has to be sent in link duels
.first_card
	ld a, [wDuelTempList]
.discard
	push af
	call PutCardInDiscardPile
	pop af
	ldtx hl, WasDiscardedText
	bank1call DisplayCardDetailScreen
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
.done
	jp SwapTurn

GreenHeal_HealEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld b, PLAY_AREA_ARENA
.loop
	push bc
	farcall GreenHeal_GetAmount
	pop bc
	or a
	jr z, .next
	ld e, a
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add e
	ld [hl], a
.next
	inc b
	dec c
	jr nz, .loop
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ldtx hl, GreenHealText
	jp DrawWideTextBox_WaitForInput

; 10 times the Energy attached to all of the turn holder's Pokemon
MagneticForce_DamageEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	lb bc, 0, PLAY_AREA_ARENA ; b = total
.loop
	push bc
	push de
	ld e, c
	call GetPlayAreaCardAttachedEnergies
	pop de
	pop bc
	ld a, [wTotalAttachedEnergies]
	add b
	ld b, a
	inc c
	dec d
	jr nz, .loop
	ld a, b
	farcall SetDamageToTensOfA
	ret

HealDance_Check:
	farcall OncePerTurnPower_Check
	ret c
	; only one Heal Dance each turn
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld b, PLAY_AREA_ARENA
.loop
	ld a, b
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 BELLOSSOM
	jr nz, .next
	ld a, b
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	bit USED_PKMN_POWER_THIS_TURN_F, a
	jr nz, .already_used
.next
	inc b
	dec c
	jr nz, .loop
	farcall CheckIfPlayAreaHasAnyDamage
	ldtx hl, NoPokemonWithDamageCountersText
	ret
.already_used
	ldtx hl, OnlyOncePerTurnText
	scf
	ret

HealDance_HealEffect:
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	set USED_PKMN_POWER_THIS_TURN_F, [hl]
	farcall CheckWhoChooses
	jr z, .link_opp
	jr c, .got_target
	ldtx hl, ChoosePokemonToHealText
	call DrawWideTextBox_WaitForInput
	bank1call HasAlivePokemonInPlayArea
.select
	bank1call OpenPlayAreaScreenForSelection
	jr c, .select
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hPlayAreaEffectTarget], a
	ld e, a
	call GetCardDamageAndMaxHP
	or a
	jr z, .select ; not damaged
	ldh a, [hPlayAreaEffectTarget]
	call SerialSend8Bytes
	jr .got_target
.link_opp
	call SerialRecv8Bytes
	ldh [hPlayAreaEffectTarget], a
.got_target
	ldh a, [hPlayAreaEffectTarget]
	ld e, a
	call GetCardDamageAndMaxHP
	cp 20
	jr c, .got_amount
	ld a, 20
.got_amount
	ld c, a
	ldh a, [hPlayAreaEffectTarget]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add c
	ld [hl], a
	ldh a, [hPlayAreaEffectTarget]
	farcall DrawPlayAreaScreenToShowChanges
	call ExchangeRNG
	ret

; [hTemp_ffa0] = number in the list of Special Conditions, or $ff
MiraclePowder_PlayerSelection:
	farcall MiraclePowder_TossCoin
	ret nc
;	fallthrough

; choose a Special Condition. output: [hTemp_ffa0] = its number in the list
SpecialConditionMenu:
	call EmptyScreen
	lb de, 0, 0
	lb bc, 20, 12
	call DrawRegularTextBox
	lb de, 3, 1
	ldtx hl, SpecialConditionListText
	call InitTextPrinting_ProcessTextFromID
	ldtx hl, ChooseSpecialConditionText
	call DrawWideTextBox_PrintText
	ld hl, .menu_params
	xor a
	call InitializeMenuParameters
	call EnableLCD
.loop_input
	call DoFrame
	call HandleMenuInput
	jr nc, .loop_input
	cp MENU_CANCEL
	jr z, .loop_input ; must choose
	ldh [hTemp_ffa0], a
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	or a
	ret

.menu_params
	db 1, 1 ; cursor x, cursor y
	db 2 ; y displacement between items
	db 5 ; number of items
	db SYM_CURSOR_R ; cursor tile number
	db SYM_SPACE ; tile behind cursor
	dw NULL ; function pointer if non-0

MiraclePowder_StatusEffect:
	ldh a, [hTemp_ffa0]
	or a
	jr z, .asleep
	dec a
	jr z, .burned
	dec a
	jr z, .confused
	dec a
	jr z, .paralyzed
	dec a
	ret nz ; tails
	farcall PoisonEffect
	ret
.asleep
	farcall SleepEffect
	ret
.burned
	farcall BurnEffect
	ret
.confused
	farcall ConfusionEffect
	ret
.paralyzed
	farcall ParalysisEffect
	ret

PowerShift_Check:
	farcall OncePerTurnPower_Check
	ret c
	ldh a, [hTemp_ffa0]
	push af
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	cp 2
	jr c, .cant_use
	ld b, PLAY_AREA_ARENA
.loop
	farcall PowerShift_CanMoveFrom
	jr c, .can_use
	inc b
	dec c
	jr nz, .loop
.cant_use
	pop af
	ldtx hl, NoTeamAquaEnergyText
	scf
	ret
.can_use
	pop af
	ldh [hTemp_ffa0], a
	or a
	ret

; hTempList = up to 6 Energy cards and $ff, [hTempList + 7] = the Pokemon that gets them
PowerShift_MoveEffect:
	ldh a, [hTemp_ffa0]
	add DUELVARS_ARENA_CARD_FLAGS
	call GetTurnDuelistVariable
	push hl
	farcall CheckWhoChooses
	jr z, .link_opp
	ld a, $ff
	ldh [hTempList], a
	call nc, .Choose ; the computer doesn't use this Power
	farcall SendTempList
	jr .move
.link_opp
	farcall RecvTempList
.move
	pop hl
	ldh a, [hTempList]
	cp $ff
	jr z, .done ; cancelled
	set USED_PKMN_POWER_THIS_TURN_F, [hl]
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	ld b, a
	ldh a, [hTempList + 7]
	ld e, a
	ld a, b
	push hl
	call AddCardToHand
	call PutHandCardInPlayArea
	pop hl
	jr .loop
.done
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	call ExchangeRNG
	ret

.Choose
	ldtx hl, ChooseTeamAquaPokemonText
	call DrawWideTextBox_WaitForInput
.select
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	jr c, .cancel
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld b, a
	farcall PowerShift_CanMoveFrom
	jr nc, .select
	push bc
	farcall PowerShift_SetUp
	farcall ChooseCards
	pop bc
	ldh a, [hTempList]
	cp $ff
	ret z
	farcall ChooseAnotherPokemonForEnergy
	ld a, b
	ldh [hTempList + 7], a
	ret
.cancel
	ld a, $ff
	ldh [hTempList], a
	ret

Thunderspark_BenchDamageEffect:
	ld a, TRUE
	ld [wIsDamageToSelf], a
	call .DamageBench
	xor a ; FALSE
	ld [wIsDamageToSelf], a
	call SwapTurn
	call .DamageBench
	jp SwapTurn

; 10 damage to each of the turn holder's Benched Pokemon with Energy
.DamageBench
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld b, PLAY_AREA_ARENA
	jr .next
.loop
	push bc
	ld a, b
	call CreateArenaOrBenchEnergyCardList
	pop bc
	jr c, .next ; no Energy
	push bc
	ld de, 10
	call DealDamageToPlayAreaPokemon_RegularAnim
	pop bc
.next
	inc b
	dec c
	jr nz, .loop
	ret

; Team Magma's Groudon: return carry if the turn holder's Active Pokemon can't attack
; because there are at most 3 Team Magma Pokemon in play, with the reason in hl
HandlePowerSaver::
	call HandleMarkOfAntiquity
	ret c
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 TEAM_AQUAS_KYOGRE
	jr z, .kyogre
	cp16 TEAM_MAGMAS_GROUDON
	jr nz, .can_attack
	call IsToxicGasActive
	ccf
	ret nc
	farcall CountTeamMagmaPokemon
	cp 3 + 1
	ldtx hl, UnableToAttackDueToPowerSaverText
	ret
.kyogre
	call IsToxicGasActive
	ccf
	ret nc
	ld d, TRUE
	farcall CountTeamPokemon
	cp 3 + 1
	ldtx hl, AquaPowerSaverText
	ret
.can_attack
	or a
	ret

; for each heads, choose where the damage counter goes
Psymist_DamageCountersEffect:
	ldtx de, PsymistCoinText
	ld a, 2
	call TossCoinATimes
	or a
	ret z
	ld c, a
.loop
	call .IsAnyPokemonLeft
	ret z ; the first damage counter Knocked Out the last one
	push bc
	call .ChooseTarget ; e = PLAY_AREA_*
	ld a, e
	or a ; cp PLAY_AREA_ARENA
	jr nz, .put_counter
	push de
	farcall HandleNoDamageOrEffect
	pop de
	jr c, .next
.put_counter
	call SwapTurn
	farcall PutDamageCounterOnPokemon
	call SwapTurn
.next
	pop bc
	dec c
	jr nz, .loop
	ret

; output: nz if at least 1 of the opponent's Pokemon isn't Knocked Out. preserves bc
.IsAnyPokemonLeft
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ld d, a
	ld l, DUELVARS_ARENA_CARD_HP
.loop_hp
	ld a, [hli]
	or a
	ret nz
	dec d
	jr nz, .loop_hp
	ret

.ChooseTarget
	farcall CheckWhoChooses
	jr z, .link_opp
	jr c, .computer
	ldtx hl, ChoosePokemonForDamageCounterText
	call DrawWideTextBox_WaitForInput
	call SwapTurn
.select
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	jr c, .select
	call SwapTurn
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTempList], a
	farcall SendTempList
	jr .got_target
.link_opp
	farcall RecvTempList
.got_target
	ldh a, [hTempList]
	ld e, a
	ret

; the Pokemon with the least HP left that isn't Knocked Out yet
.computer
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ld b, a
	ld c, 255
	ld e, PLAY_AREA_ARENA
.loop_ai
	ld a, b
	add DUELVARS_ARENA_CARD_HP - 1
	call GetNonTurnDuelistVariable
	or a
	jr z, .next_ai
	cp c
	jr z, .found
	jr nc, .next_ai
.found
	ld c, a
	ld e, b
	dec e
.next_ai
	dec b
	jr nz, .loop_ai
	ret

; the same choice as Energy Switch, from a Team Magma Pokemon.
; output: a = card, and carry
MagmaSwitch_AIChooseCard::
	ld a, [wSelectedAttack]
	push af
	farcall AIDecide_EnergySwitch
	ld c, a
	jr nc, .no
	call GetTurnDuelistVariable ; its location
	and CARD_LOCATION_PLAY_AREA ^ %11111
	farcall IsTeamMagmaPokemon
	jr nc, .no
	pop af
	ld [wSelectedAttack], a
	ld a, c
	scf
	ret
.no
	pop af
	ld [wSelectedAttack], a
	or a
	ret

Maxie_PutOnBenchEffect:
	ldh a, [hTempList]
	cp $ff
	ret z
	call GetTurnDuelistVariable
	cp CARD_LOCATION_DISCARD_PILE
	ldh a, [hTempList]
	jr nz, .in_hand
	call MoveDiscardPileCardToHand
	call AddCardToHand
.in_hand
	call PutHandPokemonCardInPlayArea
	ld e, a
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	ld b, [hl]
	ld [hl], BASIC
	ld a, b
	cp STAGE2
	jr nz, .show
	ld a, e
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	sub 20
	ld [hl], a
.show
	ldh a, [hTempList]
	ldtx hl, PlacedOnTheBenchText
	bank1call DisplayCardDetailScreen
	ret

; discard if there's Energy to spare, and the Defending Pokemon has some and will still be there
ShadowCrush_AISelection:
	farcall ShadowCrush_FindEnergy
	ret c
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 10 + 1
	jr c, .dont_discard
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	call SwapTurn
	ld a, [wTotalAttachedEnergies]
	or a
	jr z, .dont_discard
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	cp 2
	ret nc
.dont_discard
	ld a, $ff
	ldh [hTemp_ffa0], a
	ret

; input: b = first type, c = last type + 1
; output: a = how many cards in the turn holder's discard pile have a type in that range
CountCardsInDiscardPile:
	push bc
	call CreateDiscardPileCardList
	pop bc
	ld hl, wDuelTempList
	ld d, 0
.loop
	ld a, [hli]
	cp $ff
	ld a, d
	ret z
	dec hl
	ld a, [hli]
	push de
	call GetCardIDFromDeckIndex
	call GetCardType
	pop de
	cp b
	jr c, .loop
	cp c
	jr nc, .loop
	inc d
	jr .loop

MetalJuncture_Check:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	call CheckIsIncapableOfUsingPkmnPower
	ret c
; output: a = the first Metal Energy on the Bench. carry if there's none
.FindOnBench
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
.loop
	dec b
	jr z, .none
	call .FindMetalEnergy
	jr nc, .loop
	or a
	ret
.none
	ldtx hl, NoMetalOnBenchText
	scf
	ret

; output: a = Metal Energy attached to the Pokemon at b, and carry. preserves bc
.FindMetalEnergy
	push bc
	ld a, b
	or CARD_LOCATION_PLAY_AREA
	ld b, a
	ld de, METAL_ENERGY
	farcall FindCardInLocation
	pop bc
	ccf
	ret

; if the Active Pokemon is Metagross or a Metal Pokemon with less than 4 Energy.
; output: a = Metal Energy on the Bench, and carry
MetalJuncture_AIChooseCard::
	xor a ; PLAY_AREA_ARENA
	call GetPlayAreaCardColor
	cp METAL
	jr z, .can_use_metal
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 METAGROSS
	jr nz, .no
.can_use_metal
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	cp 4
	jr nc, .no
	call MetalJuncture_Check.FindOnBench
	ccf
	ret
.no
	or a
	ret

MysticWater_DamageEffect:
	ld c, 0
	call .Count
	call SwapTurn
	call .Count
	call SwapTurn
	ld a, c
	cp 20
	jr c, .got_count
	ld a, 20
.got_count
	call ATimes10
	jp AddToDamage

; add the Psychic Energy attached to the turn holder's Pokemon to c
.Count
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
.loop
	dec b
	ld e, b
	push bc
	call GetPlayAreaCardAttachedEnergies
	pop bc
	ld a, [wAttachedEnergies + PSYCHIC]
	add c
	ld c, a
	ld a, b
	or a
	jr nz, .loop
	ret

FreezingBreathEffect:
	ldtx de, FreezingBreathCoinText
	call TossCoin
	jr nc, InflictSleep
	farcall ParalysisEffect
	ret

InflictSleep:
	farcall SleepEffect
	ret

AquaTripEffect:
	ldtx de, AquaTripCoinText
	call TossCoin
	jr nc, InflictSleep
InflictConfusion:
	farcall ConfusionEffect
	ret

PoisonScentEffect:
	farcall PoisonEffect
	ldtx de, PoisonScentCoinText
	call TossCoin
	jr nc, InflictSleep
	jr InflictConfusion

ThickPoisonEffect:
	farcall PoisonEffect
	ldtx de, ThickPoisonCoinText
	call TossCoin
	ret nc
	jr InflictConfusion

AquaBeamEffect:
	call SwapTurn
	xor a ; PLAY_AREA_ARENA
	farcall IsTeamMagmaPokemon
	call SwapTurn
	ret nc
	jr InflictConfusion

; [hTempList] = the first Evolution card from the top of the deck, or $ff
FastBall_FindCard:
	ld c, DECK_SIZE
	farcall GetCardsAtTopOfDeck
	inc c
.loop
	dec c
	ld a, $ff
	jr z, .got_card
	ld a, [hli]
	push af
	push hl
	push bc
	farcall EvolutionCardFilter
	pop bc
	pop hl
	jr c, .found
	pop af
	jr .loop
.found
	pop af
.got_card
	ldh [hTempList], a
	ld a, $ff
	ldh [hTempList + 1], a
	or a
	ret

; ---- Stadiums that each player can use once per turn: Mystery Zone and Ancient Ruins

; carry if the turn holder can't use the Stadium in play. hl = the reason, or 0 if it's another
; Stadium
CheckCantUseStadium:
	bank1call GetStadiumCardID
	cp16 MYSTERY_ZONE
	jr z, .mystery_zone
	cp16 ANCIENT_RUINS
	jr z, .ancient_ruins
	ld hl, 0
	scf
	ret

.mystery_zone
	call .CheckUsedOrNoDeck
	ret c
	farcall MysteryZone_Check
	ldtx hl, NoEvolutionCardInHandText
	ret

.ancient_ruins
	call .CheckUsedOrNoDeck
	ret c
	ld a, [wPlayedSupporter]
	or a
	ldtx hl, AlreadyPlayedSupporterText
	jr nz, .cant_use
; any Supporters in the hand?
	call CreateHandCardList
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	ret z ; also nc
	push hl
	farcall SupporterFilter
	pop hl
	jr nc, .loop
	ldtx hl, SupporterInHandText
.cant_use
	scf
	ret

.CheckUsedOrNoDeck
	ld a, [wUsedStadium]
	or a
	ldtx hl, AlreadyUsedStadiumText
	jr nz, .cant_use
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	cp DECK_SIZE
	ccf
	ldtx hl, NoCardsLeftInTheDeckText
	ret

; the player looked at the Stadium's card page: ask whether to use it
TryToUseStadium::
	call CheckCantUseStadium
	jr nc, .ask
	ld a, h
	or l
	ret z
	push hl
	bank1call DrawDuelMainScene
	pop hl
	jp DrawWideTextBox_WaitForInput
.ask
	bank1call DrawDuelMainScene
	ldtx hl, UseStadiumText
	call YesOrNoMenuWithText
	ret c
	ld a, OPPACTION_USE_STADIUM
	call SetOppAction_SerialSendDuelData
;	fallthrough

UseStadium:
	ld a, TRUE
	ld [wUsedStadium], a
	bank1call GetStadiumCardID
	cp16 ANCIENT_RUINS
	jr z, AncientRuinsEffect
	farcall MysteryZoneEffect
	ret

; the computer or the other Game Boy uses it
OpponentUsesStadium::
	ldtx hl, OpponentUsesStadiumText
	call DrawWideTextBox_WaitForInput
	jr UseStadium

; the turn holder has no Supporter in the hand: show it, unless it's this player's, and draw a card
AncientRuinsEffect:
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	jr z, .draw
	call CreateHandCardList
	jr c, .draw ; no cards
	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu
	ldtx hl, HandShownText
	ldtx de, DuelistHandText
	bank1call SetCardListHeaderText
.wait
	bank1call DisplayCardList
	jr nc, .wait
.draw
	ld a, 1
	farcall DrawNCardsEffect
	farcall FinishPower
	ret

; use the Stadium if that helps: always for Ancient Ruins, and Mystery Zone if there's no
; Energy in the hand, but an Evolution card that isn't needed now
AIUseStadium::
	call CheckCantUseStadium
	ret c
	bank1call GetStadiumCardID
	cp16 ANCIENT_RUINS
	jr z, .use
	farcall ListEnergyCardsInHand
	ret nc
	call MysteryZone_AIFindCard
	ret nc
.use
	ld a, OPPACTION_USE_STADIUM
	bank1call AIMakeDecision
	ret

; output: a = Evolution card in the hand that none of the Pokemon in play evolves into, and carry
MysteryZone_AIFindCard::
	call CreateHandCardList
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	ret z ; also nc
	push hl
	push af
	farcall EvolutionCardFilter
	jr nc, .next
	pop af
	push af
	ld d, a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld e, PLAY_AREA_ARENA
.loop_play_area
	push bc
	push de
	call CheckIfCanEvolveInto
	pop de
	pop bc
	jr nc, .next ; it's needed
	inc e
	dec c
	jr nz, .loop_play_area
	pop af
	pop hl
	scf
	ret
.next
	pop af
	pop hl
	jr .loop

; ---- Technical Machines: Trainers attached to a Pokemon, which can use their attack until the
; end of the turn. The attack is in attack slot FIRST_TECHNICAL_MACHINE_SLOT + its number here

TechnicalMachines:
	table_width 2 + ATTACK_DATA_LENGTH

	dw ANCIENT_TECHNICAL_MACHINE_ROCK
	energy COLORLESS, 1 ; energies
	tx StoneGeneratorName ; name
	tx StoneGeneratorDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw StoneGeneratorEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	dw TEAM_AQUA_TECHNICAL_MACHINE_01
	energy COLORLESS, 1 ; energies
	tx MiracleName ; name
	tx MiracleDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MiracleEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	dw TEAM_MAGMA_TECHNICAL_MACHINE_01
	energy COLORLESS, 1 ; energies
	tx CrushingMagmaName ; name
	tx CrushingMagmaDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw CrushingMagmaEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	dw ANCIENT_TECHNICAL_MACHINE_ICE
	energy COLORLESS, 1 ; energies
	tx IceGeneratorName ; name
	tx IceGeneratorDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw IceGeneratorEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	dw ANCIENT_TECHNICAL_MACHINE_STEEL
	energy COLORLESS, 2 ; energies
	tx SteelGeneratorName ; name
	tx SteelGeneratorDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SteelGeneratorEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	assert_table_length NUM_TECHNICAL_MACHINES

; input: a = attack slot
; output: hl = its entry in TechnicalMachines, de = the ID of the card. preserves bc
GetTechnicalMachine:
	sub FIRST_TECHNICAL_MACHINE_SLOT
	cp NUM_TECHNICAL_MACHINES
	jr c, .got_number
	xor a
.got_number
	push bc
	ld hl, TechnicalMachines
	ld bc, 2 + ATTACK_DATA_LENGTH
	inc a
.loop
	dec a
	jr z, .found
	add hl, bc
	jr .loop
.found
	pop bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	dec hl
	ret

; input: a = attack slot
; output: hl = wTechnicalMachineAttack, with the data of that attack. preserves bc and de
LoadTechnicalMachineAttack::
	push bc
	push de
	call GetTechnicalMachine
	inc hl
	inc hl
	ld de, wTechnicalMachineAttack
	ld c, ATTACK_DATA_LENGTH
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
	pop de
	pop bc
	ld hl, wTechnicalMachineAttack
	ret

; load the card of the Technical Machine with attack slot a into wLoadedCard1
LoadTechnicalMachineCard::
	call GetTechnicalMachine
	jp LoadCardDataToBuffer1_FromCardID

; carry if the Technical Machine with attack slot a is attached to the turn holder's arena Pokemon.
; preserves all registers but af
IsTechnicalMachineAttached::
	push hl
	push de
	push bc
	call GetTechnicalMachine
	ld b, PLAY_AREA_ARENA
	bank1call HasCardAttached
	pop bc
	pop de
	pop hl
	ret

; at the end of the turn. h = the turn holder
DiscardTechnicalMachines::
	ld a, FIRST_TECHNICAL_MACHINE_SLOT
.loop
	push af
	call GetTechnicalMachine
	ldh a, [hWhoseTurn]
	ld h, a
	call MoveCardToDiscardPileIfInPlayArea
	pop af
	inc a
	cp FIRST_TECHNICAL_MACHINE_SLOT + NUM_TECHNICAL_MACHINES
	jr c, .loop
	ret

; carry if a Technical Machine can't be attached to the turn holder's Pokemon at a (PLAY_AREA_*):
; it has to be Evolved, not an ex, and without an owner in its name. preserves bc
CheckCantAttachTechnicalMachine::
	push bc
	ld b, a
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	or a ; cp BASIC
	scf
	jr z, .done
	ld a, b
	farcall IsTeamMagmaPokemon
	jr c, .done
	ld a, b
	farcall IsTeamAquaPokemon
	jr c, .done
	ld a, b
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	farcall CheckPokemonExCardID
.done
	pop bc
	ret

; carry if there's no Pokemon that can use it
TechnicalMachine_PlayAreaCheck:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
.loop
	dec b
	ld a, b
	call CheckCantAttachTechnicalMachine
	ret nc
	ld a, b
	or a
	jr nz, .loop
	ldtx hl, NoPokemonForTMText
	scf
	ret

TechnicalMachine_PlayerSelection:
	ldtx hl, ChoosePokemonForTMText
	call DrawWideTextBox_WaitForInput
.select
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	ret c
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	call CheckCantAttachTechnicalMachine
	ret nc
	ldtx hl, CantUseTMText
	call DrawWideTextBox_WaitForInput
	jr .select

; the computer attaches it to its Active Pokemon, to use it this turn
TechnicalMachine_AISelection:
	xor a ; PLAY_AREA_ARENA
	ldh [hTemp_ffa0], a
	ret

; if the computer played a Technical Machine, use it. output: [wSelectedAttack] = slot, and carry
AIChooseTechnicalMachineAttack::
	ld a, FIRST_TECHNICAL_MACHINE_SLOT
.loop
	push af
	call IsTechnicalMachineAttached
	jr c, .found
	pop af
	inc a
	cp FIRST_TECHNICAL_MACHINE_SLOT + NUM_TECHNICAL_MACHINES
	jr c, .loop
	or a
	ret
.found
	pop af
	ld [wSelectedAttack], a
	scf
	ret

; ---- wave 2, part 1: EX Dragon

; Dragon Dance: 40 more damage in the next turn (see SUBSTATUS3_STOCKPILE_F)
DragonSongEffect:
	farcall SleepEffect
DragonSong_DamageEffect:
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetTurnDuelistVariable
	bit SUBSTATUS3_STOCKPILE_F, [hl]
	ret z
	ld a, 40
	farcall AddToDamage
	ret

DragonSong_AIEffect:
	call DragonSong_DamageEffect
	farcall SetDefiniteAIDamage
	ret

; [hTemp_ffa0] = 0 if tails
DragonSpark_DamageEffect:
	ldtx de, DragonSparkCoinText
	call TossCoin
	ldh [hTemp_ffa0], a
	jr c, .heads
	xor a
	farcall SetDefiniteDamage
	farcall SetWasUnsuccessful
	ret
.heads
	ld a, 20
	farcall SetDefiniteDamage
	ret

DragonSpark_BenchDamageEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z ; tails
	call SwapTurn
	ld a, 20
	farcall DealDamageToAllBenchedPokemon
	jp SwapTurn

RainbowBurn_AIEffect:
	call RainbowBurn_DamageEffect
	farcall SetDefiniteAIDamage
	ret

RainbowBurn_DamageEffect:
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
	ld c, 0 ; a bit for each type
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	ld a, l
	push hl
	push bc
	farcall BasicEnergyFilter
	pop bc
	pop hl
	jr nc, .next
	ld a, [wLoadedCard2Type]
	and TYPE_PKMN
	ld b, a
	inc b
	ld a, $80
.loop_bit
	rlca
	dec b
	jr nz, .loop_bit
	or c
	ld c, a
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	xor a
	ld b, 8
.loop_count
	rl c
	jr nc, .next_bit
	add 10
.next_bit
	dec b
	jr nz, .loop_count
	or a
	ret z
	farcall AddToDamage
	ret

ScrunchEffect:
	ldtx de, ScrunchCoinText
	call TossCoin
	ret nc
	ld a, SUBSTATUS1_NO_DAMAGE_SCRUNCH
	farcall ApplySubstatus1ToAttackingCard
	ret

; output: e = PLAY_AREA_* of the turn holder's Pokemon with the most damage, a = that damage
FindMostDamagedPokemon::
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_ARENA
	lb bc, 0, PLAY_AREA_ARENA
.loop
	push de
	push bc
	call GetCardDamageAndMaxHP
	pop bc
	pop de
	cp b
	jr c, .next
	jr z, .next
	ld b, a
	ld c, e
.next
	inc e
	dec d
	jr nz, .loop
	ld e, c
	ld a, b
	ret

DragonDew_AISelection:
	call FindMostDamagedPokemon
	cp 20
	jr c, .got_amount
	ld a, 20
.got_amount
	ldh [hTempPlayAreaLocation_ffa1], a
	ld a, e
	ldh [hTemp_ffa0], a
	ret

; Shelgon's Energy Guard: carry if the turn holder's Pokemon being attacked, at
; [wTempPlayAreaLocation_cceb], has any basic Energy cards attached. preserves de
CheckEnergyGuard::
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	push de
	ld a, [wTempPlayAreaLocation_cceb]
	or CARD_LOCATION_PLAY_AREA
	ld b, a
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp b
	jr nz, .next
	ld a, l
	push hl
	push bc
	call GetCardIDFromDeckIndex
	call GetCardType
	pop bc
	pop hl
	cp TYPE_ENERGY
	jr c, .next
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr c, .done
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	or a
.done
	pop de
	ret

; Flygon's Sand Guard, for the turn holder's Pokemon damaged by an attack of the opponent.
; input and output: de = damage
HandleSandGuard::
	ld a, e
	or d
	ret z
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	ret z
	push de
	ld_de_var wTempNonTurnDuelistCardID
	cp16 FLYGON_LV52
	pop de
	ret nz
	call IsToxicGasActive
	ret c
	push hl
	push bc
	push de
	ldtx de, SandGuardCoinText
	call TossCoin
	pop de
	jr nc, .done ; tails
	ld hl, -20
	add hl, de
	ld e, l
	ld d, h
	jr c, .done
	ld de, 0
.done
	pop bc
	pop hl
	ret

; ---- wave 2, part 2: EX Dragon and others

DragonCrush_DamageEffect:
	ldtx de, DragonCrushCoinText
	call TossCoin
	ret nc
	ld a, 10
	farcall SetDefiniteDamage
	ret

DragonCrush_AIEffect:
	ld a, 5
	lb de, 0, 10
	farcall SetExpectedAIDamage
	ret

Grind_AIEffect:
	call Grind_DamageEffect
	farcall SetDefiniteAIDamage
	ret

Grind_DamageEffect:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	call ATimes10
	farcall SetDefiniteDamage
	ret

BigExplosion_AIEffect:
	call BigExplosion_DamageEffect
	farcall SetDefiniteAIDamage
	ret

BigExplosion_DamageEffect:
	ld a, 80
	farcall SetDefiniteDamage
	ret

BigExplosion_RecoilEffect:
	ld a, 80
	jp DealRecoilDamageToSelf

RockSlide_BenchDamageEffect:
	call SwapTurn
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jp z, SwapTurn
	push hl
	ld b, a
	ld de, 20
	call DealDamageToPlayAreaPokemon_RegularAnim
	pop hl
	jr .loop

; put the opponent's Benched Pokemon at [hTemp_ffa0] in the Arena.
; return carry if that's prevented
SwitchInChosenPokemon:
	ldh a, [hTemp_ffa0]
	ld e, a
	push de
	farcall HandleNoDamageOrEffect
	pop de
	ret c
	call SwapTurn
	call SwapArenaWithBenchPokemon
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld_var_de wTempNonTurnDuelistCardID
	call HandleNoDamageOrEffectSubstatus_ ; for the new Pokemon
	call SwapTurn
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	or a
	ret

LuringFlameEffect:
	call SwitchInChosenPokemon
	ret c
	farcall BurnEffect
	ret

; heal 30 damage and fall asleep, replacing any other condition
JigglypuffRestEffect:
	ld de, 30
	farcall ApplyAndAnimateHPRecovery
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	ld [hl], ASLEEP
	bank1call DrawDuelHUDs
	ret

NinetalesQuickAttack_AIEffect:
	ld a, (20 + 40) / 2
	lb de, 20, 40
	farcall SetExpectedAIDamage
	ret

; ---- wave 2, part 3: Pokemon-ex

DiscardChosenEnergyEffect:
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	ret z
	push hl
	call PutCardInDiscardPile
	pop hl
	jr .loop

Hypnoblast_SleepEffect:
	ldtx de, SleepIfHeadsText
	call TossCoin
	ret nc
	farcall SleepEffect
	ret

GolemExDoubleEdgeEffect:
	ld a, 50
	jp DealRecoilDamageToSelf

MistBall_DiscardEffect:
	ld b, TYPE_ENERGY_FIRE
	call DiscardAttachedEnergyOfType
	ld b, TYPE_ENERGY_WATER
;	fallthrough

; discard an Energy card that provides type b (TYPE_ENERGY_*) from the turn holder's
; Active Pokemon: a basic one if there is any
DiscardAttachedEnergyOfType:
	ld c, TRUE ; only basic Energy
	call .Find
	jr c, .discard
	ld c, FALSE
	call .Find
	ret nc
.discard
	jp PutCardInDiscardPile

.Find
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	ld a, l
	bank1call IsCardEnergyOfType
	jr nc, .next
	ld a, c
	or a
	jr z, .found
	ld a, l
	push hl
	push bc
	farcall BasicEnergyFilter
	pop bc
	pop hl
	jr c, .found
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	or a
	ret
.found
	ld a, l
	scf
	ret

; discard the top card of the deck, or attach it if it's a basic Energy card
MeltingMountainEffect:
	call DrawCardFromDeck
	ret c ; no cards left
	push af
	farcall BasicEnergyFilter
	jr nc, .discard
	pop af
	push af
	call AddCardToHand
	ld e, PLAY_AREA_ARENA
	call PutHandCardInPlayArea
	pop af
	ldtx hl, WasAttachedText
	bank1call DisplayCardDetailScreen
	farcall UpdateHPBonuses
	ret
.discard
	pop af
	push af
	call PutCardInDiscardPile
	pop af
	ldtx hl, WasDiscardedText
	bank1call DisplayCardDetailScreen
	ret

AcidicPoisonEffect:
	farcall PoisonEffect
	farcall BurnEffect
	ret

LightningTackle_Recoil50PercentEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, IfTailsDamageToYourselfTooText
	call TossCoin
	ldh [hTemp_ffa0], a
	ret

LightningTackle_RecoilEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret nz ; heads
	ld a, 20
	jp DealRecoilDamageToSelf

ExtraCometPunch_AIEffect:
	call ExtraCometPunch_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

; 50 more damage if it was also used in the last turn (see SUBSTATUS3_STOCKPILE_F)
ExtraCometPunch_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetTurnDuelistVariable
	bit SUBSTATUS3_STOCKPILE_F, [hl]
	ret z
	ld a, 50
	farcall AddToDamage
	ret

IntenseGlareEffect:
	call SwitchInChosenPokemon
	ret c
	farcall BurnEffect
	farcall ConfusionEffect
	ret

; 20 damage to each Benched Pokemon that shares a type with the Defending Pokemon
SteelWave_BenchDamageEffect:
	call SwapTurn
	xor a ; PLAY_AREA_ARENA
	call .GetTypes
	ld c, b
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_BENCH_1
.loop
	dec d
	jp z, SwapTurn
	ld a, e
	call .GetTypes
	ld a, b
	or c
	jr z, .same_type ; both are Colorless
	ld a, b
	and c
	jr z, .next
.same_type
	push de
	push bc
	ld b, e
	ld de, 20
	call DealDamageToPlayAreaPokemon_RegularAnim
	pop bc
	pop de
.next
	inc e
	jr .loop

; output: b = WR_* of each type of the turn holder's Pokemon at a (PLAY_AREA_*), 0 if Colorless
.GetTypes
	push de
	push bc
	call GetPlayAreaCardColor
	call TranslateColorToWR
	pop bc
	pop de
	ld b, a
	ret

DoTheWave_AIEffect:
	call DoTheWave_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

DoTheWave_DamageBoostEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	dec a
	ret z
	call ATimes10
	farcall AddToDamage
	ret

; the same as CheckIfCanEvolveInto, for an Evolution card played from the hand.
; a = 2 if it's prevented by the Primal Vibes of the opponent's Cradily ex
CheckIfCanEvolveFromHand::
	push de
	call CheckIfCanEvolveInto
	pop de
	ret c
	ld a, e
	or a ; cp PLAY_AREA_ARENA
	ret nz
	push de
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	call SwapTurn
	call GetCardIDFromDeckIndex
	call SwapTurn
	cp16 CRADILY_EX
	pop de
	jr nz, .can_evolve
	call IsToxicGasActive
	jr c, .can_evolve
	ld a, 2
	or a
	scf
	ret
.can_evolve
	or a
	ret

; ---- wave 2, part 4: Pokemon-ex

GigavoltEffect:
	ldtx de, GigavoltCoinText
	call TossCoin
	jr nc, .tails
	ld a, 30
	farcall AddToDamage
	ret
.tails
	farcall ParalysisEffect
	ret

Gigavolt_AIEffect:
	ld a, (40 + 70) / 2
	lb de, 40, 70
	farcall SetExpectedAIDamage
	ret

DragonWave_DiscardEffect:
	ld b, TYPE_ENERGY_WATER
	call DiscardAttachedEnergyOfType
	ld b, TYPE_ENERGY_LIGHTNING
	jp DiscardAttachedEnergyOfType

GiantTail_NoDamage50PercentEffect:
	ldtx de, DamageCheckIfTailsNoDamageText
	call TossCoin
	ret c
	xor a
	farcall SetDefiniteDamage
	farcall SetWasUnsuccessful
	ret

GiantTail_AIEffect:
	ld a, 120 / 2
	lb de, 0, 120
	farcall SetExpectedAIDamage
	ret

KingdraHydrocannon_AIEffect:
	call KingdraHydrocannon_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

; +20 for each Water Energy that isn't needed to pay the cost (3 Colorless), up to 40
KingdraHydrocannon_DamageBoostEffect:
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	sub 3
	ret c
	ret z
	ld c, a
	ld a, [wAttachedEnergies + WATER]
	cp c
	jr nc, .got_number
	ld c, a
.got_number
	ld a, c
	cp 2
	jr c, .got_boost
	ld a, 2
.got_boost
	add a
	ret z
	call ATimes10
	farcall AddToDamage
	ret

FreezeLockEffect:
	ldtx de, FreezeLockCoinText
	call TossCoin
	ret nc
	ld a, SUBSTATUS2_FREEZE_LOCK
	farcall ApplySubstatus2ToDefendingCard
	ret

; carry, with a message in hl, if Energy can't be attached from the hand to the turn
; holder's Active Pokemon
IsFreezeLocked::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	cp SUBSTATUS2_FREEZE_LOCK
	ldtx hl, CantAttachDueToFreezeLockText
	scf
	ret z
	ccf
	ret

Tonnage_PlayerSelection:
	ldtx hl, TonnageText
	call YesOrNoMenuWithText
	ld a, FALSE
	jr c, .got_choice ; No
	inc a ; TRUE
.got_choice
	ldh [hTemp_ffa0], a
	or a
	ret

; only to Knock Out the Defending Pokemon, and if Regirock ex survives
Tonnage_AISelection:
	xor a ; FALSE
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	cp 30 + 1
	ret c
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 60 + 1
	ret c
	cp 80 + 1
	ret nc
	ld a, TRUE
	ldh [hTemp_ffa0], a
	ret

Tonnage_DamageBoostEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	ld a, 20
	farcall AddToDamage
	ret

Tonnage_RecoilEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	ld a, 30
	jp DealRecoilDamageToSelf

SpecialFormulaEffect:
	ldtx de, SpecialFormulaCoinText
	call TossCoin
	jr nc, .tails
	farcall SleepEffect
	farcall PoisonEffect
	ret
.tails
	farcall ConfusionEffect
	ret

; the computer shows its hand
ShowHandToPlayer::
	ld a, DUELVARS_DUELIST_TYPE
	call GetTurnDuelistVariable
	cp DUELIST_TYPE_PLAYER
	ret z
	call CreateHandCardList
	ret c ; no cards
	bank1call InitAndDrawCardListScreenLayout_WithSelectCheckMenu
	ldtx hl, HandShownText
	ldtx de, DuelistHandText
	bank1call SetCardListHeaderText
.wait
	bank1call DisplayCardList
	jr nc, .wait
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ret

; Block Dust: carry, with a message in hl, if the opponent's Active Pokemon is Vileplume ex and
; the card in wLoadedCard1 is a Trainer card other than a Supporter
IsBlockDustActive::
	ld a, [wLoadedCard1Type]
	cp TYPE_TRAINER
	jr nz, .no
	ld a, [wLoadedCard1 + CARD_DATA_TRAINER_KIND]
	cp TRAINER_SUPPORTER
	jr z, .no
	push de
	call GetOpponentsActiveCardID
	cp16 VILEPLUME_EX
	pop de
	jr nz, .no
	call IsToxicGasActive
	ccf
	ldtx hl, CantPlayTrainersDueToBlockDustText
	ret
.no
	or a
	ret

; output: de = ID of the opponent's Active Pokemon
GetOpponentsActiveCardID:
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	jp SwapTurn

; Mark of Antiquity: carry, with a message in hl, if the turn holder's Active Pokemon is Groudon ex,
; Kyogre ex or Rayquaza ex, and the opponent's is Groudon ex or Kyogre ex (but not the same)
HandleMarkOfAntiquity:
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld b, 1
	cp16 GROUDON_EX
	jr z, .check_opponent
	inc b
	cp16 KYOGRE_EX
	jr z, .check_opponent
	inc b
	cp16 RAYQUAZA_EX
	jr nz, .can_attack
.check_opponent
	push bc
	call GetOpponentsActiveCardID
	pop bc
	ld c, 1
	cp16 GROUDON_EX
	jr z, .compare
	inc c
	cp16 KYOGRE_EX
	jr nz, .can_attack
.compare
	ld a, b
	cp c
	jr z, .can_attack
	call IsToxicGasActive
	ccf
	ldtx hl, UnableToAttackDueToMarkOfAntiquityText
	ret
.can_attack
	or a
	ret

; carry if Conductivity of the turn holder's opponent is on
IsConductivityActive:
	call IsToxicGasActive
	ccf
	ret nc
	call SwapTurn
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	ld l, DUELVARS_ARENA_CARD
.loop
	ld a, [hli]
	push hl
	call GetCardIDFromDeckIndex
	pop hl
	cp16 AMPHAROS_EX
	scf
	jr z, .done
	dec b
	jr nz, .loop
	or a
.done
	jp SwapTurn

; an Energy card was attached from the hand to the Pokemon at [hTempPlayAreaLocation_ff9d].
; carry if that Pokemon was Knocked Out
HandleConductivity::
	call IsConductivityActive
	ret nc
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	or a
	ret z
	sub 10
	ld [hl], a
	push af
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ldtx hl, ConductivityText
	call DrawWideTextBox_WaitForInput
	pop af
	or a
	ret nz
	scf
	ret

; carry if the computer can't or shouldn't attach Energy to its Pokemon at
; [hTempPlayAreaLocation_ff9d]
AIShouldNotAttachEnergy::
	ldh a, [hTempPlayAreaLocation_ff9d]
	or a ; cp PLAY_AREA_ARENA
	call z, IsFreezeLocked
	ret c
	call IsConductivityActive
	ret nc
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	cp 10 + 1
	ret

; ---- Kingdra ex's Genetic Memory: like Copy, with the attacks of the cards it evolved from

; load attack e of the card with deck index d into wLoadedAttack. preserves de.
; carry if it's empty or not an attack
GeneticMemory_LoadAttack:
	push de
	call CopyAttackDataAndDamage_FromDeckIndex
	pop de
	ld hl, wLoadedAttackName
	ld a, [hli]
	or [hl]
	scf
	ret z
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	scf
	ret z
	or a
	ret

GeneticMemory_PlayerSelection:
	farcall GeneticMemory_ChooseCard
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ldh a, [hTempList]
	cp $ff
	scf
	ret z ; cancelled
	ld d, a
	call GeneticMemory_ChooseAttack
	ret c
	push de
	call GeneticMemory_LoadAttack
	pop de
	ldtx hl, CantUseThatAttackText
	jr c, .cant_use
	ld hl, wMetronomeSelectedAttack
	ld [hl], d
	inc hl
	ld [hl], e
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_1
	call TryExecuteEffectCommandFunction
	jr c, .cant_use
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_2
	call TryExecuteEffectCommandFunction
	ret c

; the other Game Boy loads the same attack
	call SendAttackDataToLinkOpponent
	ld a, OPPACTION_USE_METRONOME_ATTACK
	call SetOppAction_SerialSendDuelData
	ld hl, wMetronomeSelectedAttack
	ld d, [hl]
	inc hl
	ld e, [hl]
	ld c, 1 << METRONOME_OWN_CARD_F
	call SerialSend8Bytes
	ldh a, [hTempCardIndex_ff9f]
	ld [wPlayerAttackingCardIndex], a
	ld a, [wSelectedAttack]
	ld [wPlayerAttackingAttackIndex], a
	ld_var_var wPlayerAttackingCardID, wTempCardID_ccc2
	or a
	ret

.cant_use
	call DrawWideTextBox_WaitForInput
	scf
	ret

; menu with the attacks of the card with deck index d. START shows the card.
; output: d and e = card and attack, or carry if cancelled
GeneticMemory_ChooseAttack:
	xor a
	ldh [hCurSelectionItem], a
.start
	push de
; the menu is made for the Active Pokemon, so put this card there for a moment
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ld e, [hl]
	ld [hl], d
	push de
	bank1call PrintAndLoadAttacksToDuelTempList
	pop de
	push af
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ld [hl], e
	ldh a, [hCurSelectionItem]
	ld hl, .menu_parameters
	call InitializeMenuParameters
	pop af
	ld [wNumMenuItems], a
	bank1call GetAttackMenuTopRow
	ld [wMenuCursorYOffset], a
	call EnableLCD
	pop de
.loop_input
	push de
	call DoFrame
	pop de
	ldh a, [hKeysPressed]
	bit B_PAD_B, a
	jr nz, .cancel
	and PAD_START
	jr nz, .open_page
	push de
	call HandleMenuInput
	pop de
	jr nc, .loop_input
	cp MENU_CANCEL
	jr z, .loop_input
	ldh a, [hCurMenuItem]
	add a
	ld e, a
	ld d, 0
	ld hl, wDuelTempList
	add hl, de
	ld d, [hl]
	inc hl
	ld e, [hl]
	call .Redraw
	or a
	ret
.cancel
	call .Redraw
	scf
	ret
.open_page
	push de
	ldh a, [hCurMenuItem]
	ldh [hCurSelectionItem], a
	ld a, d
	call LoadCardDataToBuffer1_FromDeckIndex
	bank1call OpenAttackPage
	call .Redraw
	pop de
	jr .start

.Redraw
	push de
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	pop de
	ret

.menu_parameters
	db 1, 13 ; cursor x, cursor y
	db 2 ; y displacement between items
	db 2 ; number of items
	db SYM_CURSOR_R ; cursor tile number
	db SYM_SPACE ; tile behind cursor
	dw NULL ; function pointer if non-0

; find the card with stage b (BASIC or STAGE1) at c (CARD_LOCATION_*). preserves bc
; output: carry and d = its deck index
GeneticMemory_FindCard:
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp c
	jr nz, .next
	ld a, l
	push hl
	push bc
	call LoadCardDataToBuffer2_FromDeckIndex
	pop bc
	pop hl
	ld a, [wLoadedCard2Type]
	cp TYPE_ENERGY
	jr nc, .next
	ld a, [wLoadedCard2Stage]
	cp b
	jr nz, .next
	ld d, l
	scf
	ret
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	or a
	ret

; input: a = PLAY_AREA_* of Kingdra ex
; [wMetronomeSelectedAttack] = the attack that does the most damage. carry if there's none,
; and then it's $ff. changes wLoadedAttack
GeneticMemory_FindBestAttack:
	or CARD_LOCATION_PLAY_AREA
	ld c, a
	ld b, BASIC
	ld a, $ff
	ld [wMetronomeSelectedAttack], a
	xor a
	ld [wMetronomeEnergyCost], a ; most damage + 1
.loop_stages
	call GeneticMemory_FindCard
	jr nc, .next_stage
	ld e, 0
.loop_attacks
	push bc
	push de
	call GeneticMemory_LoadAttack
	jr c, .next_attack
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_1
	call TryExecuteEffectCommandFunction
	jr c, .next_attack
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ld a, EFFECTCMDTYPE_AI
	call TryExecuteEffectCommandFunction
	pop de
	push de
	ld hl, wMetronomeEnergyCost
	ld a, [wAIMaxDamage]
	inc a
	cp [hl]
	jr c, .next_attack
	jr z, .next_attack
	ld [hl], a
	ld hl, wMetronomeSelectedAttack
	ld [hl], d
	inc hl
	ld [hl], e
.next_attack
	pop de
	pop bc
	inc e
	ld a, e
	cp NUM_ATTACK_SLOTS
	jr c, .loop_attacks
.next_stage
	inc b
	ld a, b
	cp STAGE1 + 1
	jr c, .loop_stages
	ld hl, wMetronomeEnergyCost
	ld a, [hl]
	ld [hl], 0
	cp 1 ; carry if none
	ret

GeneticMemory_LoadBestAttack:
	ld hl, wMetronomeSelectedAttack
	ld d, [hl]
	inc hl
	ld e, [hl]
	jp CopyAttackDataAndDamage_FromDeckIndex

; the computer's estimate is that of the chosen attack
GeneticMemory_AIEffect:
	ldh a, [hTempCardIndex_ff9f]
	ld d, a
	ld a, [wSelectedAttack]
	ld e, a
	push de
	ldh a, [hTempPlayAreaLocation_ff9d]
	call GeneticMemory_FindBestAttack
	jr c, .none
	call GeneticMemory_LoadBestAttack
	ld a, [wDamage]
	ld [wAIMinDamage], a
	ld [wAIMaxDamage], a
	ld a, EFFECTCMDTYPE_AI
	call TryExecuteEffectCommandFunction
	pop de
	jp Copy_RestoreAttacker
.none
	pop de
	jp CopyAttackDataAndDamage_FromDeckIndex

; choose the attack, and what that attack asks for
GeneticMemory_AISelection:
	ldh a, [hTempCardIndex_ff9f]
	ld d, a
	ld a, [wSelectedAttack]
	ld e, a
	push de
	xor a ; PLAY_AREA_ARENA
	call GeneticMemory_FindBestAttack
	jr c, .done
	call GeneticMemory_LoadBestAttack
	ld a, EFFECTCMDTYPE_AI_SELECTION
	call TryExecuteEffectCommandFunction
.done
	pop de
	jp Copy_RestoreAttacker

; if the computer is about to use Genetic Memory, load the attack that it chose instead
GeneticMemory_AILoadAttack:
	ld hl, wLoadedAttackEffectCommands
	ld a, [hli]
	cp LOW(KingdraExGeneticMemoryEffectCommands)
	ret nz
	ld a, [hl]
	cp HIGH(KingdraExGeneticMemoryEffectCommands)
	ret nz
	ld a, [wMetronomeSelectedAttack]
	cp $ff
	ret z
	ldh a, [hTempCardIndex_ff9f]
	ld d, a
	ld a, [wSelectedAttack]
	ld e, a
	push de
	call GeneticMemory_LoadBestAttack
	pop de
	jp Copy_RestoreAttacker

; ---- wave 3, part 1: Team Aqua and Team Magma

; the turn holder's turn ends
HandleEndOfTurn::
	call .SlowConditions
	call UpdateSilverWind
	call DiscardBufferPieces
	jp ClearEclipses

; Aqua Trance and Slow-Acting Poison take effect now
.SlowConditions
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	cp -1
	ret z
	ld l, DUELVARS_ARENA_CARD_SUBSTATUS2
	ld a, [hl]
	cp SUBSTATUS2_AQUA_TRANCE
	jr z, .aqua_trance
	cp SUBSTATUS2_SLOW_POISON
	ret nz
	lb bc, CNF_SLP_PRZ | BURNED, POISONED
	ld l, DUELVARS_ARENA_CARD_STATUS
	ld a, [hl]
	and POISONED
	ret nz ; already Poisoned
	ldtx de, SlowPoisonTriggerText
	jr .got_condition
.aqua_trance
	lb bc, PSN_DBLPSN, ASLEEP
	ldtx de, AquaTranceTriggerText
.got_condition
	push de
	push bc
	ld l, DUELVARS_ARENA_CARD
	ld a, [hl]
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, [wLoadedCard2ID + 0]
	ld e, a
	ld a, [wLoadedCard2ID + 1]
	ld d, a
	call IsFossilCardID
	jr z, .cant_affect
	pop bc
	push bc
	cp16 ROSELIA ; Thick Skin
	jr z, .check_power
	cp16 ZANGOOSE
	jr nz, .can_affect
	bit POISONED_F, c
	jr z, .can_affect
.check_power
	call IsToxicGasActive
	jr nc, .cant_affect ; Poison Resistance
.can_affect
	pop bc
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	and b
	or c
	ld [hl], a
	ld hl, wLoadedCard2Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2
	bank1call RedrawTurnDuelistsMainSceneOrDuelHUD
	pop hl
	jp DrawWideTextBox_WaitForInput
.cant_affect
	pop bc
	pop de
	ret

AquaTranceEffect:
	ld a, SUBSTATUS2_AQUA_TRANCE
	jr SlowConditionEffect
SlowActingPoisonEffect:
	ld a, SUBSTATUS2_SLOW_POISON
SlowConditionEffect:
	farcall ApplySubstatus2ToDefendingCard
	ret

PoisonReaction_AIEffect:
	call PoisonReaction_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

PoisonReaction_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and POISONED
	ret z
Plus20Damage:
	ld a, 20
	farcall AddToDamage
	ret

SuperHypnoblast_AIEffect:
	call SuperHypnoblast_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

SuperHypnoblast_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and CNF_SLP_PRZ
	cp ASLEEP
	ret nz
	jr Plus20Damage

DoubleClaw_AIEffect:
	ld a, 50
	lb de, 30, 70
	farcall SetExpectedAIDamage
	ret

DoubleClaw_DamageBoostEffect:
	ld hl, 20
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	ld a, 2
	call TossCoinATimes
	call ATimes10
	add a
	farcall AddToDamage
	ret

; carry if the Defending Pokemon is a Pokemon-ex
IsDefendingPokemonEx:
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	farcall CheckPokemonExCardID
	jp SwapTurn

MysticFang_ConfusionEffect:
	call IsDefendingPokemonEx
	ret nc
	farcall ConfusionEffect
	ret

BiteOff_AIEffect:
	call BiteOff_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

BiteOff_DamageBoostEffect:
	call IsDefendingPokemonEx
	ret nc
	ld a, 40
	farcall AddToDamage
	ret

ConfusedIfDamagedEffect:
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	call SwapTurn
	or a
	ret z
	farcall ConfusionEffect
	ret

; output: [hTemp_ffa0] = TRUE to discard the Stadium
KnockOver_PlayerSelection:
	xor a ; FALSE
	ldh [hTemp_ffa0], a
	ld a, [wStadium]
	or a
	ret z
	ldtx hl, KnockOverText
	call YesOrNoMenuWithText
	ld a, FALSE
	jr c, .got_choice ; No
	inc a ; TRUE
.got_choice
	ldh [hTemp_ffa0], a
	or a
	ret

; the computer discards the other player's
KnockOver_AISelection:
	xor a ; FALSE
	ldh [hTemp_ffa0], a
	ld a, [wStadium]
	or a
	ret z
	ldh a, [hWhoseTurn]
	ld hl, wStadiumOwner
	cp [hl]
	ret z
	ld a, TRUE
	ldh [hTemp_ffa0], a
	ret

KnockOver_DiscardEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	bank1call DiscardStadium
	farcall UpdateHPBonuses
	bank1call DrawDuelMainScene
	ldtx hl, StadiumDiscardedText
	jp DrawWideTextBox_WaitForInput

LandCrush_CoinEffect:
	ldtx de, IfTailsDiscardEnergyText
	call TossCoin
	ldh [hTemp_ffa0], a
	ret

HornRush_AIEffect:
	ld a, 60 / 2
	lb de, 0, 60
	farcall SetExpectedAIDamage
	ret

DigUnder_AI:
	farcall DigUnder_AIEffect
	jr DigUnder_NoWeaknessResistance

DigUnder_ArenaDamage:
	farcall DigUnder_ArenaDamageEffect
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret nz
DigUnder_NoWeaknessResistance:
	ld hl, wDamage + 1
	set UNAFFECTED_BY_WEAKNESS_RESISTANCE_F, [hl]
	ret

SnarlEffect:
	ldtx de, SnarlCoinText
	call TossCoin
	jr c, .heads
	farcall ParalysisEffect
	ret
.heads
	ld a, 10
	farcall SetDefiniteDamage
	ret

Snarl_AIEffect:
	ld a, 5
	lb de, 0, 10
	farcall SetExpectedAIDamage
	ret

; ---- wave 3, part 2: Team Aqua and Team Magma

Crush_AIEffect:
	call Crush_CountCoins
	ld c, a
	call ATimes10
	ld e, a ; 10 for each
	add a
	add e
	ld e, a ; 30 for each
	srl a
	ld d, 0
	farcall SetExpectedAIDamage
	ret

; output: a = Energy attached, up to 8 (that's enough to Knock Out any Pokemon)
Crush_CountCoins:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	cp 8
	ret c
	ld a, 8
	ret

Crush_MultiplierEffect:
	ld hl, 30
	call LoadTxRam3
	call Crush_CountCoins
	ldtx de, DamageCheckIfHeadsXDamageText
	call TossCoinATimes
	call ATimes10
	ld e, a
	add a
	add e
	farcall SetDefiniteDamage
	ret

PinMissile_AIEffect:
	ld a, 20
	lb de, 0, 40
	farcall SetExpectedAIDamage
	ret

PinMissile_MultiplierEffect:
	ld hl, 10
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsXDamageText
	ld a, 4
	call TossCoinATimes
	call ATimes10
	farcall SetDefiniteDamage
	ret

RoastingHeat_AIEffect:
	call RoastingHeat_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

RoastingHeat_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and BURNED
	ret z
	jp Plus20Damage

ClayCurse_DamageCountersEffect:
	ld c, 2
	jp Psymist_DamageCountersEffect.loop

; the computer doesn't use it when its deck is almost empty
MagmaSpurt_AIEffect:
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	cp DECK_SIZE - 12
	ld a, 45
	lb de, 0, 90
	jr c, .got_damage
	xor a
	ld d, a
	ld e, a
.got_damage
	farcall SetExpectedAIDamage
	ret

MagmaSpurt_MultiplierEffect:
	lb bc, 5, 0
.loop
	push bc
	call DrawCardFromDeck
	jr c, .no_cards
	push af
	call PutCardInDiscardPile
	pop af
	push af
	ldtx hl, WasDiscardedText
	bank1call DisplayCardDetailScreen
	pop af
	call GetCardIDFromDeckIndex
	cp16 FIRE_ENERGY
	jr z, .energy
	cp16 FIGHTING_ENERGY
.energy
	pop bc
	jr nz, .next
	inc c
.next
	dec b
	jr nz, .loop
	jr .done
.no_cards
	pop bc
.done
	ld a, c
	call ATimes10
	ld c, a
	add a
	add c
	farcall SetDefiniteDamage
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ret

MagmaBurn_CoinEffect:
	ldtx de, MagmaBurnCoinText
	call TossCoin
	ldh [hTemp_ffa0], a
	ret

MagmaBurn_DiscardEffect:
	call SwapTurn
	call DrawCardFromDeck
	jr c, .no_cards
	push af
	call PutCardInDiscardPile
	pop af
	ldtx hl, WasDiscardedText
	bank1call DisplayCardDetailScreen
	xor a
	ld [wDuelDisplayedScreen], a
.no_cards
	call SwapTurn
	farcall Fireworks_DiscardEffect
	ret

; the Energy card was discarded already
HotAir_SwitchEffect:
	ld a, $ff ; Torkoal stays
	ldh [hTemp_ffa0], a
	jp RapidSpin_SwitchEffect

ClayPulse_BenchDamageEffect:
	call SwapTurn
	xor a ; FALSE
	ld [wIsDamageToSelf], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
	ld e, PLAY_AREA_BENCH_1
.loop
	ld a, e
	cp c
	jr nc, .done
	push bc
	push de
	call GetCardDamageAndMaxHP
	pop de
	push de
	or a
	jr z, .next
	ld b, e
	ld de, 10
	call DealDamageToPlayAreaPokemon_RegularAnim
.next
	pop de
	pop bc
	inc e
	jr .loop
.done
	jp SwapTurn

; ---- wave 3, part 3: Trainers of Team Aqua and Team Magma

; the turn holder played a Basic Pokemon at a (PLAY_AREA_*) from the hand.
; Team Magma Hideout puts 1 damage counter on it if it isn't Team Magma's
HandleMagmaHideout::
	ld b, a
	push bc
	bank1call GetStadiumCardID
	pop bc
	cp16 TEAM_MAGMA_HIDEOUT
	ret nz
	ld a, b
	farcall IsTeamMagmaPokemon
	ret c
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	cp 10 + 1
	ret c ; none has so little HP
	sub 10
	ld [hl], a
	ldtx hl, MagmaHideoutText
	call DrawWideTextBox_WaitForInput
	ret

; carry if the turn holder's Pokemon at b (PLAY_AREA_*) is Team Aqua's (d = TRUE) or
; Team Magma's (d = FALSE). preserves all but af
IsPokemonOnTeam:
	ld a, b
	bit 0, d
	jr nz, .aqua
	farcall IsTeamMagmaPokemon
	ret
.aqua
	farcall IsTeamAquaPokemon
	ret

; same, and if it's for a Belt (e = TRUE), it must not have a Pokemon Tool either
CanHoldTeamCard:
	call IsPokemonOnTeam
	ret nc
	bit 0, e
	scf
	ret z
	push de
	ld e, b
	bank1call GetAttachedTool
	pop de
	ccf
	ret

AquaBelt_PlayAreaCheck:
	lb de, TRUE, TRUE
	jr TeamBelt_PlayAreaCheck

MagmaBelt_PlayAreaCheck:
	lb de, FALSE, TRUE
;	fallthrough

TeamBelt_PlayAreaCheck:
	push de
	call Tool_PlayAreaCheck
	pop de
	ret c
	jr TeamCard_PlayAreaCheck

AquaTechnicalMachine_PlayAreaCheck:
	lb de, TRUE, FALSE
	jr TeamCard_PlayAreaCheck

MagmaTechnicalMachine_PlayAreaCheck:
	lb de, FALSE, FALSE
;	fallthrough

; carry if there's no Pokemon that it can be attached to
TeamCard_PlayAreaCheck:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
.loop
	dec b
	call CanHoldTeamCard
	ccf
	ret nc
	ld a, b
	or a
	jr nz, .loop
	ldtx hl, NoTeamPokemonForItText
	scf
	ret

AquaBelt_PlayerSelection:
	lb de, TRUE, TRUE
	jr TeamCard_PlayerSelection

MagmaBelt_PlayerSelection:
	lb de, FALSE, TRUE
	jr TeamCard_PlayerSelection

AquaTechnicalMachine_PlayerSelection:
	lb de, TRUE, FALSE
	jr TeamCard_PlayerSelection

MagmaTechnicalMachine_PlayerSelection:
	lb de, FALSE, FALSE
;	fallthrough

TeamCard_PlayerSelection:
	push de
	ldtx hl, ChooseTeamPokemonForItText
	call DrawWideTextBox_WaitForInput
.select
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	pop de
	ret c
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hTemp_ffa0], a
	ld b, a
	call CanHoldTeamCard
	ccf
	ret nc
	push de
	ldtx hl, CantAttachToThatText
	call DrawWideTextBox_WaitForInput
	jr .select

; between turns: if either player's Active Pokemon has a Belt, evolve it with a card from
; the deck, then discard the Belt
HandleTeamBelts::
	call .handle
	call SwapTurn
	call .handle
	jp SwapTurn

.handle
	ld e, PLAY_AREA_ARENA
	bank1call GetAttachedTool
	ret nc
	push af
	call GetCardIDFromDeckIndex
	cp16 TEAM_AQUA_BELT
	jr z, .belt
	cp16 TEAM_MAGMA_BELT
	jr z, .belt
.no_belt
	pop af
	ret
.belt
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	or a
	jr z, .no_belt ; Knocked Out
	bank1call RedrawTurnDuelistsMainSceneOrDuelHUD
	ldtx hl, TeamBeltText
	call DrawWideTextBox_WaitForInput
	farcall CheckWhoChooses
	jr z, .link_opp
	jr c, .computer
	farcall WallysTraining_PlayerSelection
	jr .send
.computer
	farcall WallysTraining_AISelection
.send
	farcall SendTempList
	jr .got_card
.link_opp
	farcall RecvTempList
.got_card
	farcall WallysTraining_EvolveEffect
	pop af
	call PutCardInDiscardPile
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call RedrawTurnDuelistsMainSceneOrDuelHUD
	ret

; put a card of the turn holder that isn't in the deck (deck index a) at the bottom of it
PutCardAtBottomOfDeck:
	push af
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	dec [hl]
	ld c, a
	add DUELVARS_DECK_CARDS
	ld l, a ; the card at the top
	ld a, DECK_SIZE
	sub c
	ld c, a
	jr z, .moved
.loop
	ld a, [hl]
	dec l
	ld [hli], a
	inc l
	dec c
	jr nz, .loop
.moved
	dec l
	pop af
	ld [hl], a
	ld l, a ; DUELVARS_CARD_LOCATIONS
	ld [hl], CARD_LOCATION_DECK
	ret

; output: [hTemp_ffa0] = Energy card attached to the Defending Pokemon, or $ff if it has none
CrushingMagma_PlayerSelection:
	ldtx hl, ChooseEnergyForDeckText
;	fallthrough

; same, with the text at hl
ChooseDefendingPokemonEnergy:
	ld a, $ff
	ldh [hTemp_ffa0], a
	push hl
	call SwapTurn
	xor a ; PLAY_AREA_ARENA
	call CreateArenaOrBenchEnergyCardList
	pop hl
	jr c, .done
	call DrawWideTextBox_WaitForInput
	xor a ; PLAY_AREA_ARENA
	bank1call DisplayEnergyDiscardScreen
.loop_input
	bank1call HandleEnergyDiscardMenuInput
	jr c, .loop_input ; must choose
	ldh a, [hTempCardIndex_ff98]
	ldh [hTemp_ffa0], a
.done
	jp SwapTurn

; [hTemp_ffa0] = Energy card, or $ff
CrushingMagma_ReturnEffect:
	farcall HandleNoDamageOrEffect
	ret c
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	call SwapTurn
	call GetTurnDuelistVariable
	cp CARD_LOCATION_ARENA
	ld a, l
	call z, PutCardAtBottomOfDeck
	farcall UpdateHPBonuses
	call SwapTurn
	ret

Archie_PutOnBenchEffect:
	ldh a, [hTempList]
	cp $ff
	jr z, .shuffle
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ldh a, [hTempList]
	call Maxie_PutOnBenchEffect.in_hand
.shuffle
	farcall ShuffleCardsInDeck
	ret

; ---- when the computer plays them

AIShouldPlayAquaBelt::
	ld d, TRUE
	jr AIShouldPlayTeamBelt

AIShouldPlayMagmaBelt::
	ld d, FALSE
;	fallthrough

; carry with a = PLAY_AREA_ARENA if the Active Pokemon can hold it and the deck has its Evolution
AIShouldPlayTeamBelt:
	ld e, TRUE
	ld b, PLAY_AREA_ARENA
	call CanHoldTeamCard
	ret nc
	farcall WallysTraining_AISelection
	ldh a, [hTempList]
	cp $ff
	ld a, PLAY_AREA_ARENA
	ret z
	scf
	ret

; carry if the Active Pokemon can hold it, has 1 or 2 Energy, and the Defending Pokemon isn't
; Paralyzed (Team Aqua) or has Energy (Team Magma)
AIShouldPlayAquaTechnicalMachine::
	lb de, TRUE, FALSE
	call AICanUseTeamTechnicalMachine
	ret nc
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and CNF_SLP_PRZ
	cp PARALYZED
	ret ; nc if it's Paralyzed, because that's the highest one

AIShouldPlayMagmaTechnicalMachine::
	lb de, FALSE, FALSE
	call AICanUseTeamTechnicalMachine
	ret nc
	call SwapTurn
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	call SwapTurn
	ld a, [wTotalAttachedEnergies]
	cp 1
	ccf
	ret

AICanUseTeamTechnicalMachine:
	ld b, PLAY_AREA_ARENA
	call CanHoldTeamCard
	ret nc
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	or a
	ret z ; nc
	cp 2 + 1
	ret

; carry if it's not in play yet and the computer has at least 2 Pokemon of the team
AIShouldPlayAquaHideout::
	ld bc, TEAM_AQUA_HIDEOUT
	ld a, TRUE
	jr AIShouldPlayHideout

AIShouldPlayMagmaHideout::
	ld bc, TEAM_MAGMA_HIDEOUT
	ld a, FALSE
;	fallthrough

AIShouldPlayHideout:
	push af
	push bc
	bank1call GetStadiumCardID
	pop bc
	call CompareDEtoBC
	pop bc ; b = team
	ret z ; nc
	ld d, b
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	ld c, 0
.loop
	dec b
	call IsPokemonOnTeam
	jr nc, .next
	inc c
.next
	ld a, b
	or a
	jr nz, .loop
	ld a, c
	cp 2
	ccf
	ret

; ---- wave 4, part 1

; a = Energy attached to the Defending Pokemon
GetDefendingPokemonEnergy:
	call SwapTurn
	call GetActivePokemonEnergy
	jp SwapTurn

; a = Energy attached to the turn holder's Active Pokemon
GetActivePokemonEnergy:
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wTotalAttachedEnergies]
	ret

GrumpigPsychicBoom_AIEffect:
	call GrumpigPsychicBoom_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

GrumpigPsychicBoom_DamageBoostEffect:
	call GetDefendingPokemonEnergy
	call ATimes10
	farcall AddToDamage
	ret

MindTrip_ConfusionEffect:
	call GetDefendingPokemonEnergy
	push af
	call GetActivePokemonEnergy
	ld b, a
	pop af
	cp b
	ret nz
	farcall ConfusionEffect
	ret

FeintAttack20_DamageEffect:
	ldh a, [hTemp_ffa0]
	ld b, a
	ld de, 20
	call SwapTurn
	farcall DealDamageToPlayAreaPokemon_RegularAnim
	jp SwapTurn

FeintAttack20_AISelection:
	ld c, 20
	farcall AIChooseTarget
	ret

FeintAttack30_DamageEffect:
	ldh a, [hTemp_ffa0]
	ld b, a
	ld de, 30
	call SwapTurn
	farcall DealDamageToPlayAreaPokemon_RegularAnim
	jp SwapTurn

FeintAttack30_AISelection:
	ld c, 30
	farcall AIChooseTarget
	ret

; output: [hTemp_ffa0] = PLAY_AREA_* of the target, or $ff if tails
QuickDive_TossCoin:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ldtx de, QuickDiveCoinText
	ld a, 1
	farcall Serial_TossCoinATimes
	cp 1
	ccf
	ret

QuickDive_PlayerSelection:
	call QuickDive_TossCoin
	ret nc
	farcall FeintAttack_PlayerSelectEffect
	ret

QuickDive_AISelection:
	call QuickDive_TossCoin
	ret nc
	ld c, 50
	farcall AIChooseTarget
	ret

QuickDive_AIEffect:
	ld a, 50 / 2
	lb de, 0, 50
	farcall SetExpectedAIDamage
	ret

QuickDive_ArenaDamageEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	jr z, .tails
	ld a, 50
	farcall DamageIfArenaPokemonChosen
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	jp DigUnder_NoWeaknessResistance
.tails
	farcall SetWasUnsuccessful
	ret

QuickDive_BenchDamageEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	ld de, 50
	farcall DamageIfBenchedPokemonChosen
	ret

DarkSplash_AIEffect:
	call DarkSplash_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

; +10 for each Darkness Pokemon in play, including those with two types
DarkSplash_DamageBoostEffect:
	ld c, 0
	call .Count
	call SwapTurn
	call .Count
	call SwapTurn
	ld a, c
	call ATimes10
	farcall AddToDamage
	ret

.Count
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
.loop
	dec b
	push bc
	ld a, b
	call GetPlayAreaCardColor
	call TranslateColorToWR
	ld hl, wMultiTypeWR
	or [hl]
	and WR_DARKNESS
	pop bc
	jr z, .next
	inc c
.next
	ld a, b
	or a
	jr nz, .loop
	ret

; draw a card for each of the opponent's Basic Pokemon, up to 10 in the hand
CoralGlow_DrawEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ld b, a
	ld c, 0
.loop
	dec b
	ld a, DUELVARS_ARENA_CARD_STAGE
	add b
	call GetNonTurnDuelistVariable
	or a ; cp BASIC
	jr nz, .next
	inc c
.next
	ld a, b
	or a
	jr nz, .loop
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetTurnDuelistVariable
	ld b, a
	ld a, 10
	sub b
	ret z
	ret c
	cp c
	jr c, .got_number ; the hand is almost full
	ld a, c
.got_number
	or a
	ret z
	farcall DrawNCardsEffect
	ret

HulalaEffect:
	ldtx de, HulalaCoinText
	call TossCoin
	jr c, .heads
	farcall FoulOdorEffect
	ret
.heads
	farcall ConfusionEffect
	ret

RainbowStar_AIEffect:
	call RainbowStar_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

; +10 for each type of basic Energy
RainbowStar_DamageBoostEffect:
	call SwapTurn
	call RainbowBurn_DamageEffect
	jp SwapTurn

SwallowUp_AIEffect:
	call SwallowUp_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

SwallowUp_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	ld b, a
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp b
	ret nc
	ld a, 30
	farcall AddToDamage
	ret

; output: carry and [hTempList + 1] = TRUE if heads. [hTemp_ffa0] = $ff
LongTentacle_TossCoin:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ldtx de, LongTentacleCoinText
	ld a, 1
	farcall Serial_TossCoinATimes
	ldh [hTempList + 1], a
	cp 1
	ccf
	ret

LongTentacle_PlayerSelection:
	call LongTentacle_TossCoin
	ret c
	farcall GolduckHyperBeam_PlayerSelectEffect
	ret

LongTentacle_AISelection:
	call LongTentacle_TossCoin
	ret c
	farcall GolduckHyperBeam_AISelectEffect
	ret

LongTentacle_ConfusionEffect:
	ldh a, [hTempList + 1]
	or a
	ret z
	farcall ConfusionEffect
	ret

KarateChop_AIEffect:
	call KarateChop_DamageEffect
	farcall SetDefiniteAIDamage
	ret

KarateChop_DamageEffect:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	ld b, a
	ld a, 30
	sub b
	jr nc, .got_damage
	xor a
.got_damage
	farcall SetDefiniteDamage
	ret

; output: [hTemp_ffa0] = Energy card attached to the Defending Pokemon, or $ff
MinusEnergy_TossCoin:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ldtx de, IfHeadsReturnEnergyText
	ld a, 1
	farcall Serial_TossCoinATimes
	cp 1
	ccf
	ret

MinusEnergy_PlayerSelection:
	call MinusEnergy_TossCoin
	ret nc
	ldtx hl, ChooseEnergyToReturnText
	jp ChooseDefendingPokemonEnergy

MinusEnergy_AISelection:
	call MinusEnergy_TossCoin
	ret nc
	farcall GolduckHyperBeam_AISelectEffect
	ret

MinusEnergy_ReturnEffect:
	farcall HandleNoDamageOrEffect
	ret c
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	call SwapTurn
	call GetTurnDuelistVariable
	cp CARD_LOCATION_ARENA
	ld a, l
	call z, AddCardToHand
	call SwapTurn
	ret

SplashAbout_AIEffect:
	call SplashAbout_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

SplashAbout_DamageBoostEffect:
	call GetDefendingPokemonEnergy
	push af
	call GetActivePokemonEnergy
	ld b, a
	pop af
	cp b
	ret c
	ret z
	ld a, 10
	farcall AddToDamage
	ret

; ---- wave 4, part 2: Poke-Bodies

; damage at de (after Weakness and Resistance) to the turn holder's Pokemon at
; [wTempPlayAreaLocation_cceb], which has ID [wTempNonTurnDuelistCardID]. Toxic Gas was already checked
HandleMoreDamageReduction::
	push hl
	push bc
	push de
	ld_de_var wTempNonTurnDuelistCardID
	call .GetReduction
	pop de
	ld a, e
	sub c
	ld e, a
	ld a, d
	sbc 0
	ld d, a
	jr nc, .done
	ld de, 0
.done
	pop bc
	pop hl
	ret

; output: c = how much less damage
.GetReduction
	ld c, 10
	cp16 PINECO ; Exoskeleton
	ret z
	cp16 STARYU
	jr z, .core_guard
	ld a, [wIsDamageToSelf]
	or a
	jr nz, .none
	cp16 SQUIRTLE
	jr z, .shell_retreat
	cp16 PINSIR
	jr z, .crust
	cp16 GLALIE
	jr z, .ice_wall
.none
	ld c, 0
	ret

.core_guard
	call .GetLocation
	ld b, TYPE_ENERGY_PSYCHIC
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop_core_guard
	ld a, [hl]
	cp c
	jr nz, .next_core_guard
	ld a, l
	bank1call IsCardEnergyOfType
	ld c, 10
	ret c
	call .GetLocation
.next_core_guard
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop_core_guard
	jr .none

.shell_retreat
	ld a, [wTempPlayAreaLocation_cceb]
	ld e, a
	call GetPlayAreaCardAttachedEnergies
	ld c, 10
	ld a, [wTotalAttachedEnergies]
	or a
	ret nz
	jr .none

.crust
	ld a, DUELVARS_ARENA_CARD_STAGE
	call GetNonTurnDuelistVariable
	ld c, 30
	or a ; cp BASIC
	ret z
	jr .none

.ice_wall
	call SwapTurn
	call ActivePokemonHasSpecialEnergy
	call SwapTurn
	ld c, 40
	ret c
	jr .none

.GetLocation
	ld a, [wTempPlayAreaLocation_cceb]
	or CARD_LOCATION_PLAY_AREA
	ld c, a
	ret

; carry if the turn holder's Active Pokemon has any Special Energy card. preserves de
ActivePokemonHasSpecialEnergy:
	push de
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	ld a, l
	push hl
	call GetCardIDFromDeckIndex
	call GetCardType
	pop hl
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr c, .next
	cp TYPE_TRAINER
	jr c, .done
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	or a
.done
	pop de
	ret

; same, for damage by the turn holder's Active Pokemon, for the computer's estimates
ApplyAttackPokeBodies_DefendingPokemon::
	ldh a, [hTempPlayAreaLocation_ff9d]
	push af
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	call ApplyAttackPokeBodies
	pop af
	ldh [hTempPlayAreaLocation_ff9d], a
	ret

; before Weakness and Resistance: the turn holder's Pokemon at [hTempPlayAreaLocation_ff9d] attacks
; the Defending Pokemon. adds to the damage at de, unless it's 0. bit 15 is a flag, and is kept
ApplyAttackPokeBodies::
	ld a, d
	and $7f
	or e
	ret z
	push hl
	push bc
	push de
	ldh a, [hTempPlayAreaLocation_ff9d]
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	ld c, 10
	cp16 CRAWDAUNT_LV42 ; Power Pinchers
	jr z, .got_bonus
	ld c, 30
	cp16 MACHAMP ; Overzealous
	jr nz, .none
	push bc
	call OpponentHasPokemonExInPlay
	pop bc
	jr nc, .none
.got_bonus
	call IsToxicGasActive
	jr c, .none
	pop de
	ld a, e
	add c
	ld e, a
	ld a, d
	adc 0
	ld d, a
	jr .done
.none
	pop de
.done
	pop bc
	pop hl
	ret

; carry if there's a Pokemon-ex in the opponent's play area
OpponentHasPokemonExInPlay:
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
.loop
	ld a, [hli]
	cp $ff
	jr z, .done ; nc
	push hl
	call GetCardIDFromDeckIndex
	farcall CheckPokemonExCardID
	pop hl
	jr nc, .loop
.done
	push af
	call SwapTurn
	pop af
	ret

CallHLInEffects3:
	jp hl

; Silver Wind: 30 more damage at de to the Defending Pokemon, after Weakness and Resistance
ApplySilverWind::
	ld a, e
	or d
	ret z
	push hl
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetNonTurnDuelistVariable
	bit SUBSTATUS3_SILVER_WIND_NOW_F, [hl]
	jr z, .done
	ld hl, 30
	add hl, de
	ld e, l
	ld d, h
.done
	pop hl
	ret

SilverWindEffect:
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetNonTurnDuelistVariable
	farcall HandleNoDamageOrEffect
	ret c
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetNonTurnDuelistVariable
	set SUBSTATUS3_SILVER_WIND_F, [hl]
	ret

; the turn holder's turn ends
UpdateSilverWind:
	; the opponent's Pokemon took more damage during this turn
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetNonTurnDuelistVariable
	res SUBSTATUS3_SILVER_WIND_NOW_F, [hl]
	; the turn holder's Pokemon will take it during the next one
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetTurnDuelistVariable
	bit SUBSTATUS3_SILVER_WIND_F, [hl]
	ret z
	res SUBSTATUS3_SILVER_WIND_F, [hl]
	set SUBSTATUS3_SILVER_WIND_NOW_F, [hl]
	ret

; ---- wave 4, part 2: attacks

OpponentHasBigHand_Check:
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetNonTurnDuelistVariable
	ldtx hl, OpponentHasSmallHandText
	cp 5 + 1
	ret

BadNews_DiscardEffect:
	call SwapTurn
.loop
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetTurnDuelistVariable
	cp 5 + 1
	jr c, .done
	call DiscardRandomCardFromOwnHand
	jr .loop
.done
	jp SwapTurn

PrizeCount_AIEffect:
	call PrizeCount_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

PrizeCount_DamageBoostEffect:
	call SwapTurn
	call CountPrizes
	call SwapTurn
	ld b, a
	call CountPrizes
	cp b
	ret c
	ret z
	ld a, 20
	farcall AddToDamage
	ret

ScorchingSmoke_BurnEffect:
	farcall BurnEffect
	farcall Fireworks_CoinEffect
	ret

SynchronizedSearch_Check:
	call GetDefendingPokemonEnergy
	push af
	call GetActivePokemonEnergy
	ld b, a
	pop af
	cp b
	ldtx hl, EnergyIsNotTheSameText
	scf
	ret nz
	farcall CheckIfDeckIsEmpty
	ret

; a = 10 for each Colorless in the Retreat Cost of the opponent's Pokemon at a (PLAY_AREA_*)
BreakingImpact_GetDamage:
	ld b, a
	ldh a, [hTempPlayAreaLocation_ff9d]
	push af
	ld a, b
	ldh [hTempPlayAreaLocation_ff9d], a
	call SwapTurn
	call GetPlayAreaCardRetreatCost
	call SwapTurn
	call ATimes10
	ld b, a
	pop af
	ldh [hTempPlayAreaLocation_ff9d], a
	ld a, b
	ret

BreakingImpact_AIEffect:
	xor a ; PLAY_AREA_ARENA
	call BreakingImpact_GetDamage
	farcall SetDefiniteDamage
	farcall SetDefiniteAIDamage
	ret

; the Pokemon with the highest Retreat Cost
BreakingImpact_AISelection:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ld c, a
	ld de, 0 ; d = highest damage, e = PLAY_AREA_*
.loop
	dec c
	push bc
	push de
	ld a, c
	call BreakingImpact_GetDamage
	pop de
	pop bc
	cp d
	jr c, .next
	ld d, a
	ld e, c
.next
	ld a, c
	or a
	jr nz, .loop
	ld a, e
	ldh [hTemp_ffa0], a
	ret

BreakingImpact_ArenaDamageEffect:
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	call BreakingImpact_GetDamage
	farcall SetDefiniteDamage
	ret

BreakingImpact_BenchDamageEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	call BreakingImpact_GetDamage
	ld e, a
	ld d, 0
	farcall DamageIfBenchedPokemonChosen
	ret

PickOn_ShuffleEffect:
	call SwapTurn
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	push af
	call RemoveCardFromHand
	call ReturnCardToDeck
	pop af
	ldtx hl, WasShuffledIntoTheDeckText
	bank1call DisplayCardDetailScreen
	pop hl
	jr .loop
.done
	farcall ShuffleDeckAfterSearch
	jp SwapTurn

PowerCount_AIEffect:
	call PowerCount_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

PowerCount_DamageBoostEffect:
	call .Count
	push bc
	call SwapTurn
	call .Count
	call SwapTurn
	ld a, c ; the opponent's
	pop bc
	cp c
	ret c
	ret z
	ld a, 30
	farcall AddToDamage
	ret

; c = Energy attached to all of the turn holder's Pokemon
.Count
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	ld c, 0
.loop
	dec b
	ld e, b
	push bc
	call GetPlayAreaCardAttachedEnergies
	pop bc
	ld a, [wTotalAttachedEnergies]
	add c
	ld c, a
	ld a, b
	or a
	jr nz, .loop
	ret

DoubleMetalBall_AIEffect:
	ld a, 20
	farcall SetDefiniteDamage
	farcall SetDefiniteAIDamage
	ret

DoubleMetalBall_DamageCountersEffect:
	farcall HandleNoDamageOrEffect
	ret c
	lb bc, 0, 2
	ld e, PLAY_AREA_ARENA
	call SwapTurn
	farcall PutDamageCountersOnPokemon
	jp SwapTurn

; [hTempList] = the Benched Pokemon and the Energy card, or $ff
BackspinEffect:
	ld de, .Player
	ld hl, .Computer
	farcall ChooseForPower3
	ldh a, [hTempList]
	cp $ff
	ret z
	ldh a, [hTempList + 1]
	call PutCardInDiscardPile
	farcall Teleport_SwitchEffect
	ret

; carry if it can't be used
.Check
	ld a, $ff
	ldh [hTempList], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp 2
	ret c
	xor a ; PLAY_AREA_ARENA
	jp CreateArenaOrBenchEnergyCardList

.Player
	call .Check
	ret c
	bank1call DrawDuelMainScene
	ldtx hl, BackspinText
	call YesOrNoMenuWithText
	ret c ; No
	farcall DiscardAnyEnergy_PlayerSelection
	ldh a, [hTempList]
	cp $ff
	ret z
	push af
	farcall Teleport_PlayerSelectEffect
	pop af
	ldh [hTempList + 1], a
	ret

; if it could be Knocked Out
.Computer
	call .Check
	ret c
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	farcall CheckIfDefendingPokemonCanKnockOut
	ret nc
	farcall DiscardAnyEnergy_AISelection
	ldh a, [hTempList]
	push af
	farcall RapidSpin_AISelection
	pop af
	ldh [hTempList + 1], a
	ret

CollectFire_AttachEffect:
	call .FindFireEnergy
	ret c ; none
	ldtx de, CollectFireCoinText
	call TossCoin
	ret nc
	call .Attach
.Attach
	call .FindFireEnergy
	ret c
	call MoveDiscardPileCardToHand
	call AddCardToHand
	farcall AttachToActiveAndShow
	ret
.FindFireEnergy
	ld b, CARD_LOCATION_DISCARD_PILE
	ld de, FIRE_ENERGY
	farcall FindCardInLocation
	ret

; output: a = Fire Energy card attached to the Active Pokemon, or carry
FlamePillar_FindEnergy:
	ld b, CARD_LOCATION_ARENA
	ld de, FIRE_ENERGY
	farcall FindCardOrRainbowEnergyInLocation
	ret

; output: [hTemp_ffa0] = the opponent's Benched Pokemon, or $ff
FlamePillar_PlayerSelection:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c
	call FlamePillar_FindEnergy
	ret c
	ldtx hl, FlamePillarText
	call YesOrNoMenuWithText
	ret c ; No
	farcall GengarDarkMind_PlayerSelectEffect
	ret

; only to Knock Out a Benched Pokemon
FlamePillar_AISelection:
	ld a, $ff
	ldh [hTemp_ffa0], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c
	farcall AIFindTargetForBenchAttack
	ld b, a
	add DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	cp 30 + 1
	ret nc
	ld a, b
	ldh [hTemp_ffa0], a
	ret

FlamePillar_BenchDamageEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	call FlamePillar_FindEnergy
	ret c
	call PutCardInDiscardPile
	ld de, 30
	farcall DamageIfBenchedPokemonChosen
	ret

Kerzap_AIEffect:
	ld a, 60
	lb de, 40, 80
	farcall SetExpectedAIDamage
	ret

; output: [hTemp_ffa0] = TRUE to discard all Lightning Energy
Kerzap_DamageBoostEffect:
	ldtx de, KerzapCoinText
	call TossCoin
	ldh [hTemp_ffa0], a
	ret nc
	ld a, 40
	farcall AddToDamage
	ret

; Pokemon Tools and Technical Machines
Plunder_DiscardEffect:
	farcall HandleNoDamageOrEffect
	ret c
	call SwapTurn
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	push hl
	ld a, l
	call LoadCardDataToBuffer1_FromDeckIndex
	bank1call GetLoadedCard1TrainerKind
	pop hl
	cp TRAINER_TOOL
	jr z, .discard
	cp TRAINER_TECHNICAL_MACHINE
	jr nz, .next
.discard
	push hl
	ld a, l
	call PutCardInDiscardPile
	pop hl
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	farcall UpdateHPBonuses
	jp SwapTurn

MassDestruction_Check:
	call ActivePokemonHasSpecialEnergy
	ldtx hl, HasSpecialEnergyText
	ret

MassDestruction_AIEffect:
	ld a, 200
	farcall SetDefiniteDamage
	farcall SetDefiniteAIDamage
	ret

MassDestruction_KnockOutEffect:
	ld a, 250
	farcall SetDefiniteDamage
	farcall ElectrodeSonicboom_UnaffectedByColorEffect
	ret

MassDestruction_RecoilEffect:
	ld a, 200
	farcall DealRecoilDamageToSelf
	ret

ExtraDraw_Check:
	call OpponentHasPokemonExInPlay
	ldtx hl, NoOpponentExText
	ccf
	ret c
	farcall CheckIfDeckIsEmpty
	ret

; attach the chosen Energy cards from the deck to the Active Pokemon
AttachChosenDeckCardsEffect:
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	push af
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	pop af
	farcall AttachToActiveAndShow
	pop hl
	jr .loop
.done
	farcall ShuffleDeckAfterSearch
	ret

; [hTempList] = Evolution card, [hTempList + 1] = PLAY_AREA_*
MakeAWish_EvolveEffect:
	ldh a, [hTempList]
	cp $ff
	jr z, .done
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ld a, TRUE
	ld [wEvolvedFromDeck], a
	farcall RareCandy_EvolveEffect
	xor a
	ld [wEvolvedFromDeck], a
	farcall MetalCharge_DamageCounterEffect
.done
	farcall ShuffleDeckAfterSearch
	ret

CrossChop_AIEffect:
	ld a, 75
	lb de, 60, 90
	farcall SetExpectedAIDamage
	ret

CrossChop_DamageBoostEffect:
	ld hl, 30
	call LoadTxRam3
	ldtx de, DamageCheckIfHeadsPlusDamageText
	call TossCoin
	ret nc
	ld a, 30
	farcall AddToDamage
	ret

Chime_Check:
	call SwapTurn
	call CreateDiscardPileCardList
	jr c, .none
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .none
	push hl
	farcall SupporterFilter
	pop hl
	jr nc, .loop
	call SwapTurn
	or a
	ret
.none
	call SwapTurn
	ldtx hl, NoSupporterInDiscardText
	scf
	ret

ChimeEffect:
	ld a, TRUE
	ld [wSupporterFromDiscardPile], a
	call SupernaturalEffect
	xor a
	ld [wSupporterFromDiscardPile], a
	ret

; output: carry and [hTempList + 1] = the Benched Pokemon with the most damage, if it's at least 20
Fruition_AIFindPokemon::
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	lb de, 0, PLAY_AREA_ARENA ; d = damage
.loop
	dec b
	jr z, .done
	push de
	push bc
	ld e, b
	call GetCardDamageAndMaxHP
	pop bc
	pop de
	cp d
	jr c, .loop
	ld d, a
	ld e, b
	jr .loop
.done
	ld a, e
	ldh [hTempList + 1], a
	ld a, d
	cp 20
	ccf
	ret

; [hTempList] = Energy card, [hTempList + 1] = PLAY_AREA_*
FruitionEffect:
	ldh a, [hTempList]
	cp $ff
	ret z
	call AddCardToHand
	ldh a, [hTempList + 1]
	ld e, a
	ldh a, [hTempList]
	call PutHandCardInPlayArea
	ldh a, [hTempList + 1]
	ld e, a
	call GetCardDamageAndMaxHP
	cp 40
	jr c, .got_amount
	ld a, 40
.got_amount
	ld c, a
	ldh a, [hTempList + 1]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add c
	ld [hl], a
	farcall UpdateHPBonuses
	ldh a, [hTempList + 1]
	farcall DrawPlayAreaScreenToShowChanges
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ret

HeavyBlizzardEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	cp 2
	ret c
	ldtx de, HeavyBlizzardCoinText
	call TossCoin
	ret nc
	call SwapTurn
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_BENCH_1
.loop
	push de
	lb bc, 0, 1
	farcall PutDamageCountersOnPokemon
	pop de
	inc e
	ld a, e
	cp d
	jr c, .loop
	jp SwapTurn

LovingDraw_Check:
	farcall CheckIfDeckIsEmpty
	ret c
	call LovingDraw_GetNumber
	ldtx hl, HandIsBigEnoughText
	cp 1
	ret

; a = how many cards to draw
LovingDraw_GetNumber:
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetTurnDuelistVariable
	ld b, a
	ld a, DUELVARS_NUMBER_OF_CARDS_IN_HAND
	call GetNonTurnDuelistVariable
	sub b
	ret nc
	xor a
	ret

LovingDraw_DrawEffect:
	call LovingDraw_GetNumber
	or a
	ret z
	farcall DrawNCardsEffect
	ret

SweetTemptation_SwitchEffect:
	farcall MetalHook_SwitchEffect
	ld a, 10
	farcall SetDefiniteDamage
	ret

; ---- wave 4, part 3: Poke-Bodies, Tools and Ancient Tomb

; carry if the turn holder's Pokemon in deck index a has a Poke-Power or Poke-Body
HasPokePowerOrBody:
	call LoadCardDataToBuffer1_FromDeckIndex
	ld a, [wLoadedCard1Type]
	cp TYPE_ENERGY
	ccf
	jr c, .no ; Fossil
	ld c, NUM_ATTACK_SLOTS
.loop
	dec c
	ld a, c
	call GetLoadedCard1AttackSlot
	ld de, CARD_DATA_ATTACK1_NAME - CARD_DATA_ATTACK1_ENERGY_COST
	add hl, de
	ld a, [hli]
	or [hl]
	jr z, .next
	ld de, CARD_DATA_ATTACK1_CATEGORY - CARD_DATA_ATTACK1_NAME - 1
	add hl, de
	ld a, [hl]
	cp POKEMON_POWER
	scf
	ret z
.next
	ld a, c
	or a
	jr nz, .loop
.no
	or a
	ret

; carry if the attacker, with ID [wTempTurnDuelistCardID], is an Evolved Pokemon or an ex.
; the turn holder is the one being attacked
IsAttackerEvolvedOrEx:
	ld_de_var wTempTurnDuelistCardID
	farcall CheckPokemonExCardID
	ret c
	push de
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	pop bc
	call CompareDEtoBC
	jr nz, .benched
	ld a, DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	jr .got_stage
.benched
; the computer estimates the damage of a Benched Pokemon
	ld e, c
	ld d, b
	call LoadCardDataToBuffer1_FromCardID
	ld a, [wLoadedCard1Stage]
.got_stage
	call SwapTurn
	or a ; cp BASIC
	ret z
	scf
	ret

; carry if damage by an attack to the turn holder's Pokemon at [wTempPlayAreaLocation_cceb] is
; prevented because it's on the Bench. Toxic Gas was already checked
IsBenchDamagePrevented:
	ld a, [wTempPlayAreaLocation_cceb]
	or a ; cp PLAY_AREA_ARENA
	ret z
	; Rhydon's Power Diffusion: from both players' attacks
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 RHYDON
	scf
	ret z
	; Whiscash's Submerge: from the opponent's
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	ld_de_var wTempNonTurnDuelistCardID
	cp16 WHISCASH
	scf
	ret z
	or a
	ret

; carry if the turn holder's Active Pokemon has ID de, or the other player's does. preserves de
IsActiveInAnyPlayArea:
	call .Check
	ret c
	call SwapTurn
	call .Check
	jp SwapTurn
.Check
	push de
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	pop bc
	push bc
	call GetCardIDFromDeckIndex
	call CompareDEtoBC
	pop de
	scf
	ret z
	or a
	ret

; Claydol's Primal Pull: Evolved Pokemon pay 1 Colorless more for their attacks.
; input: b = Colorless Energy to pay, h = deck index of the turn holder's Pokemon. preserves de and c
AddExtraAttackCost::
	ld a, h
	call GetTurnDuelistVariable
	and $f
	jr AddExtraAttackCost_GotLocation

; same, for the Pokemon at [hTempPlayAreaLocation_ff9d]. preserves de, hl and c
AddExtraAttackCost_PlayArea::
	ldh a, [hTempPlayAreaLocation_ff9d]
AddExtraAttackCost_GotLocation:
	push hl
	push de
	push bc
	add DUELVARS_ARENA_CARD_STAGE
	call GetTurnDuelistVariable
	or a ; cp BASIC
	jr z, .done
	call IsToxicGasActive
	jr c, .done
	ld de, CLAYDOL_LV36
	call IsActiveInAnyPlayArea
	jr nc, .done
	pop bc
	inc b
	push bc
.done
	pop bc
	pop de
	pop hl
	ret

; carry if Relicanth's Deep Sleep works now. preserves de and hl
IsDeepSleepActive::
	push hl
	push de
	call IsToxicGasActive
	ccf
	jr nc, .done
	ld de, RELICANTH
	call IsActiveInAnyPlayArea
.done
	pop de
	pop hl
	ret

; carry if the turn holder's Active Pokemon can retreat while Asleep or Paralyzed.
; preserves all registers but the flags
HasFastFeet::
	push bc
	ld b, a
	push hl
	push de
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	cp16 DODRIO
	jr z, .dodrio
	or a
	jr .done
.dodrio
	call IsToxicGasActive
	ccf
.done
	pop de
	pop hl
	ld a, b
	pop bc
	ret

; carry if the turn holder's Pokemon at [hTempPlayAreaLocation_ff9d] has a Balloon Berry.
; preserves all registers but the flags
HasBalloonBerry:
	push bc
	push de
	ld c, a
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld b, a
	ld de, BALLOON_BERRY
	push bc
	bank1call HasCardAttached
	pop bc
	ld a, c
	pop de
	pop bc
	ret

; the turn holder's Active Pokemon retreats: that uses up its Balloon Berry
UseBalloonBerry::
	ld b, PLAY_AREA_ARENA
	ld de, BALLOON_BERRY
	bank1call HasCardAttached
	ret nc
	jp PutCardInDiscardPile

; Buffer Piece: 20 less damage at de from an opponent's attack to the turn holder's Pokemon
; at location b (CARD_LOCATION_*). the caller handles negative results
ApplyBufferPiece::
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	push hl
	push de
	push bc
	ld a, b
	and $f
	ld b, a
	ld de, BUFFER_PIECE
	bank1call HasCardAttached
	pop bc
	pop de
	jr nc, .done
	ld hl, -20
	add hl, de
	ld e, l
	ld d, h
.done
	pop hl
	ret

; the turn holder's turn ends: Buffer Pieces of the other player are used up
DiscardBufferPieces:
	call SwapTurn
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	bit CARD_LOCATION_PLAY_AREA_F, [hl]
	jr z, .next
	ld a, l
	call GetCardIDFromDeckIndex
	cp16 BUFFER_PIECE
	jr nz, .next
	push hl
	ld a, l
	call PutCardInDiscardPile
	pop hl
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	jp SwapTurn

; carry if Ancient Tomb removes the Weakness of the turn holder's Active Pokemon. preserves bc and de
IsWeaknessIgnored::
	push bc
	push de
	bank1call GetStadiumCardID
	cp16 ANCIENT_TOMB
	jr nz, .no
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	farcall CheckPokemonExCardID
	jr c, .no
	xor a ; PLAY_AREA_ARENA
	farcall IsTeamMagmaPokemon
	jr c, .no
	xor a ; PLAY_AREA_ARENA
	farcall IsTeamAquaPokemon
	jr c, .no
	scf
	jr .done
.no
	or a
.done
	pop de
	pop bc
	ret

; ---- wave 4, part 3: attacks and Powers

CheerOn_Check:
	call CheerOn_Count
	ldtx hl, NoDamagedPokemonText
	cp 1
	ret

; a = how many of the turn holder's Pokemon have damage counters
CheerOn_Count::
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	ld c, 0
.loop
	dec b
	push bc
	ld e, b
	call GetCardDamageAndMaxHP
	pop bc
	or a
	jr z, .next
	inc c
.next
	ld a, b
	or a
	jr nz, .loop
	ld a, c
	ret

CheerOnEffect:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
.loop
	dec b
	push bc
	ld e, b
	call GetCardDamageAndMaxHP
	pop bc
	or a
	jr z, .next
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	add 10
	ld [hl], a
.next
	ld a, b
	or a
	jr nz, .loop
	xor a ; PLAY_AREA_ARENA
	farcall DrawPlayAreaScreenToShowChanges
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ret

; a = damage to the opponent's Pokemon at a (PLAY_AREA_*)
SpecialCircuit_GetDamage:
	call SwapTurn
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call HasPokePowerOrBody
	call SwapTurn
	ld a, 20
	ret nc
	add a ; 40
	ret

SpecialCircuit_AIEffect:
	xor a ; PLAY_AREA_ARENA
	call SpecialCircuit_GetDamage
	farcall SetDefiniteDamage
	farcall SetDefiniteAIDamage
	ret

SpecialCircuit_ArenaDamageEffect:
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	call SpecialCircuit_GetDamage
	farcall SetDefiniteDamage
	ret

SpecialCircuit_BenchDamageEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	call SpecialCircuit_GetDamage
	ld e, a
	ld d, 0
	farcall DamageIfBenchedPokemonChosen
	ret

; a Pokemon that this Knocks Out, or else the one that takes the most damage
SpecialCircuit_AISelection:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ld c, a
	ld de, 0 ; d = best score, e = PLAY_AREA_*
.loop
	dec c
	push bc
	push de
	ld a, c
	call SpecialCircuit_GetDamage
	pop de
	pop bc
	ld b, a
	ld a, c
	add DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	dec a
	cp b
	ld a, b
	jr nc, .got_score
	add 100 ; Knocks it Out
.got_score
	cp d
	jr c, .next
	ld d, a
	ld e, c
.next
	ld a, c
	or a
	jr nz, .loop
	ld a, e
	ldh [hTemp_ffa0], a
	ret

; a = damage to the opponent's Pokemon at a (PLAY_AREA_*)
ExtraCircuit_GetDamage:
	call SwapTurn
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	farcall CheckPokemonExCardID
	call SwapTurn
	ld a, 20
	ret nc
	add a ; 40
	ret

ExtraCircuit_AIEffect:
	xor a ; PLAY_AREA_ARENA
	call ExtraCircuit_GetDamage
	farcall SetDefiniteDamage
	farcall SetDefiniteAIDamage
	ret

ExtraCircuit_ArenaDamageEffect:
	ldh a, [hTemp_ffa0]
	or a ; cp PLAY_AREA_ARENA
	ret nz
	call ExtraCircuit_GetDamage
	farcall SetDefiniteDamage
	ret

ExtraCircuit_BenchDamageEffect:
	ldh a, [hTemp_ffa0]
	or a
	ret z
	call ExtraCircuit_GetDamage
	ld e, a
	ld d, 0
	farcall DamageIfBenchedPokemonChosen
	ret

; a Pokemon that this Knocks Out, or else the one that takes the most damage
ExtraCircuit_AISelection:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetNonTurnDuelistVariable
	ld c, a
	ld de, 0 ; d = best score, e = PLAY_AREA_*
.loop
	dec c
	push bc
	push de
	ld a, c
	call ExtraCircuit_GetDamage
	pop de
	pop bc
	ld b, a
	ld a, c
	add DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	dec a
	cp b
	ld a, b
	jr nc, .got_score
	add 100 ; Knocks it Out
.got_score
	cp d
	jr c, .next
	ld d, a
	ld e, c
.next
	ld a, c
	or a
	jr nz, .loop
	ld a, e
	ldh [hTemp_ffa0], a
	ret

; a = damage counters: 1, and 1 for each of its own
DamageCurse_GetCounters:
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	ld c, 1
.loop
	sub 10
	jr c, .done
	inc c
	jr .loop
.done
	ld a, c
	ret

DamageCurse_AIEffect:
	call DamageCurse_GetCounters
	call ATimes10
	farcall SetDefiniteDamage
	farcall SetDefiniteAIDamage
	ret

DamageCurse_DamageCountersEffect:
	farcall HandleNoDamageOrEffect
	ret c
	call DamageCurse_GetCounters
	ld c, a
	ld b, 0
	ld e, PLAY_AREA_ARENA
	call SwapTurn
	farcall PutDamageCountersOnPokemon
	jp SwapTurn

LooseShellEffect:
	ld a, [wEvolvedFromDeck]
	or a
	ret nz ; only from the hand
	farcall CheckDeckAndBenchSpace
	ret c
	farcall LooseShell_ChooseCard
	call PutChosenCardsOnBenchEffect
	farcall FinishPower
	ret

; [hTempList] = the Benched Pokemon or $ff, then the Grass Energy cards that move there
QuickTouchEffect:
	ld de, .Player
	ld hl, .Computer
	farcall ChooseForPower3
	ldh a, [hTempList]
	cp $ff
	ret z
	ld hl, hTempList + 1
	ld de, wDuelTempList
.copy
	ld a, [hli]
	ld [de], a
	inc de
	inc a ; cp $ff
	jr nz, .copy
	farcall Teleport_SwitchEffect
	ld hl, wDuelTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	call AddCardToHand
	ld e, PLAY_AREA_ARENA
	call PutHandCardInPlayArea
	pop hl
	jr .loop
.done
	farcall UpdateHPBonuses
	ret

; carry if there's no Bench
.Check
	ld a, $ff
	ldh [hTempList], a
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	cp 2
	ret

.Player
	call .Check
	ret c
	bank1call DrawDuelMainScene
	ldtx hl, QuickTouchText
	call YesOrNoMenuWithText
	ret c ; No
	farcall Teleport_PlayerSelectEffect
	ldh a, [hTempList]
	push af
	farcall QuickTouch_ChooseEnergy
	jr .combine

.Computer
	call .Check
	ret c
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	farcall CheckIfDefendingPokemonCanKnockOut
	ret nc
	call RapidSpin_AISelection
	ldh a, [hTempList]
	push af
	farcall QuickTouch_AIChooseEnergy
.combine
; move the list of Energy cards up by one
	ld hl, hTempList + 6
	ld de, hTempList + 7
	ld c, 7
.move
	ld a, [hld]
	ld [de], a
	dec de
	dec c
	jr nz, .move
	pop af
	ldh [hTempList], a
	ret

MuddyEye_AIEffect:
	call MuddyEye_DamageEffect
	farcall SetDefiniteAIDamage
	ret

MuddyEye_DamageEffect:
	call .Count
	push bc
	call SwapTurn
	call .Count
	call SwapTurn
	ld a, c
	pop bc
	add c
	call ATimes10
	farcall SetDefiniteDamage
	ret

; c = basic Energy cards attached to the turn holder's Active Pokemon
.Count
	ld c, 0
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp CARD_LOCATION_ARENA
	jr nz, .next
	ld a, l
	push hl
	call GetCardIDFromDeckIndex
	call GetCardType
	pop hl
	cp TYPE_ENERGY
	jr c, .next
	cp TYPE_ENERGY_FIRST_SPECIAL
	jr nc, .next
	inc c
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	ret

TemperamentalWeather_Check:
	farcall OncePerTurnPower_Check
	ret c
	ld a, [wUsedTemperamentalWeather]
	or a
	ldtx hl, OnlyOneWeatherText
	scf
	ret nz
	farcall CheckIfDeckIsEmpty
	ret

TemperamentalWeatherEffect:
	farcall SetPowerUsed
	ld a, TRUE
	ld [wUsedTemperamentalWeather], a
	ldh a, [hTemp_ffa0]
	ld [wCastformLocation], a
	farcall TemperamentalWeather_ChooseCard
	ldh a, [hTempList]
	cp $ff
	jr z, .done
	push af
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ld a, [wCastformLocation]
	ld e, a
	pop af
	push af
	call PutHandCardInPlayArea
	ld a, [wCastformLocation]
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	ld b, [hl] ; the old one
	pop af
	ld [hl], a
	push bc
	call LoadCardDataToBuffer1_FromDeckIndex
	pop bc
	push bc
	ld a, b
	call LoadCardDataToBuffer2_FromDeckIndex
	; it has as many damage counters as before
	ld a, [wCastformLocation]
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	ld a, [wLoadedCard2HP]
	ld c, a
	ld a, [wLoadedCard1HP]
	sub c
	add [hl]
	ld [hl], a
	pop bc
	ld a, b
	call ReturnCardToDeck
	call LoadArenaCardIDs
	farcall UpdateHPBonuses
	ldh a, [hTempList]
	ldtx hl, PokemonEvolvedIntoWeatherText
	bank1call DisplayCardDetailScreen
.done
	farcall ShuffleDeckAfterSearch
	farcall FinishPower
	ret

; the kind of Castform that fits the Energy on the one at c (PLAY_AREA_*).
; output: carry and a = its deck index, if it's in the deck
TemperamentalWeather_AIFindCard::
	ld a, c
	or CARD_LOCATION_PLAY_AREA
	ld e, a
	ld b, TYPE_ENERGY_FIRE
	call .HasEnergy
	ld de, SUNNY_CASTFORM
	jr c, .got_kind
	ld a, c
	or CARD_LOCATION_PLAY_AREA
	ld e, a
	ld b, TYPE_ENERGY_WATER
	call .HasEnergy
	ret nc
	ld de, SNOW_CLOUD_CASTFORM
.got_kind
	push de
	ld a, c
	add DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	pop bc
	call CompareDEtoBC
	jr z, .no ; it already is
	ld e, c
	ld d, b
	ld b, CARD_LOCATION_DECK
	farcall FindCardInLocation
	ccf
	ret
.no
	or a
	ret

; carry if Energy of type b is attached at location e. preserves c
.HasEnergy
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	ld a, [hl]
	cp e
	jr nz, .next
	push hl
	push de
	push bc
	ld a, l
	bank1call IsCardEnergyOfType
	pop bc
	pop de
	pop hl
	ret c
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	or a
	ret

Forecast_PlayStadiumEffect:
	ldh a, [hTempList]
	cp $ff
	jr z, .done
	push af
	call SearchCardInDeckAndAddToHand
	call AddCardToHand
	ldh a, [hTempCardIndex_ff9f]
	ld b, a
	pop af
	push bc
	ldh [hTempCardIndex_ff9f], a
	ldtx hl, StadiumPlayedText
	bank1call DisplayCardDetailScreen
	bank1call PutPlayedTrainerAway
	pop bc
	ld a, b
	ldh [hTempCardIndex_ff9f], a
	farcall UpdateHPBonuses
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
.done
	farcall ShuffleDeckAfterSearch
	ret

ExtraBall_AIEffect:
	call ExtraBall_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

ExtraBall_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	call SwapTurn
	call GetCardIDFromDeckIndex
	call SwapTurn
	farcall CheckPokemonExCardID
	ret nc
	ld a, 20
	farcall AddToDamage
	ret

ScatteredShowerEffect:
	farcall ShuffleHandIntoDeck
	ld a, 5
	farcall DrawNCardsEffect
	ret

RainyDayBluesEffect:
	bank1call GetStadiumCardID
	cp16 LOW_PRESSURE_SYSTEM
	ret nz
	farcall ConfusionEffect
	ret

FlurriesEffect:
	ldtx de, FlurriesCoinText
	call TossCoin
	jr nc, .tails
	farcall ParalysisEffect
	ret
.tails
	farcall SleepEffect
	ret

WhiteSnow_AIEffect:
	call WhiteSnow_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

WhiteSnow_DamageBoostEffect:
	bank1call GetStadiumCardID
	cp16 MAGNETIC_STORM
	ret nz
	ld a, 20
	farcall AddToDamage
	ret

SunburnEffect:
	bank1call GetStadiumCardID
	cp16 HIGH_PRESSURE_SYSTEM
	ret nz
	farcall BurnEffect
	ret

DodrioSlashingStrike_CoinEffect:
	ldtx de, DodrioCoinText
	call TossCoin
	ret c
	farcall StockpileEffect
	ret

HyperTail_AIEffect:
	call HyperTail_DamageBoostEffect
	farcall SetDefiniteAIDamage
	ret

HyperTail_DamageBoostEffect:
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	call SwapTurn
	call HasPokePowerOrBody
	call SwapTurn
	ret nc
	ld a, 20
	farcall AddToDamage
	ret

; ---- wave 4, part 3: Trainers

; carry if the opponent has no Trainer cards in play (a Fossil is a Pokemon there)
IceGenerator_Check::
	ld a, [wStadium]
	or a
	jr z, .no_stadium
	ldh a, [hWhoseTurn]
	ld hl, wStadiumOwner
	cp [hl]
	jr z, .no_stadium
	or a
	ret
.no_stadium
	call SwapTurn
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	call IsAttachedTrainer
	jr c, .found
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	call SwapTurn
	ldtx hl, NoTrainersToDiscardText
	scf
	ret
.found
	call SwapTurn
	or a
	ret

; carry if the turn holder's card at hl (DUELVARS_CARD_LOCATIONS) is a Trainer attached to
; a Pokemon. preserves hl
IsAttachedTrainer:
	ld a, [hl]
	and CARD_LOCATION_PLAY_AREA
	ret z
	push hl
	ld a, l
	call LoadCardDataToBuffer1_FromDeckIndex
	bank1call GetLoadedCard1TrainerKind
	pop hl
	cp TRAINER_TOOL
	scf
	ret z
	cp TRAINER_TECHNICAL_MACHINE
	scf
	ret z
	or a
	ret

IceGeneratorEffect:
	call SwapTurn
	ld a, DUELVARS_CARD_LOCATIONS
	call GetTurnDuelistVariable
.loop
	call IsAttachedTrainer
	jr nc, .next
	push hl
	ld a, l
	call PutCardInDiscardPile
	pop hl
.next
	inc l
	ld a, l
	cp DECK_SIZE
	jr c, .loop
	call SwapTurn
	ldh a, [hWhoseTurn]
	ld hl, wStadiumOwner
	cp [hl]
	jr z, .protect
	bank1call DiscardStadium
.protect
	farcall UpdateHPBonuses
	ld a, SUBSTATUS1_BARRIER
	farcall ApplySubstatus1ToAttackingCard
	ret

; carry if the Defending Pokemon has no Power or Body, or no other Pokemon has basic Energy
SteelGenerator_Check:
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call HasPokePowerOrBody
	jr nc, .no
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld c, a
.loop
	dec c
	jr z, .no
	ld a, c
	push bc
	farcall HasBasicEnergyAttached
	pop bc
	jr nc, .loop
	call SwapTurn
	or a
	ret
.no
	call SwapTurn
	ldtx hl, CantUseSteelGeneratorText
	scf
	ret

SteelGeneratorEffect:
	call SwapTurn
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	call AddCardToHand
	ld e, PLAY_AREA_ARENA
	call PutHandCardInPlayArea
	pop hl
	jr .loop
.done
	farcall UpdateHPBonuses
	call SwapTurn
	xor a
	ld [wDuelDisplayedScreen], a
	bank1call DrawDuelMainScene
	ret

; [hTempList] = 1 card for the hand, or 3 for the deck
EnergyRecycleSystemEffect:
	ldh a, [hTempList + 1]
	cp $ff
	jp z, EnergyRestore_AddToHandEffect
	ld hl, hTempList
.loop
	ld a, [hli]
	cp $ff
	jr z, .done
	push hl
	call MoveDiscardPileCardToHand
	call ReturnCardToDeck
	pop hl
	jr .loop
.done
	ldtx hl, EnergyGoesToDeckText
	call DrawWideTextBox_WaitForInput
	farcall ShuffleDeckAfterSearch
	ret

; carry if Life Herb can't do anything for the Pokemon at e (PLAY_AREA_*). preserves bc and de
LifeHerb_CheckPokemon::
	push bc
	push de
	ld a, DUELVARS_ARENA_CARD
	add e
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	farcall CheckPokemonExCardID
	pop de
	push de
	jr c, .done
	call GetCardDamageAndMaxHP
	pop de
	push de
	or a
	jr nz, .done ; nc
	ld a, e
	or a ; cp PLAY_AREA_ARENA
	scf
	jr nz, .done
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	cp 1
.done
	pop de
	pop bc
	ret

LifeHerb_Check:
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	ld e, PLAY_AREA_ARENA
.loop
	call LifeHerb_CheckPokemon
	ret nc
	inc e
	dec d
	jr nz, .loop
	ldtx hl, NobodyToHealText
	scf
	ret

; [hTemp_ffa0] = the Pokemon, or $ff if tails
LifeHerb_PlayerSelection:
	ldtx de, LifeHerbCoinText
	ld a, 1
	farcall Serial_TossCoinATimes
	or a
	ld a, $ff
	jr z, .got_pokemon
	ldtx hl, ChooseLifeHerbText
	call DrawWideTextBox_WaitForInput
.select
	bank1call HasAlivePokemonInPlayArea
	bank1call OpenPlayAreaScreenForSelection
	jr c, .select ; must choose
	ldh a, [hTempPlayAreaLocation_ff9d]
	ld e, a
	call LifeHerb_CheckPokemon
	jr c, .select
	ldh a, [hTempPlayAreaLocation_ff9d]
.got_pokemon
	ldh [hTemp_ffa0], a
	or a
	ret

LifeHerbEffect:
	ldh a, [hTemp_ffa0]
	cp $ff
	ret z
	or a ; cp PLAY_AREA_ARENA
	jr nz, .heal
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	ld [hl], NO_STATUS
	bank1call DrawDuelHUDs
.heal
	ldh a, [hTemp_ffa0]
	ldh [hTempPlayAreaLocation_ff9d], a
	ld e, a
	call GetCardDamageAndMaxHP
	or a
	ret z
	cp 60
	jr c, .got_amount
	ld a, 60
.got_amount
	farcall HealPlayAreaCardHP
	ret

; the computer heals its Active Pokemon, or the one with the most damage.
; output: carry and a = PLAY_AREA_*
LifeHerb_AIFindPokemon::
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	ld de, 30 ; d = PLAY_AREA_*, e = damage
.loop
	dec b
	push de
	ld e, b
	call LifeHerb_CheckPokemon
	pop de
	jr c, .next
	push de
	push bc
	ld e, b
	call GetCardDamageAndMaxHP
	pop bc
	pop de
	cp e
	jr c, .next
	ld e, a
	ld d, b
	inc d
.next
	ld a, b
	or a
	jr nz, .loop
	ld a, d
	or a
	jr z, .check_status
	dec a
	scf
	ret
.check_status
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	or a
	ret z
	ld e, PLAY_AREA_ARENA
	call LifeHerb_CheckPokemon
	ld a, PLAY_AREA_ARENA
	ccf
	ret
