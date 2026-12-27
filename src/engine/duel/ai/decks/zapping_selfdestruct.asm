AIActionTable_ZappingSelfdestruct:
	dw .do_turn ; unused
	dw .do_turn
	dw .start_duel
	dw .forced_switch
	dw .ko_switch
	dw .take_prize

.do_turn
	call AIMainTurnLogic
	ret

.start_duel
	call InitAIDuelVars
	call .store_list_pointers
	call SetUpBossStartingHandAndDeck
	call TrySetUpBossStartingPlayArea
	ret nc ; Play Area set up was successful
	call AIPlayInitialBasicCards
	ret

.forced_switch
	call AIDecideBenchPokemonToSwitchTo
	ret

.ko_switch
	call AIDecideBenchPokemonToSwitchTo
	ret

.take_prize
	call AIPickPrizeCards
	ret

.list_arena
	dw ELECTABUZZ_EX
	dw ELECTRIKE_LV15
	dw PIKACHU_LV12
	dw PICHU
	dw EEVEE
	dw NULL

.list_bench
	dw ELECTRIKE_LV15
	dw PIKACHU_LV12
	dw EEVEE
	dw PICHU
	dw ELECTABUZZ_EX
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy ELECTRIKE_LV15, 3, +0
	ai_energy MANECTRIC_LV35, 3, +0
	ai_energy PICHU,          1, +0
	ai_energy PIKACHU_LV12,   3, +0
	ai_energy RAICHU_EX,      3, +0
	ai_energy EEVEE,          3, +0
	ai_energy JOLTEON_LV29,   3, +0
	ai_energy ELECTABUZZ_EX,  3, +0
	dw NULL

.list_prize
	dw RAICHU_EX
	dw ELECTABUZZ_EX
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
