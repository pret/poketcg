AIActionTable_LegendaryRonald:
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
	dw CHANSEY_EX
	dw ELECTABUZZ_EX
	dw SKITTY_LV14
	dw MAGMAR_EX
	dw RAYQUAZA_EX
	dw TORCHIC_LV12
	dw NULL

.list_bench
	dw TORCHIC_LV12
	dw SKITTY_LV14
	dw RAYQUAZA_EX
	dw MAGMAR_EX
	dw ELECTABUZZ_EX
	dw CHANSEY_EX
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy RAYQUAZA_EX,    2, +0
	ai_energy TORCHIC_LV12,   4, +0
	ai_energy COMBUSKEN_LV29, 4, +0
	ai_energy BLAZIKEN_EX,    4, +0
	ai_energy MAGMAR_EX,      3, +0
	ai_energy ELECTABUZZ_EX,  3, +0
	ai_energy CHANSEY_EX,     3, +0
	ai_energy SKITTY_LV14,    1, +0
	ai_energy DELCATTY,       1, +0
	dw NULL

.list_prize
	dw BLAZIKEN_EX
	dw CHANSEY_EX
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
