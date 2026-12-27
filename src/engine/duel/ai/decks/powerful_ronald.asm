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
	dw ZANGOOSE
	dw TAILLOW
	dw SKITTY_LV15
	dw SLAKOTH_LV12
	dw NULL

.list_bench
	dw SLAKOTH_LV12
	dw SKITTY_LV15
	dw TAILLOW
	dw ZANGOOSE
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy SLAKOTH_LV12,  4, +0
	ai_energy VIGOROTH_LV30, 4, +0
	ai_energy SLAKING,       4, +0
	ai_energy SKITTY_LV15,   3, +0
	ai_energy DELCATTY_LV34, 3, +0
	ai_energy TAILLOW,       2, +0
	ai_energy SWELLOW,       2, +0
	ai_energy ZANGOOSE,      3, +0
	dw NULL

.list_prize
	dw SLAKING
	dw DELCATTY_LV34
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
