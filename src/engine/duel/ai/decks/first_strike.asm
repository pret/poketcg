AIActionTable_FirstStrike:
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
	dw HITMONCHAN_EX
	dw MAKUHITA_LV16
	dw SHROOMISH
	dw SOLROCK
	dw LUNATONE
	dw TRAPINCH
	dw NULL

.list_bench
	dw MAKUHITA_LV16
	dw SHROOMISH
	dw HITMONCHAN_EX
	dw SOLROCK
	dw LUNATONE
	dw TRAPINCH
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy MAKUHITA_LV16, 3, +0
	ai_energy HARIYAMA_LV36, 3, +0
	ai_energy HITMONCHAN_EX, 3, +0
	ai_energy SHROOMISH,     3, +0
	ai_energy BRELOOM_LV30,  3, +0
	ai_energy SOLROCK,       3, +0
	ai_energy LUNATONE,      2, +0
	ai_energy TRAPINCH,      2, +0
	dw NULL

.list_prize
	dw HARIYAMA_LV36
	dw HITMONCHAN_EX
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
