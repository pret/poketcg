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
	dw MAWILE
	dw HITMONCHAN_EX
	dw ONIX
	dw ARON_LV12
	dw ARON_LV13
	dw NULL

.list_bench
	dw ARON_LV12
	dw ARON_LV13
	dw ONIX
	dw MAWILE
	dw HITMONCHAN_EX
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy ARON_LV12,     5, +0
	ai_energy ARON_LV13,     5, +0
	ai_energy LAIRON_LV32,   5, +0
	ai_energy AGGRON_EX,     5, +0
	ai_energy ONIX,          4, +0
	ai_energy STEELIX,       4, +0
	ai_energy MAWILE,        2, +0
	ai_energy HITMONCHAN_EX, 3, +0
	dw NULL

.list_prize
	dw AGGRON_EX
	dw STEELIX
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
