AIActionTable_LegendaryMoltres:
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
	dw DUNSPARCE
	dw SKITTY_LV14
	dw TORCHIC_LV12
	dw RAYQUAZA_EX
	dw TEAM_AQUAS_ELECTRIKE
	dw ODDISH_LV12
	dw NULL

.list_bench
	dw TORCHIC_LV12
	dw SKITTY_LV14
	dw TEAM_AQUAS_ELECTRIKE
	dw ODDISH_LV12
	dw DUNSPARCE
	dw RAYQUAZA_EX
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy BLAZIKEN_EX,          4, +0
	ai_energy BLAZIKEN,             3, +0
	ai_energy COMBUSKEN_LV29,       4, +0
	ai_energy TORCHIC_LV12,         4, +0
	ai_energy DUNSPARCE,            1, +0
	ai_energy RAYQUAZA_EX,          2, +0
	ai_energy DELCATTY,             1, +0
	ai_energy SKITTY_LV14,          1, +0
	ai_energy TEAM_AQUAS_MANECTRIC, 3, +0
	ai_energy TEAM_AQUAS_ELECTRIKE, 3, +0
	ai_energy BELLOSSOM,            3, +0
	ai_energy ODDISH_LV12,          3, +0
	dw NULL

.list_prize
	dw BLAZIKEN_EX
	dw BELLOSSOM
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
