AIActionTable_PowerfulRonald:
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
	dw KANGASKHAN
	dw ELECTABUZZ_LV35
	dw HITMONCHAN
	dw MR_MIME
	dw LICKITUNG
	dw HITMONLEE
	dw ZANGOOSE
	dw JYNX
	dw MEWTWO_LV53
	dw TAILLOW
	dw NULL

.list_bench
	dw KANGASKHAN
	dw HITMONLEE
	dw HITMONCHAN
	dw ZANGOOSE
	dw TAILLOW
	dw JYNX
	dw MEWTWO_LV53
	dw ELECTABUZZ_LV35
	dw MR_MIME
	dw LICKITUNG
	dw NULL

.list_retreat
	ai_retreat KANGASKHAN, -1
	ai_retreat TAILLOW,      -1
	ai_retreat SWELLOW,     -1
	dw NULL

.list_energy
	ai_energy ELECTABUZZ_LV35, 2, +1
	ai_energy HITMONLEE,       3, +1
	ai_energy HITMONCHAN,      3, +1
	ai_energy MR_MIME,         2, +0
	ai_energy JYNX,            3, +0
	ai_energy MEWTWO_LV53,     2, +0
	ai_energy TAILLOW,           3, -1
	ai_energy SWELLOW,          3, -1
	ai_energy LICKITUNG,       2, +0
	ai_energy KANGASKHAN,      4, -1
	ai_energy ZANGOOSE,          3, +0
	dw NULL

.list_prize
	dw GAMBLER
	dw ENERGY_REMOVAL
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	; missing store_list_pointer wAICardListRetreatBonus, .list_retreat
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
