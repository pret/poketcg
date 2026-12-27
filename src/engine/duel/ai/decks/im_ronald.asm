AIActionTable_ImRonald:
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
	dw ZIGZAGOON_LV11
	dw POOCHYENA_LV10
	dw MUDKIP
	dw TORCHIC
	dw NULL

.list_bench
	dw ZIGZAGOON_LV11
	dw POOCHYENA_LV10
	dw TORCHIC
	dw MUDKIP
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy ZIGZAGOON_LV11, 2, +0
	ai_energy LINOONE,        2, +0
	ai_energy POOCHYENA_LV10, 3, +0
	ai_energy MIGHTYENA,      3, +0
	ai_energy TORCHIC,        3, +0
	ai_energy COMBUSKEN,      3, +0
	ai_energy MUDKIP,         3, +0
	ai_energy MARSHTOMP,      3, +0
	dw NULL

.list_prize
	dw COMBUSKEN
	dw LINOONE
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
