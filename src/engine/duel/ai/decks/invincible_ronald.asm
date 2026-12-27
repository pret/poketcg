AIActionTable_InvincibleRonald:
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
	dw MAGMAR_LV31
	dw CHANSEY
	dw ARON
	dw SCYTHER
	dw GRIMER
	dw NULL

.list_bench
	dw GRIMER
	dw SCYTHER
	dw ARON
	dw CHANSEY
	dw MAGMAR_LV31
	dw KANGASKHAN
	dw NULL

.list_retreat
	ai_retreat GRIMER, -1
	dw NULL

.list_energy
	ai_energy GRIMER,         1, -1
	ai_energy MUK,            3, -1
	ai_energy SCYTHER,        4, +1
	ai_energy MAGMAR_LV31,    2, +0
	ai_energy ARON,        2, +0
	ai_energy LAIRON,       4, +0
	ai_energy CHANSEY,        4, +0
	ai_energy KANGASKHAN,     4, -1
	dw NULL

.list_prize
	dw GAMBLER
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	; missing store_list_pointer wAICardListRetreatBonus, .list_retreat
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
