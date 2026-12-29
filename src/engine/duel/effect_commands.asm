EffectCommands::
; Each attack has a two-byte effect pointer (attack's 7th param) that points to one of these structures.
; Similarly, trainer cards have a two-byte pointer (7th param) to one of these structures, which determines the card's function.
; Energy cards also point to one of these, but their data is just $00.
;	db EFFECTCMDTYPE_* ($01 - $0a)
;	dw Function
;	...
;	db $00

; Commands are associated to a time or a scope (EFFECTCMDTYPE_*) that determines when their function is executed during the turn.
; - EFFECTCMDTYPE_INITIAL_EFFECT_1: Executed right after attack or trainer card is used. Bypasses Smokescreen and Sand Attack effects.
; - EFFECTCMDTYPE_INITIAL_EFFECT_2: Executed right after attack, Pokemon Power, or trainer card is used.
; - EFFECTCMDTYPE_DISCARD_ENERGY: For attacks or trainer cards that require putting one or more attached energy cards into the discard pile.
; - EFFECTCMDTYPE_REQUIRE_SELECTION: For attacks, Pokemon Powers, or trainer cards requiring the user to select a card (from e.g. play area screen or card list).
; - EFFECTCMDTYPE_BEFORE_DAMAGE: Effect command of an attack executed prior to the damage step. For trainer card or Pokemon Power, usually the main effect.
; - EFFECTCMDTYPE_AFTER_DAMAGE: Effect command executed after the damage step.
; - EFFECTCMDTYPE_AI_SWITCH_DEFENDING_PKMN: For attacks that may result in the defending Pokemon being switched out. Called only for AI-executed attacks.
; - EFFECTCMDTYPE_PKMN_POWER_TRIGGER: Pokemon Power effects that trigger the moment the Pokemon card is played.
; - EFFECTCMDTYPE_AI: Used for AI scoring.
; - EFFECTCMDTYPE_AI_SELECTION: When AI is required to select a card

; Attacks that have an EFFECTCMDTYPE_REQUIRE_SELECTION also must have either an EFFECTCMDTYPE_AI_SWITCH_DEFENDING_PKMN or an
; EFFECTCMDTYPE_AI_SELECTION (for anything not involving switching the defending Pokemon), to handle selections involving the AI.

; Similar attack effects of different Pokemon cards all point to a different command list,
; even though in some cases their commands and function pointers match.

; Function name examples
;	PoisonEffect                     ; generic effect shared by multiple attacks.
;	Paralysis50PercentEffect         ;
;	NuzleafStiffenEffect              ; unique effect from an attack known by multiple cards.
;	SilcoonStiffenEffect             ;
;	AcidEffect                       ; unique effect from an attack known by a single card
;	FoulOdorEffect                   ;
;	SpitPoison_Poison50PercentEffect ; unique effect made of more than one command.
;	SpitPoison_AIEffect              ;

EkansSpitPoisonEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SpitPoison_Poison50PercentEffect
	dbw EFFECTCMDTYPE_AI, SpitPoison_AIEffect
	db  $00

EkansWrapEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

GloomPoisonPowderEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonEffect
	dbw EFFECTCMDTYPE_AI, GloomPoisonPowder_AIEffect
	db  $00

GloomFoulOdorEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, FoulOdorEffect
	db  $00

ZubatSupersonicEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ZubatSupersonicEffect
	db  $00

ExeggcuteHypnosisEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SleepEffect
	db  $00

NidokingToxicEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Toxic_DoublePoisonEffect
	dbw EFFECTCMDTYPE_AI, Toxic_AIEffect
	db  $00

NidorinaDoubleKickEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, NidorinaDoubleKick_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, NidorinaDoubleKick_AIEffect
	db  $00

SceptileEnergyTransEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, EnergyTrans_CheckPlayArea
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyTrans_TransferEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, EnergyTrans_AIEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyTrans_PrintProcedure
	db  $00

KinglerFlailEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, KinglerFlail_HPCheck
	dbw EFFECTCMDTYPE_AI, KinglerFlail_AIEffect
	db  $00

LaprasConfuseRayEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Confusion50PercentEffect
	db  $00

FlareonFlamethrowerEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, FlareonFlamethrower_CheckEnergy
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, FlareonFlamethrower_PlayerSelectEffect
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, FlareonFlamethrower_DiscardEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, FlareonFlamethrower_AISelectEffect
	db  $00

MagmarSmokescreenEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, MagmarSmokescreenEffect
	db  $00

FlareonRageEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, FlareonRage_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, FlareonRage_AIEffect
	db  $00

HypnoDarkMindEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, HypnoDarkMind_DamageBenchEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, HypnoDarkMind_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, HypnoDarkMind_AISelectEffect
	db  $00

MewPsyshockEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

MewtwoEnergyAbsorptionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, MewtwoEnergyAbsorption_CheckDiscardPile
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, MewtwoEnergyAbsorption_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, MewtwoEnergyAbsorption_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, MewtwoEnergyAbsorption_AISelectEffect
	db  $00

DugtrioEarthquakeEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, EarthquakeEffect
	db  $00

ElectabuzzThundershockEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

ZapdosThunderboltEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ThunderboltEffect
	db  $00

RaichuAgilityEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, RaichuAgilityEffect
	db  $00

JolteonDoubleKickEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, JolteonDoubleKick_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, JolteonDoubleKick_AIEffect
	db  $00

EeveeQuickAttackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EeveeQuickAttack_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, EeveeQuickAttack_AIEffect
	db  $00

KangaskhanFetchEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FetchEffect
	db  $00

TrainerCardAsPokemonEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, TrainerCardAsPokemon_BenchCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, TrainerCardAsPokemon_DiscardEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, TrainerCardAsPokemon_PlayerSelectSwitch
	db  $00

DoubleColorlessEnergyEffectCommands:
	db  $00

PsychicEnergyEffectCommands:
	db  $00

FightingEnergyEffectCommands:
	db  $00

LightningEnergyEffectCommands:
	db  $00

WaterEnergyEffectCommands:
	db  $00

FireEnergyEffectCommands:
	db  $00

GrassEnergyEffectCommands:
	db  $00

EnergySwitchEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySwitch_Check
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, EnergySwitch_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, EnergySwitch_MoveEnergyEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, EnergySwitch_AISelection
	db  $00

MagneticStormEffectCommands:
	db  $00

EnergyRemoval2EffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRemoval_EnergyCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, EnergyRemoval_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyRemoval2_DiscardEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, EnergyRemoval_AISelection
	db  $00

EnergyRestoreEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyRestore_AddToHandEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyRestore_PlayerSelection
	db  $00

EnergySearchEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergySearch_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, EnergySearch_PlayerSelection
	db  $00

StevensAdviceEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, StevensAdvice_HandDeckCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, StevensAdvice_DrawEffect
	db  $00

PotionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Potion_DamageCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, Potion_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Potion_HealEffect
	db  $00

LanettesNetSearchEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LanettesNetSearch_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LanettesNetSearch_AISelection
	db  $00

DualBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, DualBall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, DualBall_AISelection
	db  $00

LumBerryEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Tool_PlayAreaCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Tool_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

FossilEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Fossil_BenchCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Fossil_PlaceInPlayAreaEffect
	db  $00

DoubleFullHealEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, FullHeal_StatusCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, FullHeal_ClearStatusEffect
	db  $00

CopycatEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, CopycatEffect
	db  $00

OracleEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Oracle_ReorderDeckEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Oracle_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Oracle_AISelection
	db  $00

MrBrineysCompassionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ScoopUp_BenchCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, MrBriney_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ReturnPokemonAndCardsToHandEffect
	db  $00

StrengthCharmEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Tool_PlayAreaCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Tool_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

SwitchEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Switch_BenchCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, Switch_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Switch_SwitchEffect
	db  $00

PokemonNurseEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, PokemonNurse_DamageCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, PokemonNurse_PlayerSelection
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PokemonNurse_HealDiscardEnergyEffect
	db  $00

FriendBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, FriendBall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, FriendBall_AISelection
	db  $00

RareCandyEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, RareCandy_HandPlayAreaCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, RareCandy_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, RareCandy_EvolveEffect
	db  $00

SuperScoopUpEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ScoopUp_BenchCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, ScoopUp_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SuperScoopUp_ReturnToHandEffect
	db  $00

ElmsTrainingMethodEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergySearch_AddToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, ElmsTrainingMethod_PlayerSelection
	db  $00

PokenavEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Pokenav_ReorderDeckEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Pokenav_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Pokenav_AISelection
	db  $00

TvReporterEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, TvReporter_DrawDiscardEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TvReporter_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TvReporter_AISelection
	db  $00

DesertShamanEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DesertShamanEffect
	db  $00

UndergroundExpeditionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, UndergroundExpedition_AddToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, UndergroundExpedition_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, UndergroundExpedition_AISelection
	db  $00

PokeBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, PokeBall_DeckCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PokeBall_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, PokeBall_PlayerSelection
	db  $00

TownVolunteersEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, TownVolunteers_DiscardPileCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, TownVolunteers_ReturnToDeckEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TownVolunteers_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TownVolunteers_AISelection
	db  $00

CrystalShardEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Tool_PlayAreaCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Tool_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

WallysTrainingEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, WallysTraining_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, WallysTraining_EvolveEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, WallysTraining_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, WallysTraining_AISelection
	db  $00

WarpPointEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, WarpPoint_BenchCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, WarpPoint_SwitchEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, WarpPoint_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, WarpPoint_AISelection
	db  $00

LadyOutingEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergySearch_DeckCheck
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LadyOuting_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LadyOuting_AISelection
	db  $00

PokemonReversalEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, GustOfWind_BenchCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, GustOfWind_PlayerSelection
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PokemonReversal_SwitchEffect
	db  $00

; ---- effects for cards added by this hack ----

OranBerryEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Tool_PlayAreaCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Tool_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

ProfessorBirchEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ProfessorBirch_HandDeckCheck
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ProfessorBirchEffect
	db  $00

; a Stadium has no effect when played, only while it is in play
DesertRuinsEffectCommands:
	db  $00

ProfessorOaksResearchEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ProfessorOaksResearchEffect
	db  $00

; ---- Hoenn cards ----

GrovylePoisonBreathEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonEffect
	db  $00

GrovyleSwiftEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ElectrodeSonicboom_UnaffectedByColorEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ElectrodeSonicboom_NullEffect
	dbw EFFECTCMDTYPE_AI, ElectrodeSonicboom_UnaffectedByColorEffect
	db  $00

SceptileLizardPoisonEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, LizardPoisonEffect
	db  $00

SceptileTailRapEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, TailRap_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, TailRap_AIEffect
	db  $00

TorchicFireworksEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Fireworks_CoinEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Fireworks_DiscardEffect
	db  $00

CombuskenDoubleKickEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DragoniteLv45Slam_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, DragoniteLv45Slam_AIEffect
	db  $00

BlazikenFirestarterEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, Firestarter_Check
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Firestarter_AttachEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, Firestarter_PlayerSelectEffect
	db  $00

BlazikenFireStreamEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CombuskenFlamethrower_CheckEnergy
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, CombuskenFlamethrower_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FireStream_BenchDamageEffect
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, CombuskenFlamethrower_DiscardEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, CombuskenFlamethrower_AISelectEffect
	db  $00

MudkipFurySwipesEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, NidoranFFurySwipes_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, NidoranFFurySwipes_AIEffect
	db  $00

MarshtompBubbleEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

SwampertWaterCallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, WaterCall_Check
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, WaterCall_AttachEffect
	db  $00

SwampertHypnoSplashEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SleepEffect
	db  $00

RaltsHypnoblastEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SleepEffect
	db  $00

KirliaDazzleDanceEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Confusion50PercentEffect
	db  $00

KirliaLifeDrainEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, LifeDrainEffect
	dbw EFFECTCMDTYPE_AI, LifeDrain_AIEffect
	db  $00

GardevoirPsyShadowEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, PsyShadow_Check
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PsyShadow_AttachEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, PsyShadow_PlayerSelectEffect
	db  $00

GardevoirEnergyBurstEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyBurst_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, EnergyBurst_AIEffect
	db  $00

PoochyenaShadowBindEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ShadowBindEffect
	db  $00

MightyenaAmbushEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Ambush_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, Ambush_AIEffect
	db  $00

WurmpleSignsOfEvolutionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, SignsOfEvolution_DeckCheck
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SignsOfEvolution_AddToHandEffect
	db  $00

WurmplePoisonBarbEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonEffect
	db  $00

SilcoonHardCocoonEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, TransparencyEffect
	db  $00

SilcoonGooeyThreadEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ShadowBindEffect
	db  $00

BeautiflyStunSporeEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

BeautiflyParallelGainEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FieldMedicEffect
	db  $00

ShroomishSleepPowderEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SleepEffect
	db  $00

BreloomBattleBlastEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, BattleBlastEffect
	dbw EFFECTCMDTYPE_AI, BattleBlastEffect
	db  $00

SlakothClawEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	dbw EFFECTCMDTYPE_AI, HornHazard_AIEffect
	db  $00

SlakothSlackOffEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, SlackOff_CheckDamage
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SlackOffEffect
	db  $00

VigorothFurySwipesEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, TripleCoin20_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, TripleCoin20_AIEffect
	db  $00

VigorothRageEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, CuboneRage_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, CuboneRage_AIEffect
	db  $00

SlakingLazyEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, TransparencyEffect
	db  $00

SlakingCriticalMoveEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, DiscardBasicEnergy_Check1
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, DiscardBasicEnergy_PlayerSelect1
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LoafAroundEffect
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, DiscardBasicEnergy_Discard1
	dbw EFFECTCMDTYPE_AI_SELECTION, DiscardBasicEnergy_AISelect
	db  $00

NosepassInvisibleHandEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, InvisibleHand_Check
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SearchDeck_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, SearchDeck_PlayerSelect1
	dbw EFFECTCMDTYPE_AI_SELECTION, SearchDeck_AISelect1
	db  $00

NosepassRepulsionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Repulsion_CheckBench
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Repulsion_CoinEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Repulsion_ReturnEffect
	db  $00

SkittyMinorErrandEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SearchDeck_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, SearchDeck_PlayerSelect2Energy
	dbw EFFECTCMDTYPE_AI_SELECTION, SearchDeck_AISelect2Energy
	db  $00

SkittyLullabyEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SleepEffect
	db  $00

SkittyLungeEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	dbw EFFECTCMDTYPE_AI, Lunge_AIEffect
	db  $00

DelcattyEnergyDrawEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, EnergyDraw_Check
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyDraw_DiscardDrawEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyDraw_PlayerSelectEffect
	db  $00

DelcattyMaxEnergySourceEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, MaxEnergySourceEffect
	dbw EFFECTCMDTYPE_AI, MaxEnergySource_AIEffect
	db  $00

ZigzagoonFurySwipesEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, NidoranFFurySwipes_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, NidoranFFurySwipes_AIEffect
	db  $00

LinooneSeekOutEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SearchDeck_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, SearchDeck_PlayerSelect2
	dbw EFFECTCMDTYPE_AI_SELECTION, SearchDeck_AISelect2
	db  $00

LinooneContinuousHeadbuttEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ContinuousHeadbutt_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, ContinuousHeadbutt_AIEffect
	db  $00

MakuhitaFlingEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FlingSwitchEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FlingSelectEffect
	dbw EFFECTCMDTYPE_AI_SWITCH_DEFENDING_PKMN, FlingSelectEffect
	db  $00

HariyamaShoveEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

HariyamaSlapDownEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SlapDown_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, SlapDown_AIEffect
	db  $00

PhanpyTremblerEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ClampEffect
	db  $00

DonphanRendEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Rend_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, Rend_AIEffect
	db  $00

DonphanDoubleSpinEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleSpin_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, DoubleSpin_AIEffect
	db  $00

WailmerRestEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, WailmerRestEffect
	db  $00

WailmerWaterGunEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, WailmerWaterGunEffect
	dbw EFFECTCMDTYPE_AI, WailmerWaterGunEffect
	db  $00

WailordTakeDownEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, WailordTakeDown_RecoilEffect
	db  $00

NumelBurnOffEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Burn50PercentEffect
	db  $00

CameruptLavaBurnEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GengarDarkMind_DamageBenchEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, GengarDarkMind_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, GengarDarkMind_AISelectEffect
	db  $00

CameruptFireSpinEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, DiscardBasicEnergy_Check2
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, DiscardBasicEnergy_PlayerSelect2
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, DiscardBasicEnergy_Discard2
	dbw EFFECTCMDTYPE_AI_SELECTION, DiscardBasicEnergy_AISelect
	db  $00

AronDoubleStabEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleStab_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, DoubleStab_AIEffect
	db  $00

LaironMagnitudeEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LaironMagnitudeEffect
	db  $00

LaironOneTwoStrikeEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, OneTwoStrike_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, OneTwoStrike_AIEffect
	db  $00

AggronRetaliateEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Retaliate_DamageEffect
	dbw EFFECTCMDTYPE_AI, Retaliate_AIEffect
	db  $00

AggronDoubleLariatEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleLariat_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, DoubleLariat_AIEffect
	db  $00

MetalEnergyEffectCommands:
	db  $00

DarknessEnergyEffectCommands:
	db  $00

SeedotSurpriseAttackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	dbw EFFECTCMDTYPE_AI, HornHazard_AIEffect
	db  $00

NuzleafSteadyPunchEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SteadyPunch_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, SteadyPunch_AIEffect
	db  $00

ShiftryFeintAttackEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FeintAttack_DamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, FeintAttack_AISelectEffect
	db  $00

LotadBlotEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Blot_HealEffect
	db  $00

LombreSurpriseEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SurpriseEffect
	db  $00

LombreFurySwipesEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, TripleCoin20_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, TripleCoin20_AIEffect
	db  $00

LudicoloRainDishEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, TransparencyEffect
	db  $00

LudicoloHydroPunchEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HydroPunchEffect
	dbw EFFECTCMDTYPE_AI, HydroPunchEffect
	db  $00

WingullSurpriseAttackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	dbw EFFECTCMDTYPE_AI, Expect0To20_AIEffect
	db  $00

PelipperWaterGunEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PelipperWaterGunEffect
	dbw EFFECTCMDTYPE_AI, PelipperWaterGunEffect
	db  $00

ElectrikeSuperThunderWaveEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

ElectrikeChargeEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Charge_CheckDiscardPile
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Charge_AttachEffect
	db  $00

ManectricThundershockEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Paralysis50PercentEffect
	db  $00

ManectricGigashockEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Gigashock_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, Gigashock2_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, Gigashock2_AISelectEffect
	db  $00

ManectricAttractCurrentEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, EnergySpike_AttachEnergyEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, AttractCurrent_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, AttractCurrent_AISelectEffect
	db  $00

SwellowDriveOffEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, DriveOff_Check
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DriveOff_SwitchEffect
	db  $00

VolbeatToxicVibrationEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ToxicVibrationEffect
	db  $00

IllumiseChaoticNoiseEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ChaoticNoiseEffect
	db  $00

ZangooseTargetSlashEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, TargetSlash_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, TargetSlash_AIEffect
	db  $00

ZangooseSuperSlashEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SuperSlash_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, SuperSlash_AIEffect
	db  $00

SeviperExtraPoisonEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ExtraPoison_StatusEffect
	db  $00

SeviperDeadlyPoisonEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, DeadlyPoison_PlayerSelectEffect
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DeadlyPoison_PoisonEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, DeadlyPoison_AISelectEffect
	db  $00

DuskullDarkMindEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GengarDarkMind_DamageBenchEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, GengarDarkMind_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, GengarDarkMind_AISelectEffect
	db  $00

DuskullSurpriseEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SurpriseEffect
	db  $00

DuskullConfuseRayEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Confusion50PercentEffect
	db  $00

DusclopsJudgementEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Judgement_KnockOutEffect
	dbw EFFECTCMDTYPE_AI, Judgement_AIEffect
	db  $00

ElectrikeThunderJoltEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ThunderJolt_Recoil50PercentEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ThunderJolt_RecoilEffect
	db  $00

ManectricThunderJoltEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ThunderJolt_Recoil50PercentEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ThunderJolt_RecoilEffect
	db  $00

VolbeatPesterEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Pester_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, Pester_AIEffect
	db  $00

IllumisePesterEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Pester_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, Pester_AIEffect
	db  $00

DuskullHauntEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ElectrodeSonicboom_UnaffectedByColorEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ElectrodeSonicboom_NullEffect
	dbw EFFECTCMDTYPE_AI, ElectrodeSonicboom_UnaffectedByColorEffect
	db  $00

DusclopsRandomCurseEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ElectrodeSonicboom_UnaffectedByColorEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ElectrodeSonicboom_NullEffect
	dbw EFFECTCMDTYPE_AI, ElectrodeSonicboom_UnaffectedByColorEffect
	db  $00

BeautiflyWitheringDustEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ThickSkinnedEffect
	db  $00

ZangoosePoisonResistanceEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ThickSkinnedEffect
	db  $00

IllumiseGlowingScreenEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ThickSkinnedEffect
	db  $00

VolbeatUpliftingGlowEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ThickSkinnedEffect
	db  $00

AmnesiaEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Amnesia_CheckAttacks
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, PlayerPickAttackForAmnesia
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ApplyAmnesiaToAttack
	dbw EFFECTCMDTYPE_AI_SELECTION, Amnesia_AISelectEffect
	db  $00

ChanseyExHealingEggEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, HealingEgg_HealEffect
	db  $00

ChanseyExDoubleEdgeEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ChanseyExDoubleEdgeEffect
	db  $00

ElectabuzzExQuickAttackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ElectabuzzQuickAttack_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, ElectabuzzExQuickAttack_AIEffect
	db  $00

HitmonchanExSteadyPunchEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SteadyPunch_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, HitmonchanExSteadyPunch_AIEffect
	db  $00

HitmonchanExSkyUppercutEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SkyUppercut_IgnoreResistanceEffect
	dbw EFFECTCMDTYPE_AI, SkyUppercut_AIEffect
	db  $00

LaprasExEnergyBallEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyBall_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, EnergyBall_AIEffect
	db  $00

LaprasExConfuseRayEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ConfusionEffect
	db  $00

SneaselExDoubleScratchEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleScratch_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, DoubleScratch_AIEffect
	db  $00

SneaselExBeatUpEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, BeatUp_MultiplierEffect
	dbw EFFECTCMDTYPE_AI, BeatUp_AIEffect
	db  $00

AggronExRendEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Rend30_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, Rend30_AIEffect
	db  $00

AggronExMetalSurgeEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, MetalSurge_BenchDamageEffect
	db  $00

GardevoirExFeedbackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Feedback_DamageEffect
	dbw EFFECTCMDTYPE_AI, Feedback_AIEffect
	db  $00

GardevoirExPsystormEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Psystorm_DamageEffect
	dbw EFFECTCMDTYPE_AI, Psystorm_AIEffect
	db  $00

RaichuExDazzleBlastEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Confusion50PercentEffect
	db  $00

MagmarExSuperSingeEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, BurnEffect
	db  $00

KoffingDoubleEdgeEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Recoil10Effect
	db  $00

WeezingConfusionGasEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ConfusionEffect
	db  $00

WeezingPoisonSmogEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FireStream_BenchDamageEffect
	db  $00

ArcanineBurnUpEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, BurnUp_DiscardEffect
	db  $00

GolduckChaosFlashEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, ChaosFlash_Check
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ChaosFlash_ConfuseEffect
	db  $00

GolduckSpecialBlowEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, SpecialBlow_DamageBoostEffect
	dbw EFFECTCMDTYPE_AI, SpecialBlow_AIEffect
	db  $00

SeakingWaterArrowEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, WaterArrow_ArenaDamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, WaterArrow_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, WaterArrow_AISelectEffect
	dbw EFFECTCMDTYPE_AI, WaterArrow_AIEffect
	db  $00

ElectabuzzThunderSpearEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ThunderSpear_ArenaDamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, ThunderSpear_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, FeintAttack_AISelectEffect
	dbw EFFECTCMDTYPE_AI, ThunderSpear_AIEffect
	db  $00

ElectabuzzPlasmaEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Plasma_AttachEffect
	db  $00

EeveeSignsOfEvolutionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EeveeSignsOfEvolution_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, EeveeSignsOfEvolution_AISelection
	db  $00

JolteonLightningStrikeEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, LightningStrike_PlayerSelectEffect
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, LightningStrike_DamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LightningStrike_DiscardEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, LightningStrike_AISelectEffect
	dbw EFFECTCMDTYPE_AI, LightningStrike_AIEffect
	db  $00

VaporeonAquaSonicEffectCommands:
	db  $00

TeamAssemblyEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PutChosenCardsOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamAssembly_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamAssembly_AISelection
	db  $00

LileepInfluenceEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PutChosenCardsOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Influence_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Influence_AISelection
	db  $00

AnorithFastEvolutionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, FastEvolution_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, FastEvolution_AISelection
	db  $00

OmastarPullDownEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckOpponentHasEvolvedPokemon
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, PullDown_DevolveEffect
	db  $00

LileepTimeSpiralEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckOpponentHasEvolvedPokemon
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, TimeSpiral_PlayerSelection
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, TimeSpiral_DevolveEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, TimeSpiral_AISelection
	db  $00

OmastarHydrocannonEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Hydrocannon_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, Hydrocannon_AIEffect
	db  $00

KabutopsExHydrocutterEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Hydrocutter_MultiplierEffect
	far_effect EFFECTCMDTYPE_AI, Hydrocutter_AIEffect
	db  $00

SpiralDrainEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SpiralDrain_HealEffect
	db  $00

CradilyLurePoisonEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LurePoison_SwitchAndPoisonEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LurePoison_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LurePoison_AISelection
	db  $00

HariyamaSuperSlapPushEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Damage20Effect
	dbw EFFECTCMDTYPE_AI, Damage20_AIEffect
	db  $00

HariyamaMegaThrowEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MegaThrow_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, MegaThrow_AIEffect
	db  $00

DiscardFromHandEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, DiscardRandomCardFromHandEffect
	db  $00

CantRetreatEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, CantRetreatEffect
	db  $00

PelipperStockpileEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, StockpileEffect
	db  $00

PelipperSpitUpEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SpitUp_DamageEffect
	far_effect EFFECTCMDTYPE_AI, SpitUp_AIEffect
	db  $00

PelipperSwallowEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Swallow_DamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, Swallow_HealEffect
	far_effect EFFECTCMDTYPE_AI, Swallow_AIEffect
	db  $00

SharpedoDarkSlashEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, DarkSlash_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DarkSlash_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DarkSlash_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, DarkSlash_AISelection
	db  $00

CombuskenLungeEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	far_effect EFFECTCMDTYPE_AI, Lunge50_AIEffect
	db  $00

DelcattyEnergyCallEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, EnergyCall_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyCall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, EnergyCall_AISelection
	db  $00

DelcattyCannonballEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Cannonball_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, Cannonball_AIEffect
	db  $00

KirliaRemovalBeamEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GolduckHyperBeam_DiscardEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, RemovalBeam_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, RemovalBeam_AISelection
	db  $00

AronTearyEyesEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, TearyEyesEffect
	db  $00

LinkBlastEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LinkBlast_DamageEffect
	far_effect EFFECTCMDTYPE_AI, LinkBlast_AIEffect
	db  $00

SkittyPlusEnergyEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, PlusEnergy_CheckHand
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, PlusEnergy_PlayerSelection
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, PlusEnergy_AttachEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, PlusEnergy_AISelection
	db  $00

PoisonBreath50EffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Poison50PercentEffect
	db  $00

QuilavaBurningClawEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, BurningClaw_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, BurningClaw_BurnEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DarkSlash_DiscardEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, BurningClaw_AISelection
	db  $00

TyphlosionExRingOfFireEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, RingOfFireEffect
	db  $00

TyphlosionExSplitBlastEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, DiscardAnyEnergy_PlayerSelection
	far_effect EFFECTCMDTYPE_DISCARD_ENERGY, DarkSlash_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, DiscardAnyEnergy_AISelection
	db  $00

BaltoyRapidSpinEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, RapidSpin_SwitchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, RapidSpin_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, RapidSpin_AISelection
	far_effect EFFECTCMDTYPE_AI_SWITCH_DEFENDING_PKMN, RapidSpin_OpponentSelection
	db  $00

ShroomishGrowthSpurtEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, GrowthSpurt_CheckHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, GrowthSpurt_AttachEffect
	db  $00

NuzleafRazorWindEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	far_effect EFFECTCMDTYPE_AI, RazorWind60_AIEffect
	db  $00

ShiftryFanAwayEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, FanAway_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, FanAway_ReturnEnergyEffect
	db  $00

ShiftryLightTouchThrowEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, LightTouchThrow_DamageEffect
	far_effect EFFECTCMDTYPE_AI, LightTouchThrow_AIEffect
	db  $00

XatuHealingWindEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, XatuHealingWind_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, XatuHealingWind_HealEffect
	db  $00

XatuPsyimpactEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, Psyimpact_DamageCountersEffect
	far_effect EFFECTCMDTYPE_AI, Psyimpact_AIEffect
	db  $00

SandslashSandSwirlEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SandSwirlEffect
	dbw EFFECTCMDTYPE_AI, Damage20_AIEffect
	db  $00

FearowRendEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, FearowRend_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, FearowRend_AIEffect
	db  $00

EspeonEnergyCrushEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyCrush_DamageEffect
	far_effect EFFECTCMDTYPE_AI, EnergyCrush_AIEffect
	db  $00

DelcattyUltraEnergySourceEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, UltraEnergySource_DamageEffect
	far_effect EFFECTCMDTYPE_AI, UltraEnergySource_AIEffect
	db  $00

KirliaLinkBlastEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LinkBlast30_DamageEffect
	far_effect EFFECTCMDTYPE_AI, LinkBlast30_AIEffect
	db  $00

VigorothFocusedSlashEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, FocusedSlash_DamageEffect
	far_effect EFFECTCMDTYPE_AI, FocusedSlash_AIEffect
	db  $00

AronSteelHeadbuttEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SteelHeadbutt_DamageEffect
	far_effect EFFECTCMDTYPE_AI, SteelHeadbutt_AIEffect
	db  $00

MarillDoubleBubbleEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleBubble_DamageEffect
	far_effect EFFECTCMDTYPE_AI, DoubleBubble_AIEffect
	db  $00

AzumarillMaxBubblesEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MaxBubbles_DamageEffect
	far_effect EFFECTCMDTYPE_AI, MaxBubbles_AIEffect
	db  $00

RaltsPsychicBoomEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, PsychicBoom_DamageEffect
	far_effect EFFECTCMDTYPE_AI, PsychicBoom_AIEffect
	db  $00

WailordExDwindlingWaveEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DwindlingWave_DamageEffect
	far_effect EFFECTCMDTYPE_AI, DwindlingWave_AIEffect
	db  $00

SteelixSpinningTailEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Damage20Effect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, MetalSurge_BenchDamageEffect
	dbw EFFECTCMDTYPE_AI, Damage20_AIEffect
	db  $00

SlakothLazyPunchEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LoafAroundEffect
	db  $00

LinooneSniffOutEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, SniffOut_CheckDiscardPile
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, EnergyRestore_AddToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, SniffOut_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, SniffOut_AISelection
	db  $00

SkittyEnergyCatchEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, EnergyRestore_AddToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyCatch_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, EnergyCatch_AISelection
	db  $00

DunsparceStrikeAndRunEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, StrikeAndRunEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, StrikeAndRun_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, StrikeAndRun_AISelection
	db  $00

AzumarillDrizzleEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, Drizzle_CheckHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, Drizzle_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Drizzle_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Drizzle_AISelection
	db  $00

WailordExSuperDeepDiveEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Teleport_CheckBench
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SuperDeepDiveEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, Teleport_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, RapidSpin_AISelection
	db  $00

LunarEclipseEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, LunarEclipse_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LunarEclipse_ChangeTypeEffect
	db  $00

SolarEclipseEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, SolarEclipse_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SolarEclipse_ChangeTypeEffect
	db  $00

CosmicDrawEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CosmicDraw_Check
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, CosmicDraw_DrawEffect
	db  $00

MawileScamEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckOpponentHasHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, Scam_ShuffleEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Scam_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Scam_AISelection
	db  $00

MawileMetalHookEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MetalHook_SwitchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LurePoison_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LurePoison_AISelection
	db  $00

SableyeSupernaturalEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckOpponentHasHand
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, SupernaturalEffect
	db  $00

SableyeDarkBindEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, DarkBind_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DarkBind_ParalyzeEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DarkSlash_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, DarkBind_AISelection
	db  $00

DoubleScratch20EffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleScratch20_DamageEffect
	far_effect EFFECTCMDTYPE_AI, DoubleScratch20_AIEffect
	db  $00

WobbuffetFlipOverEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, FlipOver_RecoilEffect
	db  $00

BabyEvolutionEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, BabyEvolution_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, BabyEvolution_EvolveEffect
	db  $00

PichuEnergyRetrievalEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, EnergyRetrieval_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyRetrieval_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, EnergyRetrieval_AISelection
	db  $00

AzurillJumpCatchEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, JumpCatch_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, JumpCatch_AISelection
	db  $00

ElekidGatherEnergyEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, GatherEnergy_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, GatherEnergy_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, GatherEnergy_AISelection
	db  $00

WynautAlluringSmileEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, AlluringSmile_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, AlluringSmile_AISelection
	db  $00

BlazikenExBlazeKickEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, BlazeKickEffect
	far_effect EFFECTCMDTYPE_AI, BlazeKick_AIEffect
	db  $00

BlazikenExVolcanicAshEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, VolcanicAsh_ArenaDamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, VolcanicAsh_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, VolcanicAsh_AISelection
	far_effect EFFECTCMDTYPE_DISCARD_ENERGY, VolcanicAsh_DiscardEffect
	far_effect EFFECTCMDTYPE_AI, VolcanicAsh_AIEffect
	db  $00

SwampertExHyperPumpEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, HyperPump_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, HyperPump_AIEffect
	db  $00

SwampertExCrushingWaveEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ThunderSpear_ArenaDamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, CrushingWave_AfterDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, FeintAttack_AISelectEffect
	dbw EFFECTCMDTYPE_AI, ThunderSpear_AIEffect
	db  $00

SceptileExGreenHealEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, GreenHeal_HealEffect
	db  $00

SceptileExPoisonRingEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonRingEffect
	db  $00

SceptileExSlashingStrikeEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, SlashingStrike_Check
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, StockpileEffect
	db  $00

SuicuneExEnergyFlipEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyFlip_BenchCheck
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, EnergyFlip_DamageMoveEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyFlip_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, EnergyFlip_AISelection
	db  $00

SuicuneExReverseStreamEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, ReverseStream_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, ReverseStream_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, ReverseStream_ReturnEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, ReverseStream_AISelection
	db  $00

RayquazaExSpiralGrowthEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SpiralGrowthEffect
	db  $00

RayquazaExDragonBurstEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, DragonBurst_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DragonBurst_DamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DragonBurst_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, DragonBurst_AISelection
	far_effect EFFECTCMDTYPE_AI, DragonBurst_AIEffect
	db  $00

RandomSparkEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, RandomSpark_ArenaDamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, RandomSpark_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, RandomSpark_AISelection
	far_effect EFFECTCMDTYPE_AI, RandomSpark_AIEffect
	db  $00

MagnetonMagneticFieldEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, MagneticField_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MagneticFieldEffect
	db  $00

MagnetonMagneticForceEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MagneticForce_DamageEffect
	far_effect EFFECTCMDTYPE_AI, MagneticForce_AIEffect
	db  $00

BellossomHealDanceEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, HealDance_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, HealDance_HealEffect
	db  $00

BellossomMiraclePowderEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MiraclePowder_StatusEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, MiraclePowder_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, MiraclePowder_AISelection
	db  $00

AquaManectricPowerShiftEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, PowerShift_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PowerShift_MoveEffect
	db  $00

AquaManectricThundersparkEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, Thunderspark_BenchDamageEffect
	db  $00

MagmaGroudonPulverizeEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Pulverize_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, Pulverize_AIEffect
	db  $00

MagmaZangooseCallForFamilyEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PutChosenCardsOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, MagmaCallForFamily_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, MagmaCallForFamily_AISelection
	db  $00

MagmaZangooseTeamPlayEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, TeamPlay_DamageEffect
	far_effect EFFECTCMDTYPE_AI, TeamPlay_AIEffect
	db  $00

MagmaBaltoyPsymistEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, Psymist_DamageCountersEffect
	db  $00

MagmaBaltoyPainAmplifierEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PainAmplifier_DamageCountersEffect
	db  $00

MagmaClaydolMagmaSwitchEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, MagmaSwitch_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MagmaSwitch_MoveEffect
	db  $00

MagmaClaydolDarkHandEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DarkHand_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI, DarkHand_AIEffect
	db  $00

MagmaCameruptOverheatEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Overheat_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Overheat_AttachEffect
	db  $00

MagmaCameruptFlameBallEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, FlameBall_MoveEnergyEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, FlameBall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, FlameBall_AISelection
	db  $00

MaxieEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, Maxie_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Maxie_PutOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Maxie_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Maxie_AISelection
	db  $00

TeamMagmaBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamMagmaBall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamMagmaBall_AISelection
	db  $00

TeamMagmaConspiratorEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamMagmaConspirator_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamMagmaConspirator_AISelection
	db  $00

MagnetonTripleSmashEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, TripleSmash_DamageEffect
	far_effect EFFECTCMDTYPE_AI, TripleSmash_AIEffect
	db  $00

GrimerPoisonSpurtEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, PoisonSpurt_FindEnergy
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonEffect
	far_effect EFFECTCMDTYPE_DISCARD_ENERGY, DarkSlash_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, PoisonSpurt_FindEnergy
	db  $00

MukExSlimyWaterEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SlimyWater_DamageEffect
	far_effect EFFECTCMDTYPE_AI, SlimyWater_AIEffect
	db  $00

ShuppetNightAttackEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, NightAttack_DamageCounterEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, RandomSpark_AISelection
	far_effect EFFECTCMDTYPE_AI, Psyimpact_AIEffect
	db  $00

ShuppetShadowCrushEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, ShadowCrush_PlayerSelection
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, ShadowCrush_DiscardEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, ShadowCrush_AISelection
	db  $00

BanetteShadowStealEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, ShadowSteal_DamageEffect
	far_effect EFFECTCMDTYPE_AI, ShadowSteal_AIEffect
	db  $00

BanetteDarknessChantEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DarknessChant_DamageCountersEffect
	far_effect EFFECTCMDTYPE_AI, DarknessChant_AIEffect
	db  $00

CrobatFlutterTrickEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, FlutterTrick_DiscardEffect
	db  $00

CrobatTriplePoisonEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, TriplePoisonEffect
	far_effect EFFECTCMDTYPE_AI, TriplePoison_AIEffect
	db  $00

WhismurWailEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, RapidSpin_SwitchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Wail_Selection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Wail_NoSwitch
	far_effect EFFECTCMDTYPE_AI_SWITCH_DEFENDING_PKMN, RapidSpin_OpponentSelection
	db  $00

ExploudBreakingSoundEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, BreakingSound_DamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FireStream_BenchDamageEffect
	far_effect EFFECTCMDTYPE_AI, RandomSpark_AIEffect
	db  $00

ExploudBassControlEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, BassControl_ArenaDamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, BassControl_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, BassControl_AISelection
	far_effect EFFECTCMDTYPE_AI, BassControl_AIEffect
	db  $00

MedititeCalmMindEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, SlackOff_CheckDamage
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SpiralDrain_HealEffect
	db  $00

MedichamPowerHealEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, PowerHeal_DamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, PowerHeal_HealEffect
	far_effect EFFECTCMDTYPE_AI, PowerHeal_AIEffect
	db  $00

MedichamMeditateEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Meditate_DamageEffect
	far_effect EFFECTCMDTYPE_AI, Meditate_AIEffect
	db  $00

MedichamChakraPointsEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, ChakraPoints_DamageEffect
	far_effect EFFECTCMDTYPE_AI, ChakraPoints_AIEffect
	db  $00

LanturnLightningStrikeEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, LightningStrike90_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, LightningStrike90_DamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LightningStrike_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, LightningStrike90_AISelection
	far_effect EFFECTCMDTYPE_AI, LightningStrike90_AIEffect
	db  $00

BeldumMagneticCallEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, MagneticCall_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MagneticCallEffect
	db  $00

BeldumMetalChargeEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, MetalCharge_DamageCounterEffect
	db  $00

MetangMetalLoadEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, MetalLoad_FindEnergy
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, MetalLoad_AttachEffect
	db  $00

MetangMetalBallEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, MetalBall_DamageCountersEffect
	far_effect EFFECTCMDTYPE_AI, MetalBall_AIEffect
	db  $00

MetagrossMetalJunctureEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, MetalJuncture_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MetalJunctureEffect
	db  $00

MetagrossSquaredAttackEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SquaredAttack_DamageEffect
	far_effect EFFECTCMDTYPE_AI, SquaredAttack_AIEffect
	db  $00

GorebyssMysticWaterEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MysticWater_DamageEffect
	far_effect EFFECTCMDTYPE_AI, MysticWater_AIEffect
	db  $00

FeebasAscensionEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, WallysTraining_Check
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, WallysTraining_EvolveEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, WallysTraining_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, WallysTraining_AISelection
	db  $00

MiloticHealingShowerEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ThickSkinnedEffect
	far_effect EFFECTCMDTYPE_PKMN_POWER_TRIGGER, HealingShowerEffect
	db  $00

MiloticDistortedWaveEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DistortedWave_HealEffect
	db  $00

SphealFreezingBreathEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, FreezingBreathEffect
	db  $00

SealeoSuperIcyWindEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SuperIcyWind_DamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, FireStream_BenchDamageEffect
	far_effect EFFECTCMDTYPE_AI, RandomSpark_AIEffect
	db  $00

WalreinCrushDrawEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, CrushDraw_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, CrushDrawEffect
	db  $00

WalreinSheerColdEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SheerColdEffect
	db  $00

VileplumePoisonScentEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonScentEffect
	db  $00

VileplumeAddictivePollenEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddictivePollenEffect
	db  $00

AquaKyogreAquaTripEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, AquaTripEffect
	db  $00

AquaKyogreAquaSmashEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AquaSmash_DamageEffect
	far_effect EFFECTCMDTYPE_AI, AquaSmash_AIEffect
	db  $00

AquaSeviperCallForFamilyEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PutChosenCardsOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, AquaCallForFamily_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, AquaCallForFamily_AISelection
	db  $00

AquaSeviperThickPoisonEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ThickPoisonEffect
	db  $00

AquaElectrikeSelfChargeEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, SelfCharge_CheckHand
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, SelfCharge_PlayerSelection
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SelfCharge_AttachEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, SelfCharge_AISelection
	db  $00

AquaManectricAquaBeamEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, AquaBeamEffect
	db  $00

AquaManectricChaosCrushEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GolduckHyperBeam_DiscardEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, ChaosCrush_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, ChaosCrush_AISelection
	db  $00

SentretSpyEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SpyEffect
	db  $00

FurretScavengerHuntEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, ScavengerHunt_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, ScavengerHuntEffect
	db  $00

GloomClingEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, Cling_HealEffect
	db  $00

GloomDoubleRazorLeafEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleRazorLeaf_DamageEffect
	far_effect EFFECTCMDTYPE_AI, DoubleRazorLeaf_AIEffect
	db  $00

DittoCopyEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Copy_Check
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, Copy_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, Copy_AISelection
	far_effect3 EFFECTCMDTYPE_AI, Copy_AIEffect
	db  $00

TeamAquaConspiratorEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamAquaConspirator_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamAquaConspirator_AISelection
	db  $00

MasterBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, MasterBall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, MasterBall_AISelection
	db  $00

RelicHunterEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, RelicHunter_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, RelicHunter_AISelection
	db  $00

ApricornMakerEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, ApricornMaker_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, ApricornMaker_AISelection
	db  $00

TravelingSalesmanEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TravelingSalesman_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TravelingSalesman_AISelection
	db  $00

JugglerEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, PlusEnergy_CheckHand
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, JugglerEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Juggler_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Juggler_AISelection
	db  $00

FastBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, FastBallEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, FastBall_FindCard
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, FastBall_FindCard
	db  $00

IslandCaveEffectCommands:
	db  $00

MysteryZoneEffectCommands:
	db  $00

AncientRuinsEffectCommands:
	db  $00

AncientTechnicalMachineRockEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, TechnicalMachine_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, TechnicalMachine_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, TechnicalMachine_AISelection
	db  $00

StoneGeneratorEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckOpponentHasEvolvedPokemon
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, PullDown_DevolveEffect
	db  $00

AltariaDragonDanceEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, StockpileEffect
	db  $00

AltariaDragonSongEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DragonSongEffect
	far_effect3 EFFECTCMDTYPE_AI, DragonSong_AIEffect
	db  $00

VibravaQuickChargeEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LadyOuting_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LadyOuting_AISelection
	db  $00

VibravaDragonSparkEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DragonSpark_DamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, DragonSpark_BenchDamageEffect
	dbw EFFECTCMDTYPE_AI, Expect0To20_AIEffect
	db  $00

FlygonEnergyShowerEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyShower_CheckHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, EnergyShower_AttachEffect
	db  $00

FlygonRainbowBurnEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, RainbowBurn_DamageEffect
	far_effect3 EFFECTCMDTYPE_AI, RainbowBurn_AIEffect
	db  $00

FlygonAirSlashEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AirSlash_DiscardEffect
	db  $00

ShelgonScrunchEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ScrunchEffect
	db  $00

SalamenceDragonWindEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, DriveOff_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DragonWindEffect
	db  $00

SalamenceDragonFlameEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, DragonFlame_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, DragonFlame_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DarkSlash_DiscardEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, DragonFlame_AISelection
	db  $00

DratiniDragonDewEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Potion_DamageCheck
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, Potion_PlayerSelection
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Potion_HealEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, DragonDew_AISelection
	db  $00

DragonairHealingWaveEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Blot_HealEffect
	db  $00

MagikarpCallForFamilyEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PutChosenCardsOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, MagikarpCallForFamily_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, MagikarpCallForFamily_AISelection
	db  $00

GyaradosDragonCrushEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DragonCrush_DamageEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GolduckHyperBeam_DiscardEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, GolduckHyperBeam_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, GolduckHyperBeam_AISelectEffect
	far_effect3 EFFECTCMDTYPE_AI, DragonCrush_AIEffect
	db  $00

SeadraWaterArrowEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, WaterArrow30_ArenaDamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, WaterArrow30_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, WaterArrow30_AISelection
	far_effect EFFECTCMDTYPE_AI, WaterArrow30_AIEffect
	db  $00

GeodudePebbleThrowEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, GustOfWind_BenchCheck
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GengarDarkMind_DamageBenchEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, GengarDarkMind_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, GengarDarkMind_AISelectEffect
	db  $00

GravelerGrindEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Grind_DamageEffect
	far_effect3 EFFECTCMDTYPE_AI, Grind_AIEffect
	db  $00

GravelerBigExplosionEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, BigExplosion_DamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, BigExplosion_RecoilEffect
	far_effect3 EFFECTCMDTYPE_AI, BigExplosion_AIEffect
	db  $00

GolemRockSlideEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, RockSlide_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, Gigashock2_PlayerSelectEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, Gigashock2_AISelectEffect
	db  $00

FlaaffyEnergyRecallEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, EnergyRecall_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyRecall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, EnergyRecall_AISelection
	db  $00

SlugmaLuringFlameEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, GustOfWind_BenchCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LuringFlameEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LuringFlame_PlayerSelection
	dbw EFFECTCMDTYPE_AI_SELECTION, GengarDarkMind_AISelectEffect
	db  $00

JigglypuffRestEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, JigglypuffRestEffect
	db  $00

NinetalesQuickAttackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, ElectabuzzQuickAttack_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, NinetalesQuickAttack_AIEffect
	db  $00

GolemExDoubleEdgeEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, GolemExDoubleEdgeEffect
	db  $00

LatiasExHypnoblastEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Hypnoblast_SleepEffect
	db  $00

LatiasExMistBallEffectCommands:
	far_effect3 EFFECTCMDTYPE_DISCARD_ENERGY, MistBall_DiscardEffect
	db  $00

LatiosExEnergyStreamEffectCommands:
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, EnergyStream_AttachEffect
	db  $00

LatiosExLusterPurgeEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Discard3Energy_PlayerSelection
	far_effect3 EFFECTCMDTYPE_DISCARD_ENERGY, DiscardChosenEnergyEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, Discard3Energy_AISelection
	db  $00

MagcargoExMeltingMountainEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, MeltingMountainEffect
	db  $00

MagcargoExLavaFlowEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, LavaFlow_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, LavaFlow_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_DISCARD_ENERGY, DiscardChosenEnergyEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, LavaFlow_AISelection
	db  $00

CradilyExAcidicPoisonEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, AcidicPoisonEffect
	db  $00

EnteiExSearingFlameEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, Burn50PercentEffect
	db  $00

EnteiExBrightFlameEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Discard2Energy_PlayerSelection
	far_effect3 EFFECTCMDTYPE_DISCARD_ENERGY, DiscardChosenEnergyEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, Discard2Energy_AISelection
	db  $00

RaikouExLightningTackleEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LightningTackle_Recoil50PercentEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, LightningTackle_RecoilEffect
	db  $00

MetagrossExMetalReversalEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MetalHook_SwitchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LurePoison_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LurePoison_AISelection
	db  $00

MetagrossExExtraCometPunchEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ExtraCometPunch_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, StockpileEffect
	far_effect3 EFFECTCMDTYPE_AI, ExtraCometPunch_AIEffect
	db  $00

NinetalesExIntenseGlareEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, GustOfWind_BenchCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, IntenseGlareEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LuringFlame_PlayerSelection
	dbw EFFECTCMDTYPE_AI_SELECTION, GengarDarkMind_AISelectEffect
	db  $00

NinetalesExFireBlastEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CombuskenFlamethrower_CheckEnergy
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, CombuskenFlamethrower_PlayerSelectEffect
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, CombuskenFlamethrower_DiscardEffect
	dbw EFFECTCMDTYPE_AI_SELECTION, CombuskenFlamethrower_AISelectEffect
	db  $00

RegisteelExSteelWaveEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, SteelWave_BenchDamageEffect
	db  $00

WigglytuffExDoTheWaveEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DoTheWave_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, DoTheWave_AIEffect
	db  $00

AmpharosExGigavoltEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, GigavoltEffect
	far_effect3 EFFECTCMDTYPE_AI, Gigavolt_AIEffect
	db  $00

DragoniteExCallForPowerEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, CallForPower_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, CallForPowerEffect
	db  $00

DragoniteExDragonWaveEffectCommands:
	far_effect3 EFFECTCMDTYPE_DISCARD_ENERGY, DragonWave_DiscardEffect
	db  $00

DragoniteExGiantTailEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, GiantTail_NoDamage50PercentEffect
	far_effect3 EFFECTCMDTYPE_AI, GiantTail_AIEffect
	db  $00

KingdraExGeneticMemoryEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, GeneticMemory_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, GeneticMemory_AISelection
	far_effect3 EFFECTCMDTYPE_AI, GeneticMemory_AIEffect
	db  $00

KingdraExHydrocannonEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, KingdraHydrocannon_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, KingdraHydrocannon_AIEffect
	db  $00

GroudonExCrushingMantleEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, CrushingMantle_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, CrushingMantle_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, CrushingMantle_AISelection
	db  $00

KyogreExWaterArrowEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, WaterArrow20_ArenaDamageEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, WaterArrow20_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, WaterArrow20_AISelection
	far_effect EFFECTCMDTYPE_AI, WaterArrow20_AIEffect
	db  $00

KyogreExSuperTidalWaveEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, SuperTidalWave_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, SuperTidalWave_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SuperTidalWave_ShuffleEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, SuperTidalWave_AISelection
	db  $00

RegiceExFreezeLockEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, FreezeLockEffect
	db  $00

RegirockExTonnageEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, Tonnage_PlayerSelection
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Tonnage_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, Tonnage_RecoilEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, Tonnage_AISelection
	db  $00

VileplumeExSpecialFormulaEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SpecialFormulaEffect
	db  $00

AquaCrawdauntPoisonReactionEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonReaction_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, PoisonReaction_AIEffect
	db  $00

AquaCrawdauntDoubleClawEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DoubleClaw_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, DoubleClaw_AIEffect
	db  $00

AquaMightyenaMysticFangEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MysticFang_ConfusionEffect
	db  $00

AquaTranceEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, AquaTranceEffect
	db  $00

SlowActingPoisonEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SlowActingPoisonEffect
	db  $00

AquaSealeoSuperHypnoblastEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SuperHypnoblast_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, SuperHypnoblast_AIEffect
	db  $00

AquaCorphishDarkPoisonEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, DiscardBasicEnergy_Check1
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, DiscardBasicEnergy_PlayerSelect1
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, PoisonEffect
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, DiscardBasicEnergy_Discard1
	dbw EFFECTCMDTYPE_AI_SELECTION, DiscardBasicEnergy_AISelect
	db  $00

AquaMightyenaAquaCallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, AquaCall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, AquaCall_AISelection
	db  $00

AquaSealeoKnockOverEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, KnockOver_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, KnockOver_DiscardEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, KnockOver_AISelection
	db  $00

MagmaMightyenaBiteOffEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, BiteOff_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, BiteOff_AIEffect
	db  $00

MagmaRhydonLandCrushEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LandCrush_CoinEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, LandCrush_DiscardEffect
	db  $00

MagmaHoundoomTargetScorchEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, TargetScorch_BurnEffect
	db  $00

ConfusedIfDamagedEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ConfusedIfDamagedEffect
	db  $00

MagmaRhyhornHornRushEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	far_effect3 EFFECTCMDTYPE_AI, HornRush_AIEffect
	db  $00

MagmaAronDigUnderEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DigUnder_ArenaDamage
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, DigUnder_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, DigUnder_AISelection
	far_effect3 EFFECTCMDTYPE_AI, DigUnder_AI
	db  $00

MagmaPoochyenaSnarlEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SnarlEffect
	far_effect3 EFFECTCMDTYPE_AI, Snarl_AIEffect
	db  $00

AquaCrawdauntAquaReverseEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MetalHook_SwitchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, AquaReverse_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, AquaReverse_AISelection
	db  $00

AquaSharpedoAquaSlashEffectCommands:
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LoafAroundEffect
	db  $00

AquaWalreinPowerBlowEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, PowerBlow_DamageEffect
	far_effect EFFECTCMDTYPE_AI, PowerBlow_AIEffect
	db  $00

AquaWalreinHydroReverseEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, HydroReverse_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, HydroReverse_DamageBoostEffect
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, HydroReverse_ReturnEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, HydroReverse_AISelection
	db  $00

MagmaAggronCrushEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Crush_MultiplierEffect
	far_effect3 EFFECTCMDTYPE_AI, Crush_AIEffect
	db  $00

MagmaAggronLandStreamEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, LavaFlow_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, LavaFlow_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_DISCARD_ENERGY, DiscardChosenEnergyEffect
	far_effect EFFECTCMDTYPE_AI_SELECTION, LandStream_AISelection
	db  $00

MagmaHoundoomRoastingHeatEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, RoastingHeat_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, RoastingHeat_AIEffect
	db  $00

MagmaHoundoomMagmaSpurtEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MagmaSpurt_MultiplierEffect
	far_effect3 EFFECTCMDTYPE_AI, MagmaSpurt_AIEffect
	db  $00

MagmaRhydonShootDownEffectCommands:
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, ShootDown_ConfusionEffect
	db  $00

MagmaTorkoalMagmaBurnEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MagmaBurn_CoinEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, MagmaBurn_DiscardEffect
	db  $00

MagmaTorkoalHotAirEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, FlareonFlamethrower_CheckEnergy
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_2, FlareonFlamethrower_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, HotAir_SwitchEffect
	dbw EFFECTCMDTYPE_DISCARD_ENERGY, FlareonFlamethrower_DiscardEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, RapidSpin_OpponentSelection
	dbw EFFECTCMDTYPE_AI_SELECTION, FlareonFlamethrower_AISelectEffect
	far_effect EFFECTCMDTYPE_AI_SWITCH_DEFENDING_PKMN, RapidSpin_OpponentSelection
	db  $00

AquaCacneaPinMissileEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PinMissile_MultiplierEffect
	far_effect3 EFFECTCMDTYPE_AI, PinMissile_AIEffect
	db  $00

AquaLanturnAuxiliaryLightEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, AuxiliaryLight_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AuxiliaryLightEffect
	db  $00

MagmaClaydolClayCurseEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, ClayCurse_DamageCountersEffect
	db  $00

MagmaClaydolClayPulseEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, ClayPulse_BenchDamageEffect
	db  $00

MagmaMightyenaCallForHelpEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, CallForHelp_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, CallForHelpEffect
	db  $00

TeamAquaSchemerEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, TeamSchemer_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AquaSchemerEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamSchemer_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamSchemer_AISelection
	db  $00

TeamAquaBeltEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, AquaBelt_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, AquaBelt_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

TeamAquaTechnicalMachine01EffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, AquaTechnicalMachine_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, AquaTechnicalMachine_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, TechnicalMachine_AISelection
	db  $00

TeamAquaHideoutEffectCommands:
	db  $00

TeamMagmaSchemerEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, TeamSchemer_Check
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, MagmaSchemerEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamSchemer_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamSchemer_AISelection
	db  $00

TeamMagmaBeltEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, MagmaBelt_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, MagmaBelt_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

TeamMagmaTechnicalMachine01EffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, MagmaTechnicalMachine_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, MagmaTechnicalMachine_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, TechnicalMachine_AISelection
	db  $00

TeamMagmaHideoutEffectCommands:
	db  $00

ArchieEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Archie_PutOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Archie_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Archie_AISelection
	db  $00

TeamAquaBallEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, TeamAquaBall_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, TeamAquaBall_AISelection
	db  $00

MiracleEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MiraclePowder_StatusEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, SpecialConditionMenu
	far_effect EFFECTCMDTYPE_AI_SELECTION, Miracle_AISelection
	db  $00

CrushingMagmaEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, CrushingMagma_ReturnEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, CrushingMagma_PlayerSelection
	dbw EFFECTCMDTYPE_AI_SELECTION, GolduckHyperBeam_AISelectEffect
	db  $00

GrumpigPsychicBoomEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, GrumpigPsychicBoom_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, GrumpigPsychicBoom_AIEffect
	db  $00

GrumpigMindTripEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MindTrip_ConfusionEffect
	db  $00

HoundoomFeintAttackEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, FeintAttack20_DamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, FeintAttack20_AISelection
	db  $00

AbsolFeintAttackEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, FeintAttack30_DamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, FeintAttack30_AISelection
	db  $00

SwellowQuickDiveEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, QuickDive_ArenaDamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, QuickDive_BenchDamageEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, QuickDive_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, QuickDive_AISelection
	far_effect3 EFFECTCMDTYPE_AI, QuickDive_AIEffect
	db  $00

WurmpleCallForFriendsEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckDeckAndBenchSpace
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PutChosenCardsOnBenchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, CallForFriends_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, CallForFriends_AISelection
	db  $00

CuboneBoneAttackEffectCommands:
	dbw EFFECTCMDTYPE_BEFORE_DAMAGE, HornHazard_NoDamage50PercentEffect
	dbw EFFECTCMDTYPE_AI, Expect0To20_AIEffect
	db  $00

HuntailDarkSplashEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DarkSplash_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, DarkSplash_AIEffect
	db  $00

CorsolaCoralGlowEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, CoralGlow_DrawEffect
	db  $00

SpindaHulalaEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, HulalaEffect
	db  $00

StarmieRainbowStarEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, RainbowStar_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, RainbowStar_AIEffect
	db  $00

SwalotSwallowUpEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SwallowUp_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, SwallowUp_AIEffect
	db  $00

TentacruelLongTentacleEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LongTentacle_ConfusionEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, GolduckHyperBeam_DiscardEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, LongTentacle_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, LongTentacle_AISelection
	db  $00

MachopKarateChopEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, KarateChop_DamageEffect
	far_effect3 EFFECTCMDTYPE_AI, KarateChop_AIEffect
	db  $00

MinunMinusEnergyEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, MinusEnergy_ReturnEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, MinusEnergy_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, MinusEnergy_AISelection
	db  $00

PluslePlusEnergyEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, LightningPlusEnergy_CheckHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, PlusEnergy_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LightningPlusEnergy_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, LightningPlusEnergy_AISelection
	db  $00

SurskitSplashAboutEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SplashAbout_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, SplashAbout_AIEffect
	db  $00

AbsolBadNewsEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, OpponentHasBigHand_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, BadNews_DiscardEffect
	db  $00

AbsolPrizeCountEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PrizeCount_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, PrizeCount_AIEffect
	db  $00

RoseliaSpeedGrowthEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, GrowthSpurt_CheckHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, SpeedGrowth_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, SpeedGrowth_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, SpeedGrowth_AISelection
	db  $00

TorkoalPowerGenerationEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, EnergyRestore_AddToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, PowerGeneration_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, PowerGeneration_AISelection
	db  $00

TorkoalScorchingSmokeEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ScorchingSmoke_BurnEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, Fireworks_DiscardEffect
	db  $00

GirafarigSynchronizedSearchEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, SynchronizedSearch_Check
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, SearchDeck_AddToHandEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, SearchDeck_PlayerSelect1
	dbw EFFECTCMDTYPE_AI_SELECTION, SearchDeck_AISelect1
	db  $00

GirafarigBreakingImpactEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, BreakingImpact_ArenaDamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, BreakingImpact_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, BreakingImpact_AISelection
	far_effect3 EFFECTCMDTYPE_AI, BreakingImpact_AIEffect
	db  $00

SkarmoryPickOnEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, OpponentHasBigHand_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, PickOn_ShuffleEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, PickOn_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, PickOn_AISelection
	db  $00

SkarmoryPowerCountEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, PowerCount_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, PowerCount_AIEffect
	db  $00

ForretressDoubleMetalBallEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, DoubleMetalBall_DamageCountersEffect
	far_effect3 EFFECTCMDTYPE_AI, DoubleMetalBall_AIEffect
	db  $00

ForretressBackspinEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, BackspinEffect
	db  $00

SpoinkBounceEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, MaySwitchActiveEffect
	db  $00

CharizardCollectFireEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, CollectFire_AttachEffect
	db  $00

CharizardFlamePillarEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, FlamePillar_BenchDamageEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, FlamePillar_PlayerSelection
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, FlamePillar_AISelection
	db  $00

RaichuKerzapEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Kerzap_DamageBoostEffect
	dbw EFFECTCMDTYPE_AFTER_DAMAGE, LightningStrike_DiscardEffect
	far_effect3 EFFECTCMDTYPE_AI, Kerzap_AIEffect
	db  $00

MeowthPlunderEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, Plunder_DiscardEffect
	db  $00

DarkCelebiDarkProvideEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, DarkProvide_CheckHand
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, PlusEnergy_AttachEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, DarkProvide_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, DarkProvide_AISelection
	db  $00

ElectrodeMassDestructionEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, MassDestruction_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MassDestruction_KnockOutEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, MassDestruction_RecoilEffect
	far_effect3 EFFECTCMDTYPE_AI, MassDestruction_AIEffect
	db  $00

HeracrossExtraDrawEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, ExtraDraw_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, AttachChosenDeckCardsEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, ExtraDraw_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, ExtraDraw_AISelection
	db  $00

IgnoreWeaknessResistanceEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, DigUnder_NoWeaknessResistance
	far_effect3 EFFECTCMDTYPE_AI, DigUnder_NoWeaknessResistance
	db  $00

JirachiMakeAWishEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, MakeAWish_EvolveEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, MakeAWish_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, MakeAWish_AISelection
	db  $00

MachampCrossChopEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, CrossChop_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, CrossChop_AIEffect
	db  $00

ChimechoChimeEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Chime_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, ChimeEffect
	db  $00

MasquerainSilverWindEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SilverWindEffect
	db  $00

TropiusFruitionEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, Teleport_CheckBench
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, FruitionEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Fruition_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Fruition_AISelection
	db  $00

GlalieHeavyBlizzardEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, HeavyBlizzardEffect
	db  $00

IgglybuffSetSongEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect EFFECTCMDTYPE_AFTER_DAMAGE, AddChosenDeckCardsToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, SetSong_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, SetSong_AISelection
	db  $00

LuvdiscLovingDrawEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, LovingDraw_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, LovingDraw_DrawEffect
	db  $00

LuvdiscSweetTemptationEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, GustOfWind_BenchCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SweetTemptation_SwitchEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, LuringFlame_PlayerSelection
	dbw EFFECTCMDTYPE_AI_SELECTION, GengarDarkMind_AISelectEffect
	db  $00

VoltorbRechargeEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, AttachChosenDeckCardsEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Recharge_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Recharge_AISelection
	db  $00

CheerOnEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, CheerOn_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, CheerOnEffect
	db  $00

MinunSpecialCircuitEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SpecialCircuit_ArenaDamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, SpecialCircuit_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, SpecialCircuit_AISelection
	far_effect3 EFFECTCMDTYPE_AI, SpecialCircuit_AIEffect
	db  $00

PlusleExtraCircuitEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ExtraCircuit_ArenaDamageEffect
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, ExtraCircuit_BenchDamageEffect
	dbw EFFECTCMDTYPE_REQUIRE_SELECTION, FeintAttack_PlayerSelectEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, ExtraCircuit_AISelection
	far_effect3 EFFECTCMDTYPE_AI, ExtraCircuit_AIEffect
	db  $00

ShedinjaDamageCurseEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, DamageCurse_DamageCountersEffect
	far_effect3 EFFECTCMDTYPE_AI, DamageCurse_AIEffect
	db  $00

NinjaskLooseShellEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, ThickSkinnedEffect
	far_effect3 EFFECTCMDTYPE_PKMN_POWER_TRIGGER, LooseShellEffect
	db  $00

NinjaskQuickTouchEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, QuickTouchEffect
	db  $00

ClaydolMuddyEyeEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, MuddyEye_DamageEffect
	far_effect3 EFFECTCMDTYPE_AI, MuddyEye_AIEffect
	db  $00

TemperamentalWeatherEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, TemperamentalWeather_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, TemperamentalWeatherEffect
	db  $00

CastformForecastEffectCommands:
	dbw EFFECTCMDTYPE_INITIAL_EFFECT_1, CheckIfDeckIsEmpty
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, Forecast_PlayStadiumEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Forecast_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Forecast_AISelection
	db  $00

CastformExtraBallEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, ExtraBall_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, ExtraBall_AIEffect
	db  $00

CastformScatteredShowerEffectCommands:
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, ScatteredShowerEffect
	db  $00

CastformRainyDayBluesEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, RainyDayBluesEffect
	db  $00

CastformFlurriesEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, FlurriesEffect
	db  $00

CastformWhiteSnowEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, WhiteSnow_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, WhiteSnow_AIEffect
	db  $00

CastformSunshineEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, Sunshine_CheckDiscardPile
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, EnergyRestore_AddToHandEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, Sunshine_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, Sunshine_AISelection
	db  $00

CastformSunburnEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, SunburnEffect
	db  $00

DodrioSlashingStrikeEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, SlashingStrike_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, DodrioSlashingStrike_CoinEffect
	db  $00

RhydonHyperTailEffectCommands:
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, HyperTail_DamageBoostEffect
	far_effect3 EFFECTCMDTYPE_AI, HyperTail_AIEffect
	db  $00

BalloonBerryEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Tool_PlayAreaCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Tool_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

BufferPieceEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, Tool_PlayAreaCheck
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_2, Tool_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	db  $00

AncientTechnicalMachineIceEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, TechnicalMachine_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, TechnicalMachine_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, TechnicalMachine_AISelection
	db  $00

AncientTechnicalMachineSteelEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, TechnicalMachine_PlayAreaCheck
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_2, TechnicalMachine_PlayerSelection
	far_effect EFFECTCMDTYPE_BEFORE_DAMAGE, Tool_AttachEffect
	far_effect3 EFFECTCMDTYPE_AI_SELECTION, TechnicalMachine_AISelection
	db  $00

AncientTombEffectCommands:
	db  $00

IceGeneratorEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, IceGenerator_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, IceGeneratorEffect
	db  $00

SteelGeneratorEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, SteelGenerator_Check
	far_effect3 EFFECTCMDTYPE_AFTER_DAMAGE, SteelGeneratorEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, SteelGenerator_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, SteelGenerator_AISelection
	db  $00

EnergyRecycleSystemEffectCommands:
	far_effect EFFECTCMDTYPE_INITIAL_EFFECT_1, EnergyRestore_DiscardPileCheck
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, EnergyRecycleSystemEffect
	far_effect EFFECTCMDTYPE_REQUIRE_SELECTION, EnergyRecycleSystem_PlayerSelection
	far_effect EFFECTCMDTYPE_AI_SELECTION, PowerGenerationOne_AISelection
	db  $00

LifeHerbEffectCommands:
	far_effect3 EFFECTCMDTYPE_INITIAL_EFFECT_1, LifeHerb_Check
	far_effect3 EFFECTCMDTYPE_BEFORE_DAMAGE, LifeHerbEffect
	far_effect3 EFFECTCMDTYPE_REQUIRE_SELECTION, LifeHerb_PlayerSelection
	db  $00
