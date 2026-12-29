; doubles the damage at de if swords dance or focus energy was used
; in the last turn by the turn holder's arena Pokemon
HandleDoubleDamageSubstatus::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetTurnDuelistVariable
	bit SUBSTATUS3_THIS_TURN_DOUBLE_DAMAGE_F, [hl]
	call nz, .double_damage_at_de
	bank1call ApplyDamageModifiersBeforeWR
	ret
.double_damage_at_de
	ld a, e
	or d
	ret z
	sla e
	rl d
	ret

; check if the attacking card (non-turn holder's arena card) has any substatus that
; reduces the damage dealt this turn (SUBSTATUS2).
; check if the defending card (turn holder's arena card) has any substatus that
; reduces the damage dealt to it this turn (SUBSTATUS1 or Pkmn Powers).
; damage is given in de as input and the possibly updated damage is also returned in de.
HandleDamageReduction::
	call HandleDamageReductionExceptSubstatus2
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetNonTurnDuelistVariable
	or a
	ret z
	cp SUBSTATUS2_REDUCE_BY_20
	jr z, .reduce_damage_by_20
	cp SUBSTATUS2_POUNCE
	jr z, .reduce_damage_by_10
	cp SUBSTATUS2_GROWL
	jr z, .reduce_damage_by_10
	ret
.reduce_damage_by_20
	ld hl, -20
	add hl, de
	ld e, l
	ld d, h
	ret
.reduce_damage_by_10
	ld hl, -10
	add hl, de
	ld e, l
	ld d, h
	ret

; check if the defending card (turn holder's arena card) has any substatus that
; reduces the damage dealt to it this turn. (SUBSTATUS1 or Pkmn Powers)
; damage is given in de as input and the possibly updated damage is also returned in de.
HandleDamageReductionExceptSubstatus2::
	call IsDamagePrevented
	jp nz, .no_damage
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS1
	call GetTurnDuelistVariable
	or a
	jr z, .not_affected_by_substatus1

	cp SUBSTATUS1_NO_DAMAGE_STIFFEN
	jp z, .no_damage
	cp SUBSTATUS1_NO_DAMAGE_WITHDRAW
	jp z, .no_damage
	cp SUBSTATUS1_NO_DAMAGE_HIDE_IN_SHELL
	jp z, .no_damage
	cp SUBSTATUS1_NO_DAMAGE_SCRUNCH
	jp z, .no_damage
	cp SUBSTATUS1_REDUCE_BY_10
	jp z, .reduce_damage_by_10
	cp SUBSTATUS1_REDUCE_BY_20
	jp z, .reduce_damage_by_20
	cp SUBSTATUS1_PREVENT_LESS_THAN_40
	jp z, .prevent_less_than_40_damage
	cp SUBSTATUS1_HALVE_DAMAGE
	jp z, .halve_damage

.not_affected_by_substatus1
	xor a ; PLAY_AREA_ARENA
	ld [wTempPlayAreaLocation_cceb], a
	call IsToxicGasActive
	ret c
.pkmn_power
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	ret z
	push de
	ld_de_var wTempNonTurnDuelistCardID
	ld hl, .exoskeleton
	cp16_small KABUTO
	jr z, .got_power
	ld hl, .glowing_screen
	cp16_small ILLUMISE
	jr z, .got_power
	ld hl, .minus_10
	cp16_small CLAMPERL ; Exoskeleton
	jr z, .got_power
	ld hl, .energy_guard
	cp16 SHELGON_LV34
	jr z, .got_power
	ld hl, .minus_10
	cp16 REGISTEEL_EX ; Exoskeleton
	jr z, .got_power
	pop de
	farcall HandleMoreDamageReduction
	ret
.got_power
	pop de
	jp hl

.energy_guard
	farcall CheckEnergyGuard
	ret nc
.minus_10
	ld hl, -10
	jr .subtract_damage

; -20 after Weakness and Resistance
.exoskeleton
	ld hl, -20
	jr .subtract_damage

; -30 against attacks from Fighting and Darkness Pokemon while a Volbeat is in play
.glowing_screen
	call SwapTurn
	call GetArenaCardColor
	call SwapTurn
	call TranslateColorToWR
	and WR_FIGHTING | WR_DARKNESS
	ret z
	push de
	ld de, VOLBEAT
	call CountPokemonWithIDInBothPlayAreas
	pop de
	ret nc
	ld hl, -30
.subtract_damage
	add hl, de
	ld e, l
	ld d, h
	ret c
	ld de, 0 ; less than 30 damage
	ret

.no_damage
	ld de, 0
	ret

.reduce_damage_by_10
	ld hl, -10
	add hl, de
	ld e, l
	ld d, h
	ret

.reduce_damage_by_20
	ld hl, -20
	add hl, de
	ld e, l
	ld d, h
	ret

.prevent_less_than_40_damage
	ld bc, 40
	call CompareDEtoBC
	ret nc
	ld de, 0
	ret

.halve_damage
	sla d ; bug, should be sra d
	rr e
	bit 0, e
	ret z
	ld hl, -5
	add hl, de
	ld e, l
	ld d, h
	ret

; check for Invisible Wall, Kabuto Armor, NShield, or Transparency, in order to
; possibly reduce or make zero the damage at de.
HandleDamageReductionOrNoDamageFromPkmnPowerEffects::
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	ret z
	call IsToxicGasActive
	ret c
	ld a, [wTempPlayAreaLocation_cceb]
	or a
	call nz, HandleDamageReductionExceptSubstatus2.pkmn_power
	push de ; push damage from call above, which handles Invisible Wall and Kabuto Armor
	farcall HandlePlayAreaNoDamage
	call nc, HandleTransparency
	pop de ; restore damage
	ret nc
	; if carry was set due to NShield or Transparency, damage is 0
	ld de, 0
	ret

; when a Pokemon with Strikes Back or similar is damaged, the attacking
; Pokemon (turn holder's arena Pokemon) takes damage. see GetStrikeBackDamage.
; ignore if damage taken at de is 0.
; used to bounce back a damaging attack.
HandleStrikesBack_AgainstDamagingAttack::
	ld a, e
	or d
	ret z
	ld a, [wIsDamageToSelf]
	or a
	ret nz
	farcall GetStrikeBackDamage_PlayArea
	or a
	ret z
	call IsToxicGasActive
	ret c
	ld a, [wLoadedAttackCategory] ; category of attack used
	cp POKEMON_POWER
	ret z
	push hl
	push de
	; subtract 10 HP from attacking Pokemon (turn holder's arena Pokemon)
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call LoadCardDataToBuffer2_FromDeckIndex
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	push af
	push hl
	ld a, [wStrikeBackDamage]
	ld e, a
	ld d, 0
	push de
	call SubtractHP
	ld_var_var wTempNonTurnDuelistCardID, wLoadedCard2ID
	pop hl
	call LoadTxRam3
	ld hl, wLoadedCard2Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2
	ldtx hl, ReceivesDamageDueToStrikesBackText
	call DrawWideTextBox_WaitForInput
	pop hl
	pop af
	or a
	jr z, .not_knocked_out
	xor a ; PLAY_AREA_ARENA
	call PrintPlayAreaCardKnockedOutIfNoHP
.not_knocked_out
	call SwapTurn
	pop de
	pop hl
	ret

; return carry if NShield or Transparency activate (if MEW_LV8 or HAUNTER_LV17 is
; the turn holder's arena Pokemon), and print their corresponding text if so
HandleNShieldAndTransparency::
	push de
	ld a, DUELVARS_ARENA_CARD
	add e
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	pop de
	or a
	ret

; return carry if the turn holder's arena Pokemon is under a condition that makes
; it unable to attack. also return in hl the text id to be displayed
HandleCantAttackSubstatus::
	farcall HandlePowerSaver
	ret c
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	or a
	ret z
	ldtx hl, UnableToAttackDueToTailWagText
	cp SUBSTATUS2_TAIL_WAG
	jr z, .return_with_cant_attack
	ldtx hl, UnableToAttackDueToLeerText
	cp SUBSTATUS2_LEER
	jr z, .return_with_cant_attack
	ldtx hl, UnableToAttackDueToBoneAttackText
	cp SUBSTATUS2_BONE_ATTACK
	jr z, .return_with_cant_attack
	ldtx hl, UnableToAttackDueToLoafingText
	cp SUBSTATUS2_LOAFING_NOW
	jr z, .return_with_cant_attack
	or a
	ret
.return_with_cant_attack
	scf
	ret

; return carry if the turn holder's arena Pokemon cannot use
; selected attack at wSelectedAttack due to amnesia
HandleAmnesiaSubstatus::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	or a
	jr nz, .check_amnesia
	ret
.check_amnesia
	cp SUBSTATUS2_AMNESIA
	jr z, .affected_by_amnesia
.not_the_disabled_atk
	or a
	ret
.affected_by_amnesia
	ld a, DUELVARS_ARENA_CARD_DISABLED_ATTACK_INDEX
	call GetTurnDuelistVariable
	ld a, [wSelectedAttack]
	cp [hl]
	jr nz, .not_the_disabled_atk
	ldtx hl, UnableToUseAttackDueToAmnesiaText
	scf
	ret

; return carry if the turn holder's attack was unsuccessful due to sand attack or smokescreen effect
HandleSandAttackOrSmokescreenSubstatus::
	call CheckSandAttackOrSmokescreenSubstatus
	ret nc
	call TossCoin
	ld [wGotHeadsFromSandAttackOrSmokescreenCheck], a
	ccf
	ret nc
	ldtx hl, AttackUnsuccessfulText
	call DrawWideTextBox_WaitForInput
	scf
	ret

; return carry if the turn holder's arena card is under
; the effects of sand attack or smokescreen
; and got tails on the coin toss
CheckSandAttackOrSmokescreenSubstatus::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	or a
	ret z
	ldtx de, SandAttackCheckText
	cp SUBSTATUS2_SAND_ATTACK
	jr z, .card_is_affected
	ldtx de, SmokescreenCheckText
	cp SUBSTATUS2_SMOKESCREEN
	jr z, .card_is_affected
	or a
	ret
.card_is_affected
	ld a, [wGotHeadsFromSandAttackOrSmokescreenCheck]
	or a
	ret nz ; got heads
	; got tails
	scf
	ret

; return carry if the defending card (turn holder's arena card) is under a substatus
; that prevents any damage or effect dealt to it for a turn.
; also return the cause of the substatus in wNoDamageOrEffect
HandleNoDamageOrEffectSubstatus::
	farcall HandleNoDamageOrEffectSubstatus_
	ret

; if the Pokemon being attacked is HAUNTER_LV17, and its Transparency is active,
; there is a 50% chance that any damage or effect is prevented
; return carry if damage is prevented
HandleTransparency::
	ld_de_var wTempNonTurnDuelistCardID
	or a
	ret

; return carry and return the appropriate text id in hl if the target has an
; special status or power that prevents any damage or effect done to it this turn
; input: a = NO_DAMAGE_OR_EFFECT_*
CheckNoDamageOrEffect::
	ld a, [wNoDamageOrEffect]
	or a
	ret z
	bit 7, a
	jr nz, .dont_print_text ; already been here so don't repeat the text
	ld hl, wNoDamageOrEffect
	set 7, [hl]
	dec a
	add a
	ld e, a
	ld d, $0
	ld hl, NoDamageOrEffectTextIDTable
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	scf
	ret

.dont_print_text
	ld hl, $0000
	scf
	ret

NoDamageOrEffectTextIDTable::
	tx NoDamageOrEffectDueToAgilityText      ; NO_DAMAGE_OR_EFFECT_AGILITY
	tx NoDamageOrEffectDueToBarrierText      ; NO_DAMAGE_OR_EFFECT_BARRIER
	tx NoDamageOrEffectDueToFlyText          ; NO_DAMAGE_OR_EFFECT_FLY
	tx NoDamageOrEffectDueToTransparencyText ; NO_DAMAGE_OR_EFFECT_TRANSPARENCY
	tx NoDamageOrEffectDueToNShieldText      ; NO_DAMAGE_OR_EFFECT_NSHIELD
	tx NoEffectDueToProtectiveDustText       ; NO_EFFECT_PROTECTIVE_DUST
	tx NoDamageOrEffectDueToSafeguardText    ; NO_DAMAGE_OR_EFFECT_SAFEGUARD
	tx NoEffectDueToCrystalBodyText          ; NO_EFFECT_CRYSTAL_BODY
	tx NoDamageOrEffectDueToWonderGuardText  ; NO_DAMAGE_OR_EFFECT_WONDER_GUARD

; return z if damage can be done to the defending Pokemon, going by wNoDamageOrEffect
IsDamagePrevented::
	ld a, [wNoDamageOrEffect]
	and $7f
	ret z
	cp NO_EFFECT_PROTECTIVE_DUST
	ret z
	cp NO_EFFECT_CRYSTAL_BODY
	ret

; returns carry if Pokemon in turn holder's Play Area location in register a
; cannot use its Poke-Power: if it has any Special Condition, if the opponent has
; an Active Slaking, or because of Toxic Gas. also returns the cause in hl.
; Poke-Bodies are always on, so for them check only IsToxicGasActive.
; input:
;	a = play area location offset of the Pokémon to check (PLAY_AREA_* constant)
CheckIsIncapableOfUsingPkmnPower::
	or a
	jr nz, .check_lazy
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	or a
	ldtx hl, CannotUseDueToStatusText
	scf
	jr nz, .done ; return carry
.check_lazy
	call CheckLazyPower
	ret c
	call IsToxicGasActive
	ldtx hl, UnableDueToToxicGasText
.done
	ret

; return carry if Muk ex is either player's Active Pokemon: its Toxic Gas turns off all the
; other Poke-Powers and Poke-Bodies.
; preserves all registers except a
IsToxicGasActive::
	push hl
	push de
	call .CheckArenaCard
	jr c, .done
	call SwapTurn
	call .CheckArenaCard
	call SwapTurn
.done
	pop de
	pop hl
	ret

.CheckArenaCard
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	inc a ; cp -1
	ret z ; no Active Pokemon. also nc
	dec a
	call GetCardIDFromDeckIndex
	cp16_small MUK_EX
	scf
	ret z
	or a
	ret

; return, in a, the amount of times that the Pokemon card with a given ID is found in the
; play area of both duelists. Also return carry if the Pokemon card is at least found once.
; used for Poke-Bodies, so it doesn't matter if the arena Pokemon has a Special Condition.
; input: de = Pokemon card ID to search
CountPokemonWithIDInBothPlayAreas::
	push bc
	call CountTurnDuelistPokemonWithID
	ld c, a
	call SwapTurn
	call CountTurnDuelistPokemonWithID
	call SwapTurn
	add c
	or a
	scf
	jr nz, .found
	or a
.found
	pop bc
	ret

; return, in a, the amount of times that the Pokemon card with a given ID is found in the
; turn holder's play area. Also return carry if the Pokemon card is at least found once.
; if the arena Pokemon has a Special Condition (so it can't use its Poke-Power), it doesn't count.
; input: de = Pokemon card ID to search
CountTurnDuelistPokemonWithActivePkmnPower::
	push hl
	push de
	push bc
	ld b, $ff
	jr CountTurnDuelistPokemon

; same, but count the arena Pokemon even if it has a Special Condition
CountTurnDuelistPokemonWithID::
	push hl
	push de
	push bc
	ld b, 0
;	fallthrough

CountTurnDuelistPokemon:
	ld_var_de wTempPokemonID_ce7c
	ld c, $0
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	cp -1
	jr z, .check_bench
	call .CheckCardID
	jr nz, .check_bench
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	and b
	jr nz, .check_bench
	inc c
.check_bench
	ld a, DUELVARS_BENCH
	call GetTurnDuelistVariable
.next_bench_slot
	ld a, [hli]
	cp -1
	jr z, .done
	call .CheckCardID
	jr nz, .skip
	inc c
.skip
	jr .next_bench_slot
.done
	ld a, c
	or a
	scf
	jr nz, .found
	or a
.found
	pop bc
	pop de
	pop hl
	ret

; return z if the card with the deck index in a has the ID that is being searched
.CheckCardID
	call GetCardIDFromDeckIndex
	ld a, [wTempPokemonID_ce7c + 0]
	cp e
	ret nz
	ld a, [wTempPokemonID_ce7c + 1]
	cp d
	ret

; return, in a, the retreat cost of the card in wLoadedCard1
GetLoadedCard1RetreatCost::
	push de
	ld_de_var wLoadedCard1ID
	cp16_small VOLBEAT
	pop de
	jr nz, .normal
	; Volbeat's Uplifting Glow: no Retreat Cost while an Illumise is in play
	ld a, [wLoadedCard1RetreatCost]
	push af
	call IsToxicGasActive
	jr c, .pop_normal
	push de
	ld de, ILLUMISE
	call CountPokemonWithIDInBothPlayAreas
	pop de
	jr nc, .pop_normal
	pop af
	xor a
	ret
.pop_normal
	pop af
	ret
.normal
	ld a, [wLoadedCard1RetreatCost]
	ret

; return carry if the turn holder's arena Pokemon is affected by Acid and can't retreat
CheckUnableToRetreatDueToEffect::
	farcall IsSuperSuctionCupsActive
	ret c
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	or a
	ret z
	cp SUBSTATUS2_ACID
	jr z, .cant_retreat
	or a
	ret
.cant_retreat
	ldtx hl, UnableToRetreatDueToAcidText
	scf
	ret

; return carry if the turn holder is affected by Headache and trainer cards can't be used
CheckCantUseTrainerDueToEffect::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetTurnDuelistVariable
	or a
	bit SUBSTATUS3_HEADACHE_F, [hl]
	jr z, .no_headache
	ldtx hl, UnableToUseTrainerDueToHeadacheText
	scf
	ret
.no_headache
	bank1call CheckCantPlaySupporter
	ret

; clears some SUBSTATUS2 conditions from the turn holder's active Pokemon.
; more specifically, those conditions that reduce the damage from an attack
; or prevent the opposing Pokemon from attacking the substatus condition inducer.
ClearDamageReductionSubstatus2::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	or a
	ret z
	cp SUBSTATUS2_REDUCE_BY_20
	jr z, .zero
	cp SUBSTATUS2_POUNCE
	jr z, .zero
	cp SUBSTATUS2_GROWL
	jr z, .zero
	cp SUBSTATUS2_TAIL_WAG
	jr z, .zero
	cp SUBSTATUS2_LEER
	jr z, .zero
	ret
.zero
	ld [hl], 0
	ret

; clears the SUBSTATUS1 and updates the double damage condition of the player about to start his turn
UpdateSubstatusConditions_StartOfTurn::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS1
	call GetTurnDuelistVariable
	ld [hl], $0
	or a
	ret z
	ld l, DUELVARS_ARENA_CARD_SUBSTATUS3
	cp SUBSTATUS1_NEXT_TURN_DOUBLE_DAMAGE
	jr z, .double_damage
	cp SUBSTATUS1_NEXT_TURN_STOCKPILE
	ret nz
	set SUBSTATUS3_STOCKPILE_F, [hl]
	ret
.double_damage
	set SUBSTATUS3_THIS_TURN_DOUBLE_DAMAGE_F, [hl]
	ret

; clears the SUBSTATUS2, Headache, and updates the double damage condition of the player ending his turn
UpdateSubstatusConditions_EndOfTurn::
	farcall HandleEndOfTurn
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS3
	call GetTurnDuelistVariable
	res SUBSTATUS3_HEADACHE_F, [hl]
	res SUBSTATUS3_STOCKPILE_F, [hl]
	push hl
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS2
	call GetTurnDuelistVariable
	ld [hl], 0
	cp SUBSTATUS2_LOAFING
	jr nz, .not_loafing
	ld [hl], SUBSTATUS2_LOAFING_NOW
.not_loafing
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS1
	call GetTurnDuelistVariable
	pop hl
	cp SUBSTATUS1_NEXT_TURN_DOUBLE_DAMAGE
	ret z
	res SUBSTATUS3_THIS_TURN_DOUBLE_DAMAGE_F, [hl]
	ret

; if the defending (non-turn) card's HP is 0 and the attacking (turn) card's HP
;  is not, the attacking card faints if it was affected by destiny bond
HandleDestinyBondSubstatus::
	ld a, DUELVARS_ARENA_CARD_SUBSTATUS1
	call GetNonTurnDuelistVariable
	cp SUBSTATUS1_DESTINY_BOND
	jr z, .check_hp
	ret

.check_hp
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	cp -1
	ret z
	ld a, DUELVARS_ARENA_CARD_HP
	call GetNonTurnDuelistVariable
	or a
	ret nz
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	or a
	ret z
	ld [hl], 0
	push hl
	call DrawDuelMainScene
	call DrawDuelHUDs
	pop hl
	ld l, DUELVARS_ARENA_CARD
	ld a, [hl]
	call LoadCardDataToBuffer2_FromDeckIndex
	ld hl, wLoadedCard2Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2
	ldtx hl, KnockedOutDueToDestinyBondText
	call DrawWideTextBox_WaitForInput
	ret

; when a Pokemon with Strikes Back or similar is damaged, the attacking
; Pokemon (turn holder's arena Pokemon) takes damage. see GetStrikeBackDamage.
; used to bounce back an attack of the RESIDUAL category
HandleStrikesBack_AgainstResidualAttack::
	farcall GetStrikeBackDamage
	or a
	ret z
	ld a, [wLoadedAttackCategory]
	and RESIDUAL
	ret nz
	ld a, [wDealtDamage]
	or a
	ret z
	call IsToxicGasActive
	ret c
	ld a, [wStrikeBackDamage] ; damage to be dealt to attacker
	ld l, a
	ld h, 0
	call ApplyStrikesBack_AgainstResidualAttack
	call nc, WaitForWideTextBoxInput
	ret

ApplyStrikesBack_AgainstResidualAttack::
	push hl
	call LoadTxRam3
	ld_de_var wTempTurnDuelistCardID
	call LoadCardDataToBuffer2_FromCardID
	ld hl, wLoadedCard2Name
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call LoadTxRam2
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	pop de
	push af
	push hl
	call SubtractHP
	ldtx hl, ReceivesDamageDueToStrikesBackText
	call DrawWideTextBox_PrintText
	pop hl
	pop af
	or a
	ret z
	call WaitForWideTextBoxInput
	xor a ; PLAY_AREA_ARENA
	call PrintPlayAreaCardKnockedOutIfNoHP
	call DrawDuelHUDs
	scf
	ret

; Slaking's Lazy: return carry and text in hl if the opponent of the turn
; duelist has Slaking as their Arena Pokemon
CheckLazyPower::
	call IsToxicGasActive
	ccf
	ret nc
	push de
	call SwapTurn
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex
	call SwapTurn
	ldtx hl, UnableDueToLazyText
	cp16_small SLAKING
	pop de
	scf
	ret z
	or a
	ret
