AIActionTable_LegendaryDragonite:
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
	dw TEAM_MAGMAS_ZANGOOSE
	dw TEAM_MAGMAS_NUMEL
	dw TEAM_MAGMAS_BALTOY
	dw TEAM_MAGMAS_GROUDON
	dw NULL

.list_bench
	dw TEAM_MAGMAS_BALTOY
	dw TEAM_MAGMAS_NUMEL
	dw TEAM_MAGMAS_GROUDON
	dw TEAM_MAGMAS_ZANGOOSE
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy TEAM_MAGMAS_GROUDON,  3, +0
	ai_energy TEAM_MAGMAS_ZANGOOSE, 3, +0
	ai_energy TEAM_MAGMAS_CLAYDOL,  3, +0
	ai_energy TEAM_MAGMAS_BALTOY,   3, +0
	ai_energy TEAM_MAGMAS_CAMERUPT, 3, +0
	ai_energy TEAM_MAGMAS_NUMEL,    3, +0
	dw NULL

.list_prize
	dw TEAM_MAGMAS_GROUDON
	dw TEAM_MAGMAS_CAMERUPT
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
