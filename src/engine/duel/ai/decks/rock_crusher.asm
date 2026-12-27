AIActionTable_RockCrusher:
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
	dw BALTOY
	dw ONIX
	dw CLAW_FOSSIL
	dw ROOT_FOSSIL
	dw MYSTERIOUS_FOSSIL
	dw NULL

.list_bench
	dw ONIX
	dw BALTOY
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy ANORITH_LV26,  3, +0
	ai_energy ARMALDO,       3, +0
	ai_energy LILEEP_LV24,   3, +0
	ai_energy CRADILY,       3, +0
	ai_energy KABUTO,        4, +0
	ai_energy KABUTOPS_EX,   4, +0
	ai_energy AERODACTYL_EX, 3, +0
	ai_energy ONIX,          3, +0
	ai_energy BALTOY,        1, +0
	dw NULL

.list_prize
	dw KABUTOPS_EX
	dw ARMALDO
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
