; handle AI routines for Energy Trans.
; uses AI_ENERGY_TRANS_* constants as input:
;	- AI_ENERGY_TRANS_RETREAT: transfers enough Grass Energy cards to
;	Arena Pokemon for it to be able to pay the Retreat Cost;
;	- AI_ENERGY_TRANS_ATTACK: transfers enough Grass Energy cards to
;	Arena Pokemon for it to be able to use its second attack;
;	- AI_ENERGY_TRANS_TO_BENCH: transfers all Grass Energy cards from
;	Arena Pokemon to Bench in case Arena card will be KO'd.
HandleAIEnergyTrans:
	ld [wce06], a
	call CheckLazyPower
	ret c

; choose to randomly return
	farcall AIChooseRandomlyNotToDoAction
	ret c

	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	dec a
	ret z ; return if no Bench cards

	ld de, SCEPTILE_LV67
	call CountTurnDuelistPokemonWithActivePkmnPower
	ret nc ; return if no SceptileLv67 found in own Play Area

	call IsToxicGasActive
	ret c ; return if Muk found in any Play Area

	ld a, [wce06]
	cp AI_ENERGY_TRANS_RETREAT
	jr z, .check_retreat

	cp AI_ENERGY_TRANS_TO_BENCH
	jp z, AIEnergyTransTransferEnergyToBench

	; AI_ENERGY_TRANS_ATTACK
	call .CheckEnoughGrassEnergyCardsForAttack
	ret nc
	jr .TransferEnergyToArena

.check_retreat
	call .CheckEnoughGrassEnergyCardsForRetreatCost
	ret nc

; use Energy Trans to transfer number of Grass energy cards
; equal to input a from the Bench to the Arena card.
.TransferEnergyToArena
	ld [wAINumberOfEnergyTransCards], a

; look for SceptileLv67 in Play Area
; so that its PKMN Power can be used.
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	dec a
	ld b, a
.loop_play_area
	ld a, DUELVARS_ARENA_CARD
	add b
	call GetTurnDuelistVariable
	ldh [hTempCardIndex_ff9f], a
	call GetCardIDFromDeckIndex
	cp16 SCEPTILE_LV67
	jr z, .use_pkmn_power

	ld a, b
	or a
	ret z ; return when finished Play Area loop

	dec b
	jr .loop_play_area

; use Energy Trans Pkmn Power
.use_pkmn_power
	ld a, b
	ldh [hTemp_ffa0], a
	ld a, OPPACTION_USE_PKMN_POWER
	bank1call AIMakeDecision
	ld a, OPPACTION_EXECUTE_PKMN_POWER_EFFECT
	bank1call AIMakeDecision

	xor a ; PLAY_AREA_ARENA
	ldh [hAIEnergyTransPlayAreaLocation], a
	ld a, [wAINumberOfEnergyTransCards]
	ld d, a

; look for Grass energy cards that
; are currently attached to a Bench card.
	ld e, 0
.loop_deck_locations
	ld a, DUELVARS_CARD_LOCATIONS
	add e
	call GetTurnDuelistVariable
	and %00011111
	cp CARD_LOCATION_BENCH_1
	jr c, .next_card

	and %00001111
	ldh [hTempPlayAreaLocation_ffa1], a

	ld a, e
	push de
	call GetCardIDFromDeckIndex
	cp16 GRASS_ENERGY
	pop de
	jr nz, .next_card

	; store the deck index of energy card
	ld a, e
	ldh [hAIEnergyTransEnergyCard], a

	push de
	ld d, 8
.small_delay_loop
	call DoFrame
	dec d
	jr nz, .small_delay_loop

	ld a, OPPACTION_6B15
	bank1call AIMakeDecision
	pop de
	dec d
	jr z, .done_transfer

.next_card
	inc e
	ld a, DECK_SIZE
	cp e
	jr nz, .loop_deck_locations

; transfer is done, perform delay
; and return to main scene.
.done_transfer
	ld d, 15
.big_delay_loop
	call DoFrame
	dec d
	jr nz, .big_delay_loop
	ld a, OPPACTION_DUEL_MAIN_SCENE
	bank1call AIMakeDecision
	ret

; checks if the Arena card needs energy for its second attack,
; and if it does, return carry if transferring Grass energy from Bench
; would be enough to use it. Outputs number of energy cards needed in a.
.CheckEnoughGrassEnergyCardsForAttack
	ld a, DUELVARS_ARENA_CARD
	call GetTurnDuelistVariable
	call GetCardIDFromDeckIndex

	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	ld a, SECOND_ATTACK
	ld [wSelectedAttack], a
	farcall CheckEnergyNeededForAttack
	jr nc, .attack_false ; return if no energy needed

; check if colorless energy is needed...
	ld a, c
	or a
	jr nz, .count_if_enough

; ...otherwise check if basic energy card is needed
; and it's grass energy.
	ld a, b
	or a
	jr z, .attack_false
	cp16 GRASS_ENERGY
	jr nz, .attack_false
	ld c, b
	jr .count_if_enough

.attack_false
	or a
	ret

.count_if_enough
; if there's enough Grass energy cards in Bench
; to satisfy the attack energy cost, return carry.
	push bc
	call .CountGrassEnergyInBench
	pop bc
	cp c
	jr c, .attack_false
	ld a, c
	scf
	ret

; outputs in a the number of Grass energy cards
; currently attached to Bench cards.
.CountGrassEnergyInBench
	lb de, 0, 0
.count_loop
	ld a, DUELVARS_CARD_LOCATIONS
	add e
	call GetTurnDuelistVariable
	and %00011111
	cp CARD_LOCATION_BENCH_1
	jr c, .count_next

; is in bench
	ld a, e
	push de
	call GetCardIDFromDeckIndex
	cp16 GRASS_ENERGY
	pop de
	jr nz, .count_next
	inc d
.count_next
	inc e
	ld a, DECK_SIZE
	cp e
	jr nz, .count_loop
	ld a, d
	ret

; returns carry if there are enough Grass energy cards in Bench
; to satisfy the retreat cost of the Arena card.
; if so, output the number of energy cards still needed in a.
.CheckEnoughGrassEnergyCardsForRetreatCost
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	call GetPlayAreaCardRetreatCost
	ld b, a
	ld e, PLAY_AREA_ARENA
	farcall CountNumberOfEnergyCardsAttached
	cp b
	jr nc, .retreat_false ; return if enough to retreat

; see if there's enough Grass energy cards
; in the Bench to satisfy retreat cost
	ld c, a
	ld a, b
	sub c
	ld c, a
	push bc
	call .CountGrassEnergyInBench
	pop bc
	cp c
	jr c, .retreat_false ; return if less cards than needed

; output number of cards needed to retreat
	ld a, c
	scf
	ret
.retreat_false
	or a
	ret

; AI logic to determine whether to use Energy Trans Pkmn Power
; to transfer energy cards attached from the Arena Pokemon to
; some card in the Bench.
AIEnergyTransTransferEnergyToBench:
	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	farcall CheckIfDefendingPokemonCanKnockOut
	ret nc ; return if Defending can't KO

; processes attacks and see if any attack would be used by AI.
; if so, return.
	farcall AIProcessButDontUseAttack
	ret c

; return if Arena card has no Grass energy cards attached.
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wAttachedEnergies + GRASS]
	or a
	ret z

; if no energy card attachment is needed, return.
	farcall AIProcessButDontPlayEnergy_SkipEvolutionAndArena
	ret nc

; AI decided that an energy card is needed
; so look for SceptileLv67 in Play Area
; so that its PKMN Power can be used.
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	dec a
	ld b, a
.loop_play_area
	ld a, DUELVARS_ARENA_CARD
	add b
	call GetTurnDuelistVariable
	ldh [hTempCardIndex_ff9f], a
	ld [wAISceptileLv67DeckIndex], a
	call GetCardIDFromDeckIndex
	cp16 SCEPTILE_LV67
	jr z, .use_pkmn_power

	ld a, b
	or a
	ret z ; return when Play Area loop is ended

	dec b
	jr .loop_play_area

; use Energy Trans Pkmn Power
.use_pkmn_power
	ld a, b
	ldh [hTemp_ffa0], a
	ld [wAISceptileLv67PlayAreaLocation], a
	ld a, OPPACTION_USE_PKMN_POWER
	bank1call AIMakeDecision
	ld a, OPPACTION_EXECUTE_PKMN_POWER_EFFECT
	bank1call AIMakeDecision

; loop for each energy cards that are going to be transferred.
.loop_energy
	xor a
	ldh [hTempPlayAreaLocation_ffa1], a
	ld a, [wAISceptileLv67PlayAreaLocation]
	ldh [hTemp_ffa0], a

	; returns when Arena card has no Grass energy cards attached.
	ld e, PLAY_AREA_ARENA
	call GetPlayAreaCardAttachedEnergies
	ld a, [wAttachedEnergies + GRASS]
	or a
	jr z, .done_transfer

; look for Grass energy cards that
; are currently attached to Arena card.
	ld e, 0
.loop_deck_locations
	ld a, DUELVARS_CARD_LOCATIONS
	add e
	call GetTurnDuelistVariable
	cp CARD_LOCATION_ARENA
	jr nz, .next_card

	ld a, e
	ld b, TYPE_ENERGY_GRASS
	bank1call IsCardEnergyOfType
	jr nc, .next_card

	; store the deck index of energy card
	ld a, e
	ldh [hAIEnergyTransEnergyCard], a
	jr .transfer

.next_card
	inc e
	ld a, DECK_SIZE
	cp e
	jr nz, .loop_deck_locations
	jr .done_transfer

.transfer
; get the Bench card location to transfer Grass energy card to.
	farcall AIProcessButDontPlayEnergy_SkipEvolutionAndArena
	jr nc, .done_transfer
	ldh a, [hTempPlayAreaLocation_ff9d]
	ldh [hAIEnergyTransPlayAreaLocation], a

	ld d, 8
.small_delay_loop
	call DoFrame
	dec d
	jr nz, .small_delay_loop

	ld a, [wAISceptileLv67DeckIndex]
	ldh [hTempCardIndex_ff9f], a
	ld d, a
	ld e, FIRST_ATTACK_OR_PKMN_POWER
	call CopyAttackDataAndDamage_FromDeckIndex
	ld a, OPPACTION_6B15
	bank1call AIMakeDecision
	jr .loop_energy

; transfer is done, perform delay
; and return to main scene.
.done_transfer
	ld d, 15
.big_delay_loop
	call DoFrame
	dec d
	jr nz, .big_delay_loop
	ld a, OPPACTION_DUEL_MAIN_SCENE
	bank1call AIMakeDecision
	ret

; handles AI logic for using some Pkmn Powers.
; Pkmn Powers handled here are:
;	- Heal;
;	- Shift;
;	- Peek;
;	- Strange Behavior;
;	- Curse.
; returns carry if turn ended.
HandleAIPkmnPowers:
	farcall AIUseStadium
	call CheckLazyPower
	ccf
	ret nc ; return no carry if Slaking prevents it

	call IsToxicGasActive
	ccf
	ret nc ; return no carry if Muk is in play

	farcall AIChooseRandomlyNotToDoAction
	ccf
	ret nc ; return no carry if AI randomly decides to

	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld b, a
	ld c, PLAY_AREA_ARENA
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetTurnDuelistVariable
	or a
	jp nz, .next_2

.loop_play_area
	xor a
	ld [wAIPowerSlot], a
.loop_slots
	ld a, DUELVARS_ARENA_CARD
	add c
	call GetTurnDuelistVariable
	ld [wce08], a
	push bc
	ld d, a
	ld a, c
	ldh [hTempPlayAreaLocation_ff9d], a
	ld a, [wAIPowerSlot]
	ld e, a
	call CopyAttackDataAndDamage_FromDeckIndex
	ld a, [wLoadedAttackCategory]
	cp POKEMON_POWER
	jp nz, .next_slot
	ld a, EFFECTCMDTYPE_INITIAL_EFFECT_2
	bank1call TryExecuteEffectCommandFunction
	jp c, .next_slot

; TryExecuteEffectCommandFunction was successful,
; so check what Pkmn Power this is (by its effect, so it works in any slot).
	ld a, [wAIPowerSlot]
	ld [wPkmnPowerSlot], a
	call GetAIPkmnPowerOwnerID
	pop bc
	push bc

; heal
	cp16 PICHU
	jr z, .baby_evolution
	cp16 AZURILL
	jr z, .baby_evolution
	cp16 ELEKID
	jr z, .baby_evolution
	cp16 WYNAUT
	jr z, .baby_evolution
	cp16 IGGLYBUFF
	jr z, .baby_evolution
	cp16 LUNATONE
	jr z, .lunar_eclipse
	cp16 SOLROCK
	jr z, .solar_eclipse
	cp16 SHIFTRY_LV45
	jr nz, .healing_wind
	call HandleAIFanAway
	jp .next_slot

.baby_evolution
	push bc
	ld a, c
	farcall BabyEvolution_AIChooseCard
	pop bc
	ld e, a
	call HandleAIEnergyPowers.use_power
	jp .next_slot

.lunar_eclipse
	ld e, WR_DARKNESS
	jr .eclipse
.solar_eclipse
	ld e, WR_FIRE
.eclipse
	; only if it's Active and the Defending Pokemon is weak to the new type
	ld a, c
	or a ; cp PLAY_AREA_ARENA
	jp nz, .next_slot
	push de
	call SwapTurn
	call GetArenaCardTypeWeakness
	call SwapTurn
	pop de
	and e
	call nz, HandleAIEnergyPowers.use_power
	jp .next_slot

.healing_wind
	cp16 XATU
	jr nz, .heal
	call HandleAIEnergyPowers.use_power
	jp .next_slot

.heal
	cp16 BELLOSSOM
	jp z, .use_heal
	cp16 BELDUM_LV11
	jr z, .use_now
	cp16 WALREIN
	jr nz, .scavenger_hunt
.use_now
	call HandleAIEnergyPowers.use_power
	jp .next_slot

.scavenger_hunt
	cp16 FURRET
	jr nz, .metal_juncture
	push bc
	farcall ScavengerHunt_AICheck
	pop bc
	call c, HandleAIEnergyPowers.use_power
	jp .next_slot

.metal_juncture
	cp16 METAGROSS
	jr nz, .not_metagross
	push bc
	farcall MetalJuncture_AIChooseCard
	pop bc
	jp nc, .next_slot
	ld e, a
	call HandleAIEnergyPowers.use_power
	jp .next_slot

.not_metagross
	cp16 CASTFORM
	jr z, .weather
	cp16 RAIN_CASTFORM
	jr z, .weather
	cp16 SNOW_CLOUD_CASTFORM
	jr z, .weather
	cp16 SUNNY_CASTFORM
	jr z, .weather
	cp16 DRAGONITE_EX
	jr nz, .not_dragonite
; as often as it helps
.loop_call_for_power
	push bc
	farcall CallForPower_AICheck
	pop bc
	jp nc, .next_slot
	push bc
	call HandleAIEnergyPowers.use_power
	pop bc
	jr .loop_call_for_power

.weather
	push bc
	farcall TemperamentalWeather_AIFindCard
	pop bc
	call c, HandleAIEnergyPowers.use_power
	jp .next_slot

.not_dragonite
	cp16 SALAMENCE_LV60
	jr nz, .not_salamence
	push bc
	farcall LurePoison_AISelection
	pop bc
	ldh a, [hTemp_ffa0]
	cp $ff
	jp z, .next_slot
	call HandleAIEnergyPowers.use_power
	jp .next_slot

.not_salamence
	cp16 TEAM_AQUAS_LANTURN
	jr nz, .not_lanturn
	push bc
	farcall AuxiliaryLight_AICheck
	pop bc
	call c, HandleAIEnergyPowers.use_power
	jp .next_slot
.not_lanturn
	cp16 TEAM_MAGMAS_MIGHTYENA_LV38
	jr nz, .not_mightyena
	push bc
	farcall CallForHelp_AICheck
	pop bc
	call c, HandleAIEnergyPowers.use_power
	jp .next_slot
.not_mightyena
	cp16 MAGNETON
	jp z, .magnetic_field
	cp16 TEAM_MAGMAS_CLAYDOL
	jr z, .magma_switch
	cp16 TEAM_MAGMAS_CAMERUPT
	jr z, .overheat
	jp .energy_draw
.use_heal
	call HandleAIHeal
	jr .next_slot

; if the Active Pokemon is 1 Energy short of its best attack, and a Team Magma Pokemon
; on the Bench has that Energy
.magma_switch
	push bc
	farcall MagmaSwitch_AIChooseCard
	pop bc
	jp nc, .next_slot
	ld e, a
	call HandleAIEnergyPowers.use_power
	jp .next_slot

; while it needs Energy to attack and has enough HP left
.overheat
	farcall Overheat_AICheck
	call c, HandleAIEnergyPowers.use_power
	jp .next_slot

; only if it has no Energy in hand, and a card that it can discard
.magnetic_field
	push bc
	farcall ListEnergyCardsInHand
	jr nc, .has_energy
	farcall MagneticField_AIChooseCard
	jr c, .has_energy
	pop bc
	call HandleAIEnergyPowers.use_power
	jp .next_slot
.has_energy
	pop bc
	jp .next_slot

.energy_draw
	cp16 DELCATTY
	jr nz, .energy_powers
	call HandleAIEnergyDraw
	jr .next_slot

.energy_powers
	cp16 GOLDUCK
	call z, HandleAIChaosFlash
	call HandleAIEnergyPowers

.next_slot
	xor a
	ld [wPkmnPowerSlot], a
	pop bc
	ld a, [wAIPowerSlot]
	inc a
	ld [wAIPowerSlot], a
	cp NUM_ATTACK_SLOTS
	jp c, .loop_slots
.next_2
	inc c
	ld a, c
	cp b
	jp nz, .loop_play_area
	ret

; output: de = the card ID whose AI handler fits the Power in wLoadedAttack,
; found by its effect commands, or else the ID of the card using it ([wce08])
GetAIPkmnPowerOwnerID:
	ld a, [wLoadedAttackEffectCommands]
	ld e, a
	ld a, [wLoadedAttackEffectCommands + 1]
	ld d, a
	ld hl, .PowerOwners
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .card_id
	ld a, c
	cp e
	jr nz, .no
	ld a, b
	cp d
	jr nz, .no
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret
.no
	inc hl
	inc hl
	jr .loop
.card_id
	ld a, [wce08]
	call GetCardIDFromDeckIndex
	ret

.PowerOwners
	dw DelcattyEnergyDrawEffectCommands
	dw DELCATTY
	dw SwampertWaterCallEffectCommands
	dw SWAMPERT
	dw GardevoirPsyShadowEffectCommands
	dw GARDEVOIR
	dw BlazikenFirestarterEffectCommands
	dw BLAZIKEN
	dw NULL

; checks whether AI uses Heal on Pokemon in Play Area.
; input:
;	c = Play Area location (PLAY_AREA_*) of Vileplume.
HandleAIHeal:
	ld a, c
	ldh [hTemp_ffa0], a
	call .CheckHealTarget
	ret nc ; return if no target to heal
	push af
	ld a, [wce08]
	ldh [hTempCardIndex_ff9f], a
	ld a, OPPACTION_USE_PKMN_POWER
	bank1call AIMakeDecision
	pop af
	ldh [hPlayAreaEffectTarget], a
	ld a, OPPACTION_EXECUTE_PKMN_POWER_EFFECT
	bank1call AIMakeDecision
	ld a, OPPACTION_DUEL_MAIN_SCENE
	bank1call AIMakeDecision
	ret

; finds a target suitable for AI to use Heal on.
; only heals Arena card if the Defending Pokemon
; cannot KO it after Heal is used.
; returns carry if target was found and outputs
; in a the Play Area location of that card.
.CheckHealTarget
; check if Arena card has any damage counters,
; if not, check Bench instead.
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	or a
	jr z, .check_bench

	xor a ; PLAY_AREA_ARENA
	ldh [hTempPlayAreaLocation_ff9d], a
	farcall CheckIfDefendingPokemonCanKnockOut
	jr nc, .set_carry ; return carry if can't KO
	ld d, a
	ld a, DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	ld h, a
	ld e, PLAY_AREA_ARENA
	call GetCardDamageAndMaxHP
	; this seems useless since it was already
	; checked that Arena card has damage,
	; so card damage is at least 10.
	cp 10 + 1
	jr c, .check_remaining
	ld a, 10
	; a = min(10, CardDamage)

; checks if Defending Pokemon can still KO
; if Heal is used on this card.
; if Heal prevents KO, return carry.
.check_remaining
	ld l, a
	ld a, h ; load remaining HP
	add l ; add 1 counter to account for heal
	sub d ; subtract damage of strongest opponent attack
	jr c, .check_bench
	jr z, .check_bench

.set_carry
	xor a ; PLAY_AREA_ARENA
	scf
	ret

; check Bench for Pokemon with damage counters
; and find the one with the most damage.
.check_bench
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	ld d, a
	lb bc, 0, 0
	ld e, PLAY_AREA_BENCH_1
.loop_bench
	ld a, e
	cp d
	jr z, .done
	push bc
	call GetCardDamageAndMaxHP
	pop bc
	cp b
	jr c, .next_bench
	jr z, .next_bench
	ld b, a ; store this damage
	ld c, e ; store this Play Area location
.next_bench
	inc e
	jr .loop_bench

; check if a Pokemon with damage counters was found
; in the Bench and, if so, return carry.
.done
	ld a, c
	or a
	jr z, .not_found
; found
	scf
	ret
.not_found
	or a
	ret

; AI logic for the powers that attach an extra Energy card:
; Swampert's Water Call, Blaziken's Firestarter and Gardevoir's Psy Shadow.
; input:
;	de = card ID
;	c = Play Area location (PLAY_AREA_*) of the Pokemon using the power
HandleAIEnergyPowers:
	cp16 SWAMPERT
	jr z, .arena_card ; always goes to the Arena card
	cp16 BLAZIKEN
	jr z, .blaziken
	cp16 GARDEVOIR
	ret nz
	lb de, PSYCHIC, 60 ; keep a safe amount of HP, since it takes 20 damage
	ld b, PLAY_AREA_ARENA
	jr .loop_targets
.blaziken
	lb de, FIRE, 10
	ld b, PLAY_AREA_BENCH_1

; look for a Pokemon of the same color with less than 3 Energy cards
.loop_targets
	ld a, DUELVARS_NUMBER_OF_POKEMON_IN_PLAY_AREA
	call GetTurnDuelistVariable
	dec a
	cp b
	ret c ; no target
	ld a, b
	add DUELVARS_ARENA_CARD_HP
	call GetTurnDuelistVariable
	cp e
	jr c, .next_target
	ld a, b
	call GetPlayAreaCardColor
	cp d
	jr nz, .next_target
	push bc
	push de
	ld e, b
	farcall CountNumberOfEnergyCardsAttached
	pop de
	pop bc
	cp 3
	jr c, .found_target
.next_target
	inc b
	jr .loop_targets

.arena_card
	ld b, PLAY_AREA_ARENA
.found_target
	ld e, b
.use_power
	push de
	ld a, c
	ldh [hTemp_ffa0], a
	ld a, [wce08]
	ldh [hTempCardIndex_ff9f], a
	ld a, OPPACTION_USE_PKMN_POWER
	bank1call AIMakeDecision
	pop de
	ld a, e
	ldh [hPlayAreaEffectTarget], a
	ld a, OPPACTION_EXECUTE_PKMN_POWER_EFFECT
	bank1call AIMakeDecision
	ld a, OPPACTION_DUEL_MAIN_SCENE
	bank1call AIMakeDecision
	ret

; AI logic for Shiftry's Fan Away
; input:
;	c = Play Area location (PLAY_AREA_*) of Shiftry
HandleAIFanAway:
	push bc
	farcall AIPickEnergyCardToDiscardFromDefendingPokemon
	pop bc
	ld e, a
	cp $ff
	ret z ; no Energy
	jp HandleAIEnergyPowers.use_power ; e = card to return

; AI logic for Golduck's Chaos Flash
; input:
;	c = Play Area location (PLAY_AREA_*) of Golduck
HandleAIChaosFlash:
	ld a, c
	or a ; cp PLAY_AREA_ARENA
	ret nz
	ld a, DUELVARS_ARENA_CARD_STATUS
	call GetNonTurnDuelistVariable
	and CNF_SLP_PRZ
	ret nz
	ld a, DUELVARS_ARENA_CARD
	call GetNonTurnDuelistVariable
	push de
	call SwapTurn
	call GetCardIDFromDeckIndex
	call SwapTurn
	call IsFossilCardID
	pop de
	ret z
	push de
	ld e, PLAY_AREA_ARENA ; not used
	call HandleAIEnergyPowers.use_power
	pop de
	ret

; AI logic for Delcatty's Energy Draw.
; only used with more than 1 Energy card in hand and enough cards left to draw
; input:
;	c = Play Area location (PLAY_AREA_*) of Delcatty
HandleAIEnergyDraw:
	ld a, DUELVARS_NUMBER_OF_CARDS_NOT_IN_DECK
	call GetTurnDuelistVariable
	cp DECK_SIZE - 10
	ret nc
	push bc
	farcall ListEnergyCardsInHand
	pop bc
	ret c ; no Energy
	ld hl, wDuelTempList
	ld a, [hli]
	ld e, a
	ld a, [hl]
	cp $ff
	ret z ; only 1 Energy
	jp HandleAIEnergyPowers.use_power ; e = card to discard
