; attack slots 3 and 4 of Pokemon cards.
; a card's CARD_DATA_EXTRA_ATTACKS byte is its index in this table (0 = none).
; each entry has NUM_EXTRA_ATTACK_SLOTS attacks, in the same format as in data/cards.asm;
; unused slots are all 0.

MACRO no_attack
	ds ATTACK_DATA_LENGTH, 0
ENDM

	const_def 1
	const EXTRA_ATTACKS_AGGRON ; 1
	const EXTRA_ATTACKS_BEAUTIFLY
	const EXTRA_ATTACKS_ZANGOOSE
	const EXTRA_ATTACKS_ILLUMISE
	const EXTRA_ATTACKS_VOLBEAT
	const EXTRA_ATTACKS_KABUTO
	const EXTRA_ATTACKS_AERODACTYL_EX
	const EXTRA_ATTACKS_CRADILY
	const EXTRA_ATTACKS_DUSTOX
	const EXTRA_ATTACKS_PELIPPER_LV30
	const EXTRA_ATTACKS_SWAMPERT_LV46
	const EXTRA_ATTACKS_LUNATONE
	const EXTRA_ATTACKS_SOLROCK
	const EXTRA_ATTACKS_SCEPTILE_EX
	const EXTRA_ATTACKS_BELLOSSOM
	const EXTRA_ATTACKS_TEAM_MAGMAS_GROUDON
	const EXTRA_ATTACKS_MUK_EX
	const EXTRA_ATTACKS_EXPLOUD
	const EXTRA_ATTACKS_MILOTIC
	const EXTRA_ATTACKS_TEAM_AQUAS_KYOGRE
	const EXTRA_ATTACKS_SALAMENCE_LV60
	const EXTRA_ATTACKS_NINETALES
	const EXTRA_ATTACKS_CRADILY_EX
	const EXTRA_ATTACKS_DRAGONITE_EX
	const EXTRA_ATTACKS_GROUDON_EX
	const EXTRA_ATTACKS_KYOGRE_EX
	const EXTRA_ATTACKS_ROSELIA
	const EXTRA_ATTACKS_MACHAMP

ExtraAttackPointers::
	dw NULL
	dw AggronExtraAttacks
	dw BeautiflyExtraAttacks
	dw ZangooseExtraAttacks
	dw IllumiseExtraAttacks
	dw VolbeatExtraAttacks
	dw KabutoExtraAttacks
	dw AerodactylExExtraAttacks
	dw CradilyExtraAttacks
	dw DustoxExtraAttacks
	dw PelipperLv30ExtraAttacks
	dw SwampertLv46ExtraAttacks
	dw LunatoneExtraAttacks
	dw SolrockExtraAttacks
	dw SceptileExExtraAttacks
	dw BellossomExtraAttacks
	dw TeamMagmasGroudonExtraAttacks
	dw MukExExtraAttacks
	dw ExploudExtraAttacks
	dw MiloticExtraAttacks
	dw TeamAquasKyogreExtraAttacks
	dw SalamenceLv60ExtraAttacks
	dw NinetalesExtraAttacks
	dw CradilyExExtraAttacks
	dw DragoniteExExtraAttacks
	dw GroudonExExtraAttacks
	dw KyogreExExtraAttacks
	dw RoseliaExtraAttacks
	dw MachampExtraAttacks

AggronExtraAttacks:
	; attack 3
	energy METAL, 2, COLORLESS, 3 ; energies
	tx DoubleLariatName ; name
	tx DoubleLariatDescription ; description
	dw NONE ; description (cont)
	db 70 ; damage
	db DAMAGE_X ; category
	dw AggronDoubleLariatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 4
	no_attack

BeautiflyExtraAttacks:
	; attack 3
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx ParallelGainName ; name
	tx ParallelGainDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw BeautiflyParallelGainEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db HEALING_EQUALS_10_HP
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 4
	no_attack

ZangooseExtraAttacks:
	; attack 3
	energy COLORLESS, 3 ; energies
	tx SuperSlashName ; name
	tx SuperSlashDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw ZangooseSuperSlashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 4
	no_attack

IllumiseExtraAttacks:
	; attack 3
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx PesterName ; name
	tx PesterDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw IllumisePesterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 4
	no_attack

VolbeatExtraAttacks:
	; attack 3
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx PesterName ; name
	tx PesterDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw VolbeatPesterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 4
	no_attack

KabutoExtraAttacks:
	; attack 3
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx PierceName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 4
	no_attack

AerodactylExExtraAttacks:
	; attack 3
	energy COLORLESS, 3 ; energies
	tx WingAttackName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 4
	no_attack

CradilyExtraAttacks:
	; attack 3
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx SpiralDrainName ; name
	tx CradilySpiralDrainDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw SpiralDrainEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_DRAIN ; animation

	; attack 4
	no_attack

DustoxExtraAttacks:
	; attack 3
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx GustName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 4
	no_attack

PelipperLv30ExtraAttacks:
	; attack 3
	energy WATER, 1, COLORLESS, 2 ; energies
	tx SwallowName ; name
	tx SwallowDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw PelipperSwallowEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_DRAIN ; animation

	; attack 4
	no_attack

SwampertLv46ExtraAttacks:
	; attack 3
	energy WATER, 1, COLORLESS, 2 ; energies
	tx WaterfallName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	; attack 4
	no_attack

LunatoneExtraAttacks:
	; attack 3
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx LunarBlastName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 4
	no_attack

SolrockExtraAttacks:
	; attack 3
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx SolarBlastName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 4
	no_attack

SceptileExExtraAttacks:
	; attack 3
	energy GRASS, 2, COLORLESS, 3 ; energies
	tx SlashingStrikeName ; name
	tx SlashingStrikeDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw SceptileExSlashingStrikeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 4
	no_attack

BellossomExtraAttacks:
	; attack 3
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx SolarbeamName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	; attack 4
	no_attack

TeamMagmasGroudonExtraAttacks:
	; attack 3
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx PulverizeName ; name
	tx PulverizeDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaGroudonPulverizeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 4
	no_attack

MukExExtraAttacks:
	; attack 3
	energy GRASS, 2, COLORLESS, 1 ; energies
	tx SlimyWaterName ; name
	tx SlimyWaterDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw MukExSlimyWaterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GOO ; animation

	; attack 4
	no_attack

ExploudExtraAttacks:
	; attack 3
	energy COLORLESS, 3 ; energies
	tx ThunderousRoarName ; name
	tx InflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw WeezingConfusionGasEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	; attack 4
	energy COLORLESS, 4 ; energies
	tx HyperVoiceName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CRY ; animation

MiloticExtraAttacks:
	; attack 3
	energy WATER, 2, COLORLESS, 2 ; energies
	tx DistortedWaveName ; name
	tx DistortedWaveDescription ; description
	dw NONE ; description (cont)
	db 80 ; damage
	db DAMAGE_NORMAL ; category
	dw MiloticDistortedWaveEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	; attack 4
	no_attack

TeamAquasKyogreExtraAttacks:
	; attack 3
	energy WATER, 2, COLORLESS, 1 ; energies
	tx AquaSmashName ; name
	tx AquaSmashDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw AquaKyogreAquaSmashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	; attack 4
	no_attack

SalamenceLv60ExtraAttacks:
	; attack 3
	energy FIRE, 1, WATER, 1, COLORLESS, 2 ; energies
	tx DragonClawName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 4
	no_attack

NinetalesExtraAttacks:
	; attack 3
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx WillothewispName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 4
	no_attack

CradilyExExtraAttacks:
	; attack 3
	energy GRASS, 2, COLORLESS, 2 ; energies
	tx AcidicPoisonName ; name
	tx AcidicPoisonDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw CradilyExAcidicPoisonEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_POWDER ; animation

	; attack 4
	no_attack

DragoniteExExtraAttacks:
	; attack 3
	energy COLORLESS, 4 ; energies
	tx GiantTailName ; name
	tx GiantTailDescription ; description
	dw NONE ; description (cont)
	db 120 ; damage
	db DAMAGE_NORMAL ; category
	dw DragoniteExGiantTailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 4
	no_attack

GroudonExExtraAttacks:
	; attack 3
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx CrushingMantleName ; name
	tx CrushingMantleDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw GroudonExCrushingMantleEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 4
	no_attack

KyogreExExtraAttacks:
	; attack 3
	energy WATER, 2, COLORLESS, 1 ; energies
	tx SuperTidalWaveName ; name
	tx SuperTidalWaveDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw KyogreExSuperTidalWaveEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	; attack 4
	no_attack

RoseliaExtraAttacks:
	; attack 3
	energy GRASS, 1 ; energies
	tx SleepPowderName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_POWDER ; animation

	; attack 4
	no_attack

MachampExtraAttacks:
	; attack 3
	energy FIGHTING, 1, COLORLESS, 3 ; energies
	tx CrossChopName ; name
	tx CrossChopDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_PLUS ; category
	dw MachampCrossChopEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 4
	no_attack
