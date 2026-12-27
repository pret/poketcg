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
	dw LAPRAS
	dw WINGULL
	dw TORCHIC
	dw CUBONE
	dw MUDKIP
	dw GROWLITHE
	dw NULL

.list_bench
	dw TORCHIC
	dw MUDKIP
	dw WINGULL
	dw CUBONE
	dw GROWLITHE
	dw LAPRAS
	dw NULL

.list_retreat
	dw NULL

.list_energy
	ai_energy TORCHIC,     3, +0
	ai_energy COMBUSKEN,     5, +0
	ai_energy GROWLITHE,      2, +0
	ai_energy ARCANINE_LV45,  4, +0
	ai_energy MUDKIP,       2, +0
	ai_energy MARSHTOMP,      3, +0
	ai_energy WINGULL,           3, +0
	ai_energy PELIPPER,        4, +0
	ai_energy LAPRAS,         3, +0
	ai_energy CUBONE,         3, +0
	ai_energy MAROWAK_LV26,   3, +0
	dw NULL

.list_prize
	dw LAPRAS
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	; missing store_list_pointer wAICardListRetreatBonus, .list_retreat
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
