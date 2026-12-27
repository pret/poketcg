AIActionTable_LegendaryZapdos:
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
	dw DUNSPARCE
	dw RALTS_LV12
	dw SKITTY_LV14
	dw MAGNEMITE
	dw NULL

.list_bench
	dw RALTS_LV12
	dw MAGNEMITE
	dw SKITTY_LV14
	dw DUNSPARCE
	dw NULL

; the most Energy that each Pokemon or its Evolutions need
.list_energy
	ai_energy GARDEVOIR_EX, 4, +0
	ai_energy GARDEVOIR,    1, +0
	ai_energy KIRLIA,       4, +0
	ai_energy KIRLIA_LV26,  4, +0
	ai_energy RALTS_LV12,   4, +0
	ai_energy DUNSPARCE,    1, +0
	ai_energy MAGNETON,     2, +0
	ai_energy MAGNEMITE,    2, +0
	ai_energy DELCATTY,     1, +0
	ai_energy SKITTY_LV14,  1, +0
	dw NULL

.list_prize
	dw GARDEVOIR_EX
	dw GARDEVOIR
	dw NULL

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
