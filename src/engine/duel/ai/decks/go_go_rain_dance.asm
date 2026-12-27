AIActionTable_GoGoRainDance:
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
	dw WAILMER_LV22
	dw CLAW_FOSSIL
	dw ROOT_FOSSIL
	dw LAPRAS_EX
	dw LOTAD_LV11
	dw NULL

.list_bench
	dw WAILMER_LV22
	dw LOTAD_LV11
	dw LAPRAS_EX
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy WAILMER_LV22, 5, +0
	ai_energy WAILORD_EX,   4, +0
	ai_energy WAILORD,      5, +0
	ai_energy LOTAD_LV11,   3, +0
	ai_energy LOMBRE,       3, +0
	ai_energy LUDICOLO,     3, +0
	ai_energy LAPRAS_EX,    3, +0
	dw NULL

.list_prize
	dw WAILORD_EX
	dw WAILORD
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
