AIActionTable_FireCharge:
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
	dw MAGMAR_EX
	dw GROWLITHE
	dw CYNDAQUIL
	dw NUMEL
	dw NULL

.list_bench
	dw CYNDAQUIL
	dw NUMEL
	dw GROWLITHE
	dw MAGMAR_EX
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy CYNDAQUIL,     5, +0
	ai_energy QUILAVA,       5, +0
	ai_energy TYPHLOSION_EX, 5, +0
	ai_energy NUMEL,         4, +0
	ai_energy CAMERUPT,      4, +0
	ai_energy GROWLITHE,     3, +0
	ai_energy ARCANINE_LV45, 3, +0
	ai_energy MAGMAR_EX,     3, +0
	dw NULL

.list_prize
	dw TYPHLOSION_EX
	dw CAMERUPT
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
