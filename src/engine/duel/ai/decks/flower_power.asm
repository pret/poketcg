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
	ret nc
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
	dw ODDISH
	dw EXEGGCUTE
	dw TREECKO
	dw NULL

.list_bench
	dw TREECKO
	dw EXEGGCUTE
	dw ODDISH
	dw NULL

.list_retreat
	ai_retreat GLOOM,     -2
	ai_retreat VILEPLUME, -2
	ai_retreat TREECKO, -2
	ai_retreat GROVYLE,   -2
	dw NULL

.list_energy
	ai_energy TREECKO,      3, +0
	ai_energy GROVYLE,        4, +0
	ai_energy SCEPTILE_LV67,  4, +0
	ai_energy ODDISH,         2, +0
	ai_energy GLOOM,          3, -1
	ai_energy VILEPLUME,      3, -1
	ai_energy EXEGGCUTE,      3, +0
	ai_energy EXEGGUTOR,     22, +0
	dw NULL

.list_prize
	dw SCEPTILE_LV67
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	; missing store_list_pointer wAICardListRetreatBonus, .list_retreat
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
