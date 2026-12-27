AIActionTable_StrangePsyshock:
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
	dw WOBBUFFET
	dw WYNAUT
	dw DUSKULL_LV18
	dw EEVEE
	dw MEWTWO_EX
	dw NULL

.list_bench
	dw DUSKULL_LV18
	dw EEVEE
	dw MEWTWO_EX
	dw WYNAUT
	dw WOBBUFFET
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy MEWTWO_EX,    3, +0
	ai_energy DUSKULL_LV18, 3, +0
	ai_energy DUSCLOPS,     3, +0
	ai_energy EEVEE,        3, +0
	ai_energy ESPEON,       3, +0
	ai_energy WYNAUT,       1, +0
	ai_energy WOBBUFFET,    3, +0
	dw NULL

.list_prize
	dw MEWTWO_EX
	dw ESPEON
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
