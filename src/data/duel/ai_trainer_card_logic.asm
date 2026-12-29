MACRO? ai_trainer_card_logic
	db \1 ; AI_TRAINER_CARD_PHASE_* constant
	dw \2 ; ID of trainer card
	dw \3 ; function for AI decision to play card
	dw \4 ; function for AI playing the card
ENDM

AITrainerCardLogic:
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, POTION,                 AIDecide_Potion_Phase07,                 AIPlay_Potion
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_10, POTION,                 AIDecide_Potion_Phase10,                 AIPlay_Potion
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, STRENGTH_CHARM,              AIDecide_StrengthCharm_Phase13,              AIPlay_StrengthCharm
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_14, STRENGTH_CHARM,              AIDecide_StrengthCharm_Phase14,              AIPlay_StrengthCharm
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_09, SWITCH,                 AIDecide_Switch,                         AIPlay_Switch
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, POKEMON_REVERSAL,           AIDecide_PokemonReversal,                     AIPlay_PokemonReversal
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_10, POKEMON_REVERSAL,           AIDecide_PokemonReversal,                     AIPlay_PokemonReversal
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_05, ENERGY_REMOVAL_2,         AIDecide_EnergyRemoval2,                  AIPlay_EnergyRemoval2
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, RARE_CANDY,        AIDecide_RareCandy,                 AIPlay_RareCandy
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_10, ENERGY_RESTORE,       AIDecide_EnergyRestore,                AIPlay_EnergyRestore
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_06, POKEMON_NURSE,         AIDecide_PokemonNurse,                  AIPlay_PokemonNurse
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, COPYCAT, AIDecide_Copycat,           AIPlay_Copycat
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_12, ENERGY_SEARCH,          AIDecide_EnergySearch,                   AIPlay_EnergySearch
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, DOUBLE_FULL_HEAL,              AIDecide_DoubleFullHeal,                       AIPlay_DoubleFullHeal
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_10, SUPER_SCOOP_UP,               AIDecide_SuperScoopUp,                        AIPlay_SuperScoopUp
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, DESERT_SHAMAN,                   AIDecide_DesertShaman,                           AIPlay_DesertShaman
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_05, CLAW_FOSSIL,          AIDecide_Fossil, AIPlay_Fossil
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_05, MYSTERIOUS_FOSSIL,      AIDecide_Fossil, AIPlay_Fossil
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_05, ROOT_FOSSIL,            AIDecide_Fossil, AIPlay_Fossil
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, POKE_BALL,              AIDecide_Pokeball,                       AIPlay_Pokeball
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, ELMS_TRAINING_METHOD,         AIDecide_ElmsTrainingMethod,                  AIPlay_ElmsTrainingMethod
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, PROFESSOR_OAKS_RESEARCH, AIDecide_ProfessorOaksResearch,         AIPlay_ProfessorOak
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, PROFESSOR_BIRCH,        AIDecide_ProfessorBirch,                 AIPlay_ProfessorOak
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, ORAN_BERRY,             AIDecide_OranBerry,                      AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, DESERT_RUINS,           AIDecide_DesertRuins,                    AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, TV_REPORTER,            AIDecide_TvReporter,                     AIPlay_DrawWithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, STEVENS_ADVICE,         AIDecide_StevensAdvice,                  AIPlay_ProfessorOak
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_10, MR_BRINEYS_COMPASSION,  AIDecide_MrBrineysCompassion,            AIPlay_SuperScoopUp
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_03, POKENAV,                AIDecide_Pokenav,                        AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, DUAL_BALL,              AIDecide_DualBall,                       AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, TOWN_VOLUNTEERS,        AIDecide_TownVolunteers,                 AIPlay_WithSelection_SameHand
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, UNDERGROUND_EXPEDITION, AIDecide_UndergroundExpedition,          AIPlay_DrawWithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_12, LADY_OUTING,            AIDecide_LadyOuting,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_09, WARP_POINT,             AIDecide_Switch,                         AIPlay_WarpPoint
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, LANETTES_NET_SEARCH,    AIDecide_LanettesNetSearch,              AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, WALLYS_TRAINING,        AIDecide_WallysTraining,                 AIPlay_WithSelection_SameHand
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, FRIEND_BALL,            AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_11, ENERGY_SWITCH,          AIDecide_EnergySwitch,                   AIPlay_WithSelection_SameHand
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, ORACLE,                 AIDecide_ElmsTrainingMethod,             AIPlay_WithSelection_SameHand
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, LUM_BERRY,              AIDecide_OranBerry,                      AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, CRYSTAL_SHARD,          AIDecide_CrystalShard,                   AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, MAGNETIC_STORM,         AIDecide_MagneticStorm,                  AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, HIGH_PRESSURE_SYSTEM,   AIDecide_HighPressureSystem,             AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, LOW_PRESSURE_SYSTEM,    AIDecide_LowPressureSystem,              AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, TEAM_MAGMA_BALL,        AIDecide_DualBall,                       AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, MAXIE,                  AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_12, TEAM_MAGMA_CONSPIRATOR, AIDecide_TeamMagmaConspirator,           AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, MASTER_BALL,            AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, FAST_BALL,              AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_12, TEAM_AQUA_CONSPIRATOR,  AIDecide_TeamMagmaConspirator,           AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, ISLAND_CAVE,            AIDecide_IslandCave,                     AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, JUGGLER,                AIDecide_Juggler,                        AIPlay_DrawWithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, RELIC_HUNTER,           AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, APRICORN_MAKER,         AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, TRAVELING_SALESMAN,     AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, MYSTERY_ZONE,           AIDecide_UsableStadium,                  AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, ANCIENT_RUINS,          AIDecide_UsableStadium,                  AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, ANCIENT_TECHNICAL_MACHINE_ROCK, AIDecide_TechnicalMachineRock,   AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_02, TEAM_AQUA_BALL,         AIDecide_DualBall,                       AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, ARCHIE,                 AIDecide_FriendBall,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, TEAM_AQUA_BELT,         AIDecide_AquaBelt,                       AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, TEAM_AQUA_HIDEOUT,      AIDecide_AquaHideout,                    AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, TEAM_AQUA_TECHNICAL_MACHINE_01, AIDecide_AquaTechnicalMachine,           AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, TEAM_AQUA_SCHEMER,      AIDecide_TeamSchemer,                    AIPlay_DrawWithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, TEAM_MAGMA_BELT,        AIDecide_MagmaBelt,                      AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, TEAM_MAGMA_HIDEOUT,     AIDecide_MagmaHideout,                   AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, TEAM_MAGMA_TECHNICAL_MACHINE_01, AIDecide_MagmaTechnicalMachine,          AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_15, TEAM_MAGMA_SCHEMER,     AIDecide_TeamSchemer,                    AIPlay_DrawWithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, BALLOON_BERRY,          AIDecide_BalloonBerry,                   AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, BUFFER_PIECE,           AIDecide_BufferPiece,                    AIPlay_Tool
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_10, ENERGY_RECYCLE_SYSTEM,  AIDecide_EnergyRecycleSystem,            AIPlay_EnergyRecycleSystem
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, ANCIENT_TECHNICAL_MACHINE_ICE, AIDecide_IceMachine,                     AIPlay_WithSelection
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_13, ANCIENT_TOMB,           AIDecide_AncientTomb,                    AIPlay_Bill
	ai_trainer_card_logic AI_TRAINER_CARD_PHASE_07, LIFE_HERB,              AIDecide_LifeHerb,                       AIPlay_LifeHerb
	db $ff
