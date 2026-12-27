AIActionTable_FlowerPower:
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
	dw CACNEA_LV14
	dw SEEDOT
	dw TREECKO_LV11
	dw NULL

.list_bench
	dw TREECKO_LV11
	dw SEEDOT
	dw CACNEA_LV14
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy TREECKO_LV11,  5, +0
	ai_energy GROVYLE_LV27,  5, +0
	ai_energy SCEPTILE_LV67, 3, +0
	ai_energy SCEPTILE_EX,   5, +0
	ai_energy SEEDOT,        4, +0
	ai_energy NUZLEAF,       4, +0
	ai_energy SHIFTRY,       4, +0
	ai_energy CACNEA_LV14,   3, +0
	ai_energy CACTURNE,      3, +0
	dw NULL

.list_prize
	dw SCEPTILE_EX
	dw SHIFTRY
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
