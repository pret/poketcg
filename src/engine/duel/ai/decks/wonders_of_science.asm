AIActionTable_WondersOfScience:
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
	dw SEVIPER
	dw KOFFING
	dw EKANS
	dw WURMPLE
	dw NULL

.list_bench
	dw WURMPLE
	dw KOFFING
	dw EKANS
	dw SEVIPER
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy WURMPLE, 3, +0
	ai_energy CASCOON, 3, +0
	ai_energy DUSTOX,  3, +0
	ai_energy KOFFING, 2, +0
	ai_energy WEEZING, 2, +0
	ai_energy EKANS,   3, +0
	ai_energy ARBOK,   3, +0
	ai_energy SEVIPER, 2, +0
	dw NULL

.list_prize
	dw DUSTOX
	dw SEVIPER
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
