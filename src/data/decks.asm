DeckPointers::
	table_width 2
	dw TorchicAndFriendsDeck ; not used
	dw TorchicAndFriendsDeck ; not used
	dw SamsNormalDeck ; not used
	dw SamsNormalDeck ; not used
	dw SamsNormalDeck
	dw TorchicAndFriendsDeck
	dw TorchicExtraDeck
	dw MudkipAndFriendsDeck
	dw MudkipExtraDeck
	dw TreeckoAndFriendsDeck
	dw TreeckoExtraDeck
	dw LightningAndFireDeck
	dw WaterAndFightingDeck
	dw GrassAndPsychicDeck
	dw LegendaryMoltresDeck
	dw LegendaryZapdosDeck
	dw LegendaryArticunoDeck
	dw LegendaryDragoniteDeck
	dw FirstStrikeDeck
	dw RockCrusherDeck
	dw GoGoRainDanceDeck
	dw ZappingSelfdestructDeck
	dw FlowerPowerDeck
	dw StrangePsyshockDeck
	dw WondersofScienceDeck
	dw FireChargeDeck
	dw ImRonaldDeck
	dw PowerfulRonaldDeck
	dw InvincibleRonaldDeck
	dw LegendaryRonaldDeck
	dw MusclesforBrainsDeck
	dw HeatedBattleDeck
	dw LovetoBattleDeck
	dw ExcavationDeck
	dw BlisteringPokemonDeck
	dw HardPokemonDeck
	dw WaterfrontPokemonDeck
	dw LonelyFriendsDeck
	dw SoundoftheWavesDeck
	dw PikachuDeck
	dw BoomBoomSelfdestructDeck
	dw PowerGeneratorDeck
	dw EtceteraDeck
	dw FlowerGardenDeck
	dw KaleidoscopeDeck
	dw GhostDeck
	dw NapTimeDeck
	dw StrangePowerDeck
	dw FlyinPokemonDeck
	dw LovelyNidoranDeck
	dw PoisonDeck
	dw AngerDeck
	dw FlamethrowerDeck
	dw ReshuffleDeck
	dw ImakuniDeck
	dw NULL
	assert_table_length NUM_VALID_DECKS + 1

SamsNormalDeck:
	deck_list_start
	card_item FIRE_ENERGY,            10
	card_item WATER_ENERGY,           10
	card_item FIGHTING_ENERGY,        4
	card_item TORCHIC,                4
	card_item COMBUSKEN,              2
	card_item MUDKIP,                 4
	card_item MARSHTOMP,              2
	card_item ZIGZAGOON,              3
	card_item LINOONE,                2
	card_item MAKUHITA,               3
	card_item HARIYAMA,               1
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          3
	card_item SWITCH,                 2
	card_item POTION,                 4
	card_item POKE_BALL,              2
	deck_list_end
	tx SamsPracticeDeckName

TorchicAndFriendsDeck:
	deck_list_start
	card_item FIRE_ENERGY,            10
	card_item LIGHTNING_ENERGY,       8
	card_item FIGHTING_ENERGY,        6
	card_item TORCHIC,                3
	card_item COMBUSKEN,              2
	card_item BLAZIKEN,               1
	card_item GROWLITHE,              2
	card_item ARCANINE_LV45,          1
	card_item NUMEL,                  2
	card_item CAMERUPT,               1
	card_item PIKACHU_LV12,           2
	card_item ELECTRIKE_LV13,         2
	card_item MANECTRIC_LV28,         1
	card_item MAKUHITA,               2
	card_item HARIYAMA,               1
	card_item ZIGZAGOON,              2
	card_item LINOONE,                1
	card_item SKITTY_LV14,            1
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item SWITCH,                 1
	card_item POTION,                 2
	card_item ENERGY_SEARCH,          2
	card_item STRENGTH_CHARM,         1
	card_item POKE_BALL,              1
	card_item DOUBLE_FULL_HEAL,       1
	deck_list_end
	tx TorchicAndFriendsDeckName

TorchicExtraDeck:
	deck_list_start
	card_item GRASS_ENERGY,           4
	card_item WATER_ENERGY,           4
	card_item PSYCHIC_ENERGY,         3
	card_item TREECKO,                2
	card_item GROVYLE,                1
	card_item WURMPLE,                2
	card_item SILCOON,                1
	card_item SEVIPER,                1
	card_item WINGULL,                2
	card_item PELIPPER,               1
	card_item GOLDEEN,                2
	card_item SEAKING,                1
	card_item RALTS,                  2
	card_item KIRLIA,                 1
	card_item NATU,                   1
	card_item ORAN_BERRY,             1
	card_item POKE_BALL,              1
	card_item GRASS_ENERGY,           30
	deck_list_end
	tx TorchicExtraDeckName

MudkipAndFriendsDeck:
	deck_list_start
	card_item WATER_ENERGY,           11
	card_item FIGHTING_ENERGY,        4
	card_item METAL_ENERGY,           2
	card_item PSYCHIC_ENERGY,         7
	card_item MUDKIP,                 3
	card_item MARSHTOMP,              2
	card_item SWAMPERT,               1
	card_item WINGULL,                2
	card_item PELIPPER,               1
	card_item MARILL,                 2
	card_item AZUMARILL,              1
	card_item RALTS,                  2
	card_item KIRLIA,                 1
	card_item MAKUHITA,               2
	card_item HARIYAMA,               1
	card_item ARON,                   2
	card_item ZIGZAGOON,              2
	card_item LINOONE,                1
	card_item SKITTY_LV14,            1
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item SWITCH,                 1
	card_item POTION,                 2
	card_item ENERGY_SEARCH,          2
	card_item STRENGTH_CHARM,         1
	card_item POKE_BALL,              1
	card_item DOUBLE_FULL_HEAL,       1
	deck_list_end
	tx MudkipAndFriendsDeckName

MudkipExtraDeck:
	deck_list_start
	card_item GRASS_ENERGY,           3
	card_item FIRE_ENERGY,            4
	card_item LIGHTNING_ENERGY,       4
	card_item TORCHIC,                2
	card_item COMBUSKEN,              1
	card_item WURMPLE,                2
	card_item CASCOON,                1
	card_item SEEDOT,                 1
	card_item NUZLEAF,                1
	card_item SEVIPER,                1
	card_item GROWLITHE,              2
	card_item ARCANINE_LV45,          1
	card_item PIKACHU_LV12,           2
	card_item ELECTRIKE_LV13,         1
	card_item MANECTRIC_LV28,         1
	card_item NUMEL,                  1
	card_item ORAN_BERRY,             1
	card_item POKE_BALL,              1
	card_item GRASS_ENERGY,           30
	deck_list_end
	tx MudkipExtraDeckName

TreeckoAndFriendsDeck:
	deck_list_start
	card_item GRASS_ENERGY,           12
	card_item FIRE_ENERGY,            3
	card_item WATER_ENERGY,           9
	card_item TREECKO,                3
	card_item GROVYLE,                2
	card_item SCEPTILE_LV67,          1
	card_item WURMPLE,                2
	card_item SILCOON,                1
	card_item BEAUTIFLY,              1
	card_item SHROOMISH,              2
	card_item BRELOOM,                1
	card_item WINGULL,                2
	card_item PELIPPER,               1
	card_item LOTAD,                  2
	card_item LOMBRE,                 1
	card_item EEVEE,                  2
	card_item VAPOREON_LV42,          1
	card_item FLAREON_LV28,           1
	card_item SKITTY_LV14,            1
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item SWITCH,                 1
	card_item POTION,                 2
	card_item ENERGY_SEARCH,          2
	card_item STRENGTH_CHARM,         1
	card_item POKE_BALL,              1
	card_item DOUBLE_FULL_HEAL,       1
	deck_list_end
	tx TreeckoAndFriendsDeckName

TreeckoExtraDeck:
	deck_list_start
	card_item LIGHTNING_ENERGY,       4
	card_item PSYCHIC_ENERGY,         4
	card_item FIGHTING_ENERGY,        3
	card_item PIKACHU_LV12,           2
	card_item ELECTRIKE_LV13,         1
	card_item MANECTRIC_LV28,         1
	card_item RALTS,                  2
	card_item KIRLIA,                 1
	card_item DUSKULL_LV9,            2
	card_item DUSCLOPS,               1
	card_item NATU,                   1
	card_item MAKUHITA,               2
	card_item HARIYAMA,               1
	card_item SANDSHREW,              2
	card_item SANDSLASH,              1
	card_item ORAN_BERRY,             1
	card_item POKE_BALL,              1
	card_item GRASS_ENERGY,           30
	deck_list_end
	tx TreeckoExtraDeckName

LightningAndFireDeck:
	deck_list_start
	card_item FIRE_ENERGY,            11
	card_item LIGHTNING_ENERGY,       11
	card_item TORCHIC_LV12,           4
	card_item COMBUSKEN_LV29,         3
	card_item BLAZIKEN_LV50,          2
	card_item ELECTRIKE_LV15,         4
	card_item MANECTRIC_LV35,         3
	card_item GROWLITHE,              2
	card_item ARCANINE_LV45,          1
	card_item MAGMAR_EX,              1
	card_item ELECTABUZZ_EX,          1
	card_item PROFESSOR_BIRCH,        3
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          2
	card_item SWITCH,                 2
	card_item RARE_CANDY,             2
	card_item ORAN_BERRY,             2
	card_item STRENGTH_CHARM,         2
	card_item POTION,                 2
	deck_list_end
	tx LightningAndFireDeckName

WaterAndFightingDeck:
	deck_list_start
	card_item WATER_ENERGY,           13
	card_item FIGHTING_ENERGY,        10
	card_item MUDKIP_LV12,            4
	card_item MARSHTOMP_LV28,         3
	card_item SWAMPERT_LV46,          2
	card_item PHANPY,                 4
	card_item DONPHAN,                3
	card_item MAKUHITA,               2
	card_item HARIYAMA_LV36,          1
	card_item HITMONCHAN_EX,          1
	card_item LAPRAS_EX,              1
	card_item PROFESSOR_BIRCH,        3
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          2
	card_item SWITCH,                 2
	card_item RARE_CANDY,             2
	card_item ORAN_BERRY,             2
	card_item POTION,                 3
	deck_list_end
	tx WaterAndFightingDeckName

GrassAndPsychicDeck:
	deck_list_start
	card_item GRASS_ENERGY,           12
	card_item PSYCHIC_ENERGY,         10
	card_item TREECKO,                4
	card_item GROVYLE,                3
	card_item SCEPTILE_LV64,          2
	card_item RALTS,                  2
	card_item RALTS_LV14,             2
	card_item KIRLIA_LV30,            3
	card_item GARDEVOIR,              2
	card_item SCYTHER_EX,             1
	card_item MEWTWO_EX,              1
	card_item WOBBUFFET,              1
	card_item PROFESSOR_BIRCH,        3
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          2
	card_item SWITCH,                 2
	card_item RARE_CANDY,             2
	card_item ORAN_BERRY,             2
	card_item STRENGTH_CHARM,         2
	card_item POTION,                 2
	deck_list_end
	db 0 ; end
	tx GrassAndPsychicDeckName

LegendaryMoltresDeck:
	deck_list_start
	card_item FIRE_ENERGY,            10
	card_item MULTI_ENERGY,           3
	card_item LIGHTNING_ENERGY,       2
	card_item WARP_ENERGY,            1
	card_item BLAZIKEN_EX,            2
	card_item BLAZIKEN,               3
	card_item COMBUSKEN_LV29,         2
	card_item TORCHIC_LV12,           4
	card_item DUNSPARCE,              4
	card_item RAYQUAZA_EX,            1
	card_item DELCATTY,               2
	card_item SKITTY_LV14,            2
	card_item TEAM_AQUAS_MANECTRIC,   1
	card_item TEAM_AQUAS_ELECTRIKE,   1
	card_item BELLOSSOM,              1
	card_item ODDISH_LV12,            1
	card_item STEVENS_ADVICE,         4
	card_item COPYCAT,                4
	card_item RARE_CANDY,             4
	card_item ORACLE,                 3
	card_item POKEMON_NURSE,          1
	card_item TOWN_VOLUNTEERS,        1
	card_item ELMS_TRAINING_METHOD,   1
	card_item FRIEND_BALL,            1
	card_item SWITCH,                 1
	deck_list_end
	tx LegendaryMoltresDeckName

LegendaryZapdosDeck:
	deck_list_start
	card_item PSYCHIC_ENERGY,         8
	card_item LIGHTNING_ENERGY,       2
	card_item BOOST_ENERGY,           4
	card_item GARDEVOIR_EX,           2
	card_item GARDEVOIR,              3
	card_item KIRLIA,                 1
	card_item KIRLIA_LV26,            1
	card_item RALTS_LV12,             4
	card_item DUNSPARCE,              4
	card_item MAGNETON,               2
	card_item MAGNEMITE,              2
	card_item DELCATTY,               2
	card_item SKITTY_LV14,            2
	card_item STEVENS_ADVICE,         4
	card_item COPYCAT,                3
	card_item ORACLE,                 3
	card_item ELMS_TRAINING_METHOD,   2
	card_item TOWN_VOLUNTEERS,        1
	card_item DESERT_SHAMAN,          1
	card_item MAGNETIC_STORM,         2
	card_item RARE_CANDY,             4
	card_item FRIEND_BALL,            2
	card_item WARP_POINT,             1
	deck_list_end
	tx LegendaryZapdosDeckName

LegendaryArticunoDeck:
	deck_list_start
	card_item WATER_ENERGY,           9
	card_item LIGHTNING_ENERGY,       2
	card_item MULTI_ENERGY,           2
	card_item DUNSPARCE,              4
	card_item SWAMPERT_EX,            2
	card_item SWAMPERT,               2
	card_item MARSHTOMP,              2
	card_item MUDKIP_LV12,            4
	card_item DELCATTY,               2
	card_item SKITTY_LV14,            2
	card_item MAGNETON,               2
	card_item MAGNEMITE,              2
	card_item WOBBUFFET,              1
	card_item SUICUNE_EX,             1
	card_item STEVENS_ADVICE,         4
	card_item COPYCAT,                3
	card_item ORACLE,                 3
	card_item DESERT_SHAMAN,          2
	card_item ELMS_TRAINING_METHOD,   2
	card_item TOWN_VOLUNTEERS,        1
	card_item RARE_CANDY,             3
	card_item FRIEND_BALL,            2
	card_item WARP_POINT,             1
	card_item SWITCH,                 1
	card_item CRYSTAL_SHARD,          1
	deck_list_end
	tx LegendaryArticunoDeckName

LegendaryDragoniteDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        6
	card_item DARKNESS_ENERGY,        4
	card_item MAGMA_ENERGY,           4
	card_item RAINBOW_ENERGY,         2
	card_item PSYCHIC_ENERGY,         1
	card_item TEAM_MAGMAS_GROUDON,    4
	card_item TEAM_MAGMAS_ZANGOOSE,   4
	card_item TEAM_MAGMAS_CLAYDOL,    2
	card_item TEAM_MAGMAS_BALTOY,     2
	card_item TEAM_MAGMAS_CAMERUPT,   2
	card_item TEAM_MAGMAS_NUMEL,      1
	card_item TEAM_MAGMA_CONSPIRATOR, 4
	card_item TV_REPORTER,            3
	card_item STEVENS_ADVICE,         3
	card_item UNDERGROUND_EXPEDITION, 3
	card_item MAXIE,                  2
	card_item COPYCAT,                2
	card_item MR_BRINEYS_COMPASSION,  2
	card_item DESERT_RUINS,           3
	card_item POKEMON_REVERSAL,       3
	card_item TEAM_MAGMA_BALL,        2
	card_item SWITCH,                 1
	deck_list_end
	tx LegendaryDragoniteDeckName

FirstStrikeDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        17
	card_item GRASS_ENERGY,           4
	card_item PSYCHIC_ENERGY,         2
	card_item MAKUHITA_LV16,          4
	card_item HARIYAMA_LV36,          3
	card_item HITMONCHAN_EX,          2
	card_item SHROOMISH,              3
	card_item BRELOOM_LV30,           2
	card_item SOLROCK,                2
	card_item LUNATONE,               2
	card_item TRAPINCH,               1
	card_item STEVENS_ADVICE,         3
	card_item PROFESSOR_BIRCH,        3
	card_item TV_REPORTER,            2
	card_item STRENGTH_CHARM,         3
	card_item SWITCH,                 2
	card_item POTION,                 2
	card_item POKEMON_REVERSAL,       3
	deck_list_end
	tx FirstStrikeDeckName

RockCrusherDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        12
	card_item WATER_ENERGY,           6
	card_item GRASS_ENERGY,           4
	card_item MYSTERIOUS_FOSSIL,      4
	card_item CLAW_FOSSIL,            3
	card_item ROOT_FOSSIL,            3
	card_item ANORITH_LV26,           3
	card_item ARMALDO,                2
	card_item LILEEP_LV24,            3
	card_item CRADILY,                2
	card_item KABUTO,                 2
	card_item KABUTOPS_EX,            1
	card_item AERODACTYL_EX,          2
	card_item ONIX,                   4
	card_item BALTOY,                 3
	card_item PROFESSOR_BIRCH,        3
	card_item STEVENS_ADVICE,         1
	card_item RARE_CANDY,             2
	deck_list_end
	tx RockCrusherDeckName

GoGoRainDanceDeck:
	deck_list_start
	card_item WATER_ENERGY,           24
	card_item WAILMER_LV22,           4
	card_item WAILORD_EX,             2
	card_item WAILORD,                1
	card_item LOTAD_LV11,             4
	card_item LOMBRE,                 3
	card_item LUDICOLO,               2
	card_item LAPRAS_EX,              1
	card_item MYSTERIOUS_FOSSIL,      1
	card_item CLAW_FOSSIL,            2
	card_item ROOT_FOSSIL,            2
	card_item STEVENS_ADVICE,         3
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            1
	card_item RARE_CANDY,             2
	card_item SWITCH,                 2
	card_item POKEMON_NURSE,          1
	card_item ENERGY_SEARCH,          1
	card_item POTION,                 2
	deck_list_end
	tx GoGoRainDanceDeckName

ZappingSelfdestructDeck:
	deck_list_start
	card_item LIGHTNING_ENERGY,       24
	card_item ELECTRIKE_LV15,         4
	card_item MANECTRIC_LV35,         3
	card_item PICHU,                  1
	card_item PIKACHU_LV12,           3
	card_item RAICHU_EX,              2
	card_item EEVEE,                  3
	card_item JOLTEON_LV29,           2
	card_item ELECTABUZZ_EX,          2
	card_item PROFESSOR_BIRCH,        3
	card_item STEVENS_ADVICE,         3
	card_item TV_REPORTER,            2
	card_item SWITCH,                 2
	card_item STRENGTH_CHARM,         3
	card_item POKEMON_REVERSAL,       1
	card_item POTION,                 2
	deck_list_end
	tx ZappingSelfdestructDeckName

FlowerPowerDeck:
	deck_list_start
	card_item GRASS_ENERGY,           20
	card_item DARKNESS_ENERGY,        3
	card_item TREECKO_LV11,           4
	card_item GROVYLE_LV27,           3
	card_item SCEPTILE_LV67,          2
	card_item SCEPTILE_EX,            1
	card_item SEEDOT,                 3
	card_item NUZLEAF,                2
	card_item SHIFTRY,                1
	card_item CACNEA_LV14,            3
	card_item CACTURNE,               2
	card_item PROFESSOR_BIRCH,        3
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             3
	card_item SWITCH,                 2
	card_item POTION,                 2
	card_item ENERGY_SEARCH,          1
	card_item POKEMON_NURSE,          1
	deck_list_end
	tx FlowerPowerDeckName

StrangePsyshockDeck:
	deck_list_start
	card_item PSYCHIC_ENERGY,         24
	card_item MEWTWO_EX,              2
	card_item DUSKULL_LV18,           4
	card_item DUSCLOPS,               3
	card_item EEVEE,                  3
	card_item ESPEON,                 2
	card_item WYNAUT,                 2
	card_item WOBBUFFET,              3
	card_item STEVENS_ADVICE,         3
	card_item PROFESSOR_BIRCH,        2
	card_item COPYCAT,                1
	card_item SWITCH,                 2
	card_item ENERGY_REMOVAL_2,       3
	card_item POKEMON_REVERSAL,       2
	card_item POKEMON_NURSE,          2
	card_item ORAN_BERRY,             2
	deck_list_end
	tx StrangePsyshockDeckName

WondersofScienceDeck:
	deck_list_start
	card_item GRASS_ENERGY,           19
	card_item PSYCHIC_ENERGY,         3
	card_item WURMPLE,                4
	card_item CASCOON,                3
	card_item DUSTOX,                 2
	card_item KOFFING,                4
	card_item WEEZING,                3
	card_item EKANS,                  3
	card_item ARBOK,                  2
	card_item SEVIPER,                2
	card_item PROFESSOR_BIRCH,        2
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            2
	card_item COPYCAT,                1
	card_item POKENAV,                2
	card_item UNDERGROUND_EXPEDITION, 2
	card_item SWITCH,                 2
	card_item ENERGY_SEARCH,          1
	card_item ORACLE,                 1
	deck_list_end
	tx WondersofScienceDeckName

FireChargeDeck:
	deck_list_start
	card_item FIRE_ENERGY,            24
	card_item CYNDAQUIL,              4
	card_item QUILAVA,                3
	card_item TYPHLOSION_EX,          2
	card_item NUMEL,                  3
	card_item CAMERUPT,               2
	card_item GROWLITHE,              3
	card_item ARCANINE_LV45,          2
	card_item MAGMAR_EX,              1
	card_item PROFESSOR_BIRCH,        2
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             2
	card_item ENERGY_RESTORE,         2
	card_item TOWN_VOLUNTEERS,        2
	card_item SWITCH,                 2
	card_item POTION,                 2
	deck_list_end
	tx FireChargeDeckName

ImRonaldDeck:
	deck_list_start
	card_item DARKNESS_ENERGY,        4
	card_item FIRE_ENERGY,            9
	card_item WATER_ENERGY,           9
	card_item ZIGZAGOON_LV11,         4
	card_item LINOONE,                3
	card_item POOCHYENA_LV10,         4
	card_item MIGHTYENA,              3
	card_item TORCHIC,                3
	card_item COMBUSKEN,              2
	card_item MUDKIP,                 3
	card_item MARSHTOMP,              2
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          2
	card_item SWITCH,                 2
	card_item POKEMON_REVERSAL,       2
	card_item STRENGTH_CHARM,         2
	card_item POTION,                 2
	deck_list_end
	tx ImRonaldDeckName

PowerfulRonaldDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        12
	card_item LIGHTNING_ENERGY,       10
	card_item SLAKOTH_LV12,           4
	card_item VIGOROTH_LV30,          3
	card_item SLAKING,                2
	card_item SKITTY_LV15,            3
	card_item DELCATTY_LV34,          2
	card_item TAILLOW,                3
	card_item SWELLOW,                2
	card_item ZANGOOSE,               3
	card_item PROFESSOR_BIRCH,        2
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             2
	card_item ENERGY_REMOVAL_2,       2
	card_item SWITCH,                 2
	card_item STRENGTH_CHARM,         2
	card_item POKEMON_REVERSAL,       2
	deck_list_end
	tx PowerfulRonaldDeckName

InvincibleRonaldDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        13
	card_item METAL_ENERGY,           4
	card_item RAINBOW_ENERGY,         4
	card_item ARON_LV12,              2
	card_item ARON_LV13,              2
	card_item LAIRON_LV32,            3
	card_item AGGRON_EX,              2
	card_item ONIX,                   4
	card_item STEELIX,                2
	card_item MAWILE,                 2
	card_item HITMONCHAN_EX,          1
	card_item PROFESSOR_BIRCH,        3
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             3
	card_item ENERGY_SEARCH,          1
	card_item SWITCH,                 2
	card_item ENERGY_REMOVAL_2,       2
	card_item POKEMON_REVERSAL,       2
	card_item ORAN_BERRY,             2
	card_item POTION,                 2
	deck_list_end
	tx InvincibleRonaldDeckName

LegendaryRonaldDeck:
	deck_list_start
	card_item FIRE_ENERGY,            12
	card_item LIGHTNING_ENERGY,       6
	card_item RAINBOW_ENERGY,         2
	card_item RAYQUAZA_EX,            3
	card_item TORCHIC_LV12,           4
	card_item COMBUSKEN_LV29,         2
	card_item BLAZIKEN_EX,            2
	card_item MAGMAR_EX,              1
	card_item ELECTABUZZ_EX,          2
	card_item CHANSEY_EX,             2
	card_item SKITTY_LV14,            2
	card_item DELCATTY,               2
	card_item STEVENS_ADVICE,         4
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             3
	card_item SWITCH,                 2
	card_item ENERGY_RESTORE,         2
	card_item ENERGY_REMOVAL_2,       2
	card_item POKEMON_REVERSAL,       2
	card_item ELMS_TRAINING_METHOD,   1
	deck_list_end
	tx LegendaryRonaldDeckName

MusclesforBrainsDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        26
	card_item MAKUHITA_LV14,          4
	card_item HARIYAMA,               3
	card_item HARIYAMA_LV36,          1
	card_item HITMONCHAN_EX,          1
	card_item SKITTY_LV15,            3
	card_item DELCATTY,               2
	card_item ZANGOOSE,               3
	card_item TRAPINCH,               2
	card_item TV_REPORTER,            2
	card_item PROFESSOR_BIRCH,        2
	card_item STRENGTH_CHARM,         3
	card_item POKEMON_REVERSAL,       2
	card_item SWITCH,                 2
	card_item POTION,                 2
	card_item ORAN_BERRY,             2
	deck_list_end
	tx MusclesforBrainsDeckName

HeatedBattleDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        18
	card_item FIRE_ENERGY,            4
	card_item LIGHTNING_ENERGY,       4
	card_item PHANPY,                 4
	card_item DONPHAN,                3
	card_item MAKUHITA,               3
	card_item HARIYAMA,               2
	card_item GROWLITHE,              2
	card_item MAGMAR_EX,              1
	card_item ELECTABUZZ_LV35,        2
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          2
	card_item STRENGTH_CHARM,         3
	card_item SWITCH,                 2
	card_item POTION,                 4
	card_item SUPER_SCOOP_UP,         2
	deck_list_end
	tx HeatedBattleDeckName

LovetoBattleDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        26
	card_item SANDSHREW,              4
	card_item SANDSLASH,              3
	card_item TRAPINCH,               3
	card_item MAKUHITA_LV16,          2
	card_item HARIYAMA_LV36,          1
	card_item SPEAROW,                3
	card_item FEAROW,                 2
	card_item STRENGTH_CHARM,         4
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item POTION,                 4
	card_item ORAN_BERRY,             2
	card_item SWITCH,                 2
	deck_list_end
	tx LovetoBattleDeckName

ExcavationDeck:
	deck_list_start
	card_item WATER_ENERGY,           12
	card_item FIGHTING_ENERGY,        11
	card_item MYSTERIOUS_FOSSIL,      4
	card_item OMANYTE,                3
	card_item OMASTAR,                2
	card_item KABUTO,                 3
	card_item KABUTOPS_EX,            1
	card_item AERODACTYL_EX,          1
	card_item PHANPY,                 3
	card_item DONPHAN,                2
	card_item MAKUHITA,               2
	card_item SANDSHREW,              2
	card_item PROFESSOR_BIRCH,        3
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             2
	card_item POKE_BALL,              2
	card_item SWITCH,                 1
	card_item POTION,                 2
	deck_list_end
	tx ExcavationDeckName

BlisteringPokemonDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        15
	card_item METAL_ENERGY,           4
	card_item FIRE_ENERGY,            5
	card_item ONIX,                   4
	card_item STEELIX,                3
	card_item NUMEL,                  3
	card_item CAMERUPT,               2
	card_item BALTOY,                 2
	card_item NOSEPASS,               2
	card_item SANDSHREW,              2
	card_item SANDSLASH,              1
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item MR_BRINEYS_COMPASSION,  2
	card_item SWITCH,                 3
	card_item POKEMON_REVERSAL,       2
	card_item POTION,                 3
	deck_list_end
	tx BlisteringPokemonDeckName

HardPokemonDeck:
	deck_list_start
	card_item FIGHTING_ENERGY,        18
	card_item METAL_ENERGY,           4
	card_item RAINBOW_ENERGY,         2
	card_item ARON_LV16,              2
	card_item ARON_LV13,              2
	card_item LAIRON_LV34,            3
	card_item AGGRON,                 2
	card_item ONIX,                   3
	card_item STEELIX,                1
	card_item NOSEPASS,               2
	card_item MAWILE,                 2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item RARE_CANDY,             2
	card_item POKE_BALL,              2
	card_item ORAN_BERRY,             3
	card_item POKEMON_REVERSAL,       3
	card_item POTION,                 2
	card_item SWITCH,                 2
	deck_list_end
	tx HardPokemonDeckName

WaterfrontPokemonDeck:
	deck_list_start
	card_item WATER_ENERGY,           20
	card_item PSYCHIC_ENERGY,         5
	card_item MARILL,                 4
	card_item AZUMARILL,              3
	card_item GOLDEEN,                4
	card_item SEAKING,                3
	card_item PSYDUCK,                3
	card_item GOLDUCK,                2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item ENERGY_RESTORE,         2
	card_item SWITCH,                 2
	card_item POKENAV,                1
	card_item POKEMON_REVERSAL,       2
	card_item POTION,                 3
	card_item ENERGY_SWITCH,          1
	deck_list_end
	tx WaterfrontPokemonDeckName

LonelyFriendsDeck:
	deck_list_start
	card_item WATER_ENERGY,           18
	card_item DARKNESS_ENERGY,        4
	card_item CARVANHA,               4
	card_item SHARPEDO,               3
	card_item POOCHYENA_LV14,         3
	card_item MIGHTYENA_LV32,         2
	card_item WINGULL_LV10,           3
	card_item PELIPPER_LV30,          2
	card_item CHANSEY_EX,             1
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item SUPER_SCOOP_UP,         2
	card_item POTION,                 4
	card_item SWITCH,                 2
	card_item STRENGTH_CHARM,         3
	card_item POKEMON_REVERSAL,       2
	deck_list_end
	tx LonelyFriendsDeckName

SoundoftheWavesDeck:
	deck_list_start
	card_item WATER_ENERGY,           25
	card_item LOTAD,                  4
	card_item LOMBRE_LV24,            3
	card_item LUDICOLO,               2
	card_item WINGULL,                4
	card_item PELIPPER,               3
	card_item WAILMER,                2
	card_item WAILORD,                1
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        3
	card_item ELMS_TRAINING_METHOD,   1
	card_item RARE_CANDY,             2
	card_item ENERGY_REMOVAL_2,       2
	card_item STRENGTH_CHARM,         3
	card_item SWITCH,                 2
	deck_list_end
	tx SoundoftheWavesDeckName

PikachuDeck:
	deck_list_start
	card_item LIGHTNING_ENERGY,       26
	card_item PICHU,                  4
	card_item PIKACHU_LV12,           4
	card_item RAICHU_EX,              3
	card_item MAGNEMITE,              3
	card_item MAGNETON,               2
	card_item TV_REPORTER,            4
	card_item PROFESSOR_BIRCH,        2
	card_item SWITCH,                 4
	card_item POKE_BALL,              4
	card_item POTION,                 4
	deck_list_end
	tx PikachuDeckName

BoomBoomSelfdestructDeck:
	deck_list_start
	card_item LIGHTNING_ENERGY,       20
	card_item GRASS_ENERGY,           6
	card_item ELECTRIKE_LV13,         2
	card_item ELECTRIKE_LV15,         2
	card_item MANECTRIC_LV28,         2
	card_item MANECTRIC_LV35,         2
	card_item KOFFING,                3
	card_item WEEZING,                2
	card_item MAGNEMITE,              4
	card_item MAGNETON,               2
	card_item STEVENS_ADVICE,         2
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item ENERGY_SEARCH,          2
	card_item LUM_BERRY,              2
	card_item STRENGTH_CHARM,         3
	card_item SWITCH,                 2
	deck_list_end
	tx BoomBoomSelfdestructDeckName

PowerGeneratorDeck:
	deck_list_start
	card_item LIGHTNING_ENERGY,       26
	card_item ELEKID,                 4
	card_item ELECTABUZZ_LV35,        4
	card_item ELECTABUZZ_EX,          1
	card_item EEVEE,                  3
	card_item JOLTEON_LV29,           2
	card_item MAGNEMITE,              3
	card_item MAGNETON,               1
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item ELMS_TRAINING_METHOD,   2
	card_item SWITCH,                 2
	card_item LUM_BERRY,              2
	card_item STRENGTH_CHARM,         3
	card_item POTION,                 2
	deck_list_end
	tx PowerGeneratorDeckName

EtceteraDeck:
	deck_list_start
	card_item GRASS_ENERGY,           26
	card_item WURMPLE,                4
	card_item SILCOON,                3
	card_item BEAUTIFLY,              2
	card_item CASCOON,                2
	card_item DUSTOX,                 2
	card_item ODDISH_LV12,            3
	card_item CACNEA_LV12,            2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item ENERGY_RESTORE,         2
	card_item ENERGY_SEARCH,          2
	card_item POKE_BALL,              3
	card_item STRENGTH_CHARM,         2
	card_item POTION,                 2
	deck_list_end
	tx EtceteraDeckName

FlowerGardenDeck:
	deck_list_start
	card_item GRASS_ENERGY,           26
	card_item SEEDOT,                 4
	card_item NUZLEAF,                3
	card_item SHIFTRY,                2
	card_item TREECKO,                3
	card_item GROVYLE,                2
	card_item ODDISH_LV12,            3
	card_item BELLOSSOM,              1
	card_item ELMS_TRAINING_METHOD,   2
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item RARE_CANDY,             3
	card_item SWITCH,                 3
	card_item POTION,                 2
	card_item ENERGY_SEARCH,          2
	deck_list_end
	tx FlowerGardenDeckName

KaleidoscopeDeck:
	deck_list_start
	card_item GRASS_ENERGY,           24
	card_item FIGHTING_ENERGY,        2
	card_item VOLBEAT,                4
	card_item ILLUMISE,               4
	card_item SHROOMISH_LV12,         4
	card_item BRELOOM,                3
	card_item KECLEON,                3
	card_item SEVIPER,                1
	card_item TV_REPORTER,            2
	card_item PROFESSOR_BIRCH,        2
	card_item MR_BRINEYS_COMPASSION,  2
	card_item ENERGY_SEARCH,          2
	card_item SWITCH,                 4
	card_item POKEMON_REVERSAL,       3
	deck_list_end
	tx KaleidoscopeDeckName

GhostDeck:
	deck_list_start
	card_item PSYCHIC_ENERGY,         21
	card_item DARKNESS_ENERGY,        4
	card_item DUSKULL_LV9,            3
	card_item DUSKULL_LV18,           1
	card_item DUSCLOPS,               3
	card_item SABLEYE,                3
	card_item MURKROW,                2
	card_item LUNATONE,               2
	card_item WYNAUT,                 2
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item POKEMON_REVERSAL,       2
	card_item POTION,                 4
	card_item SUPER_SCOOP_UP,         2
	card_item SWITCH,                 2
	card_item STRENGTH_CHARM,         2
	deck_list_end
	tx GhostDeckName

NapTimeDeck:
	deck_list_start
	card_item PSYCHIC_ENERGY,         25
	card_item NATU,                   4
	card_item XATU,                   3
	card_item WYNAUT,                 3
	card_item WOBBUFFET,              3
	card_item RALTS_LV12,             3
	card_item KIRLIA_LV26,            1
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        3
	card_item SWITCH,                 3
	card_item STRENGTH_CHARM,         2
	card_item POKEMON_REVERSAL,       3
	card_item POTION,                 4
	deck_list_end
	tx NapTimeDeckName

StrangePowerDeck:
	deck_list_start
	card_item PSYCHIC_ENERGY,         26
	card_item RALTS,                  2
	card_item RALTS_LV11,             2
	card_item KIRLIA,                 1
	card_item KIRLIA_LV26,            2
	card_item GARDEVOIR,              2
	card_item GARDEVOIR_EX,           1
	card_item MEWTWO_EX,              1
	card_item LUNATONE,               2
	card_item BALTOY,                 2
	card_item SKITTY_LV16,            2
	card_item ELMS_TRAINING_METHOD,   2
	card_item STEVENS_ADVICE,         2
	card_item PROFESSOR_BIRCH,        2
	card_item RARE_CANDY,             3
	card_item ENERGY_REMOVAL_2,       2
	card_item WARP_POINT,             1
	card_item STRENGTH_CHARM,         2
	card_item DUAL_BALL,              1
	card_item SWITCH,                 2
	deck_list_end
	tx StrangePowerDeckName

FlyinPokemonDeck:
	deck_list_start
	card_item FIRE_ENERGY,            6
	card_item WATER_ENERGY,           6
	card_item LIGHTNING_ENERGY,       6
	card_item PSYCHIC_ENERGY,         3
	card_item DARKNESS_ENERGY,        2
	card_item RAINBOW_ENERGY,         3
	card_item EEVEE,                  4
	card_item FLAREON_LV28,           2
	card_item VAPOREON_LV42,          2
	card_item JOLTEON_LV29,           2
	card_item ESPEON,                 1
	card_item UMBREON,                1
	card_item DUNSPARCE,              3
	card_item KECLEON,                2
	card_item ZIGZAGOON_LV11,         2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        3
	card_item ENERGY_SEARCH,          3
	card_item COPYCAT,                2
	card_item POTION,                 2
	card_item SWITCH,                 2
	deck_list_end
	tx FlyinPokemonDeckName

LovelyNidoranDeck:
	deck_list_start
	card_item GRASS_ENERGY,           26
	card_item KOFFING,                4
	card_item WEEZING,                3
	card_item ODDISH_LV12,            3
	card_item SEVIPER,                3
	card_item SKITTY_LV15,            3
	card_item DELCATTY,               2
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item POKE_BALL,              2
	card_item SWITCH,                 2
	card_item STRENGTH_CHARM,         2
	card_item POTION,                 3
	deck_list_end
	tx LovelyNidoranDeckName

PoisonDeck:
	deck_list_start
	card_item GRASS_ENERGY,           26
	card_item EKANS,                  4
	card_item ARBOK,                  3
	card_item CACNEA_LV12,            2
	card_item CACNEA_LV14,            2
	card_item CACTURNE,               3
	card_item SHROOMISH_LV12,         3
	card_item BRELOOM,                1
	card_item STEVENS_ADVICE,         2
	card_item COPYCAT,                2
	card_item PROFESSOR_BIRCH,        2
	card_item TV_REPORTER,            2
	card_item SWITCH,                 2
	card_item POTION,                 3
	card_item ORAN_BERRY,             3
	deck_list_end
	tx PoisonDeckName

AngerDeck:
	deck_list_start
	card_item FIRE_ENERGY,            26
	card_item GROWLITHE,              4
	card_item ARCANINE_LV45,          3
	card_item ZANGOOSE,               3
	card_item TAILLOW,                3
	card_item SWELLOW,                2
	card_item MAGMAR_EX,              1
	card_item STEVENS_ADVICE,         2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item ENERGY_RESTORE,         2
	card_item ORACLE,                 1
	card_item STRENGTH_CHARM,         4
	card_item SWITCH,                 2
	card_item POKEMON_REVERSAL,       2
	deck_list_end
	tx AngerDeckName

FlamethrowerDeck:
	deck_list_start
	card_item FIRE_ENERGY,            26
	card_item CYNDAQUIL,              4
	card_item QUILAVA,                3
	card_item TYPHLOSION_EX,          1
	card_item EEVEE,                  4
	card_item FLAREON_LV28,           3
	card_item TORCHIC_LV12,           2
	card_item COMBUSKEN,              1
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item ELMS_TRAINING_METHOD,   1
	card_item ENERGY_RESTORE,         2
	card_item RARE_CANDY,             2
	card_item SWITCH,                 2
	card_item STRENGTH_CHARM,         2
	card_item POKEMON_REVERSAL,       2
	deck_list_end
	tx FlamethrowerDeckName

ReshuffleDeck:
	deck_list_start
	card_item FIRE_ENERGY,            26
	card_item NUMEL,                  4
	card_item CAMERUPT,               3
	card_item SLAKOTH,                4
	card_item VIGOROTH,               3
	card_item SLAKING,                1
	card_item KECLEON,                2
	card_item TV_REPORTER,            3
	card_item PROFESSOR_BIRCH,        2
	card_item ENERGY_RESTORE,         2
	card_item ENERGY_REMOVAL_2,       2
	card_item RARE_CANDY,             2
	card_item SWITCH,                 2
	card_item POKEMON_NURSE,          1
	card_item POTION,                 3
	deck_list_end
	db 0
	tx ReshuffleDeckName

ImakuniDeck:
	deck_list_start
	card_item WATER_ENERGY,           10
	card_item PSYCHIC_ENERGY,         15
	card_item PSYDUCK,                4
	card_item GOLDUCK,                3
	card_item WYNAUT,                 3
	card_item WOBBUFFET,              1
	card_item KECLEON,                3
	card_item DUSKULL_LV18,           4
	card_item DUNSPARCE,              2
	card_item MAGNETIC_STORM,         2
	card_item UNDERGROUND_EXPEDITION, 2
	card_item FRIEND_BALL,            2
	card_item LANETTES_NET_SEARCH,    1
	card_item PROFESSOR_BIRCH,        3
	card_item TV_REPORTER,            2
	card_item SWITCH,                 3
	deck_list_end
	tx ImakuniDeckName
