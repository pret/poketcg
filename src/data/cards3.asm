; more cards. CardPointers is in cards.asm

GrumpigCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx GrumpigCardGfx ; gfx
	tx GrumpigName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw GRUMPIG
	db 80 ; hp
	db STAGE1 ; stage
	tx SpoinkName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx PsychicBoomName ; name
	tx GrumpigPsychicBoomDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw GrumpigPsychicBoomEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx MindTripName ; name
	tx MindTripDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw GrumpigMindTripEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ManipulateName ; category
	db 111 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 2, 11 ; length
	dw 158 * 10 ; weight
	tx GrumpigDescription ; description
	db 0 ; AI info

CrawdauntLv35Card:
	db TYPE_PKMN_WATER ; type
	gfx CrawdauntLv35CardGfx ; gfx
	tx CrawdauntName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw CRAWDAUNT_LV35
	db 80 ; hp
	db STAGE1 ; stage
	tx CorphishName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx PoisonClawsName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx RendName ; name
	tx AggronExRendDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw AggronExRendEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RogueName ; category
	db 130 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx TeamAquasCrawdauntDescription ; description
	db 0 ; AI info

CameruptLv31Card:
	db TYPE_PKMN_FIRE ; type
	gfx CameruptLv31CardGfx ; gfx
	tx CameruptName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw CAMERUPT_LV31
	db 80 ; hp
	db STAGE1 ; stage
	tx NumelName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx SuperSingeName ; name
	tx MayInflictBurnDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NumelBurnOffEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx RamName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx EruptionName ; category
	db 102 ; Pokedex number (Hoenn)
	db 0
	db 31 ; level
	db 6, 3 ; length
	dw 485 * 10 ; weight
	tx CameruptDescription ; description
	db 0 ; AI info

HoundoomCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx HoundoomCardGfx ; gfx
	tx HoundoomName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw HOUNDOOM
	db 70 ; hp
	db STAGE1 ; stage
	tx HoundourName ; pre-evo name

	; attack 1
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx FeintAttackName ; name
	tx FeintAttack20Description ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw HoundoomFeintAttackEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx FlamethrowerName ; name
	tx HoundoomsFlamethrowerDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw FlareonFlamethrowerEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx DarkName ; category
	db 229 ; Pokedex number (National)
	db 0
	db 33 ; level
	db 4, 7 ; length
	dw 77 * 10 ; weight
	tx TeamMagmasHoundoomDescription ; description
	db 0 ; AI info

NinjaskLv30Card:
	db TYPE_PKMN_GRASS ; type
	gfx NinjaskLv30CardGfx ; gfx
	tx NinjaskName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw NINJASK_LV30
	db 70 ; hp
	db STAGE1 ; stage
	tx NincadaName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SupersonicName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx SonicWingName ; name
	tx AquaSonicDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw HitmonchanExSkyUppercutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 0 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx NinjaName ; category
	db 43 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 2, 7 ; length
	dw 26 * 10 ; weight
	tx NinjaskDescription ; description
	db 0 ; AI info

SnoruntLv12Card:
	db TYPE_PKMN_WATER ; type
	gfx SnoruntLv12CardGfx ; gfx
	tx SnoruntName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw SNORUNT_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx PowderSnowName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BLIZZARD ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx SnowHatName ; category
	db 171 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 4 ; length
	dw 37 * 10 ; weight
	tx SnoruntDescription ; description
	db HAS_EVOLUTION ; AI info

SwellowLv32Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SwellowLv32CardGfx ; gfx
	tx SwellowName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SWELLOW_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx TaillowName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ClutchName ; name
	tx CantRetreatNextTurnDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw CantRetreatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx QuickDiveName ; name
	tx QuickDiveDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SwellowQuickDiveEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 50
	db ATK_ANIM_QUICK_ATTACK ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx SwallowName ; category
	db 26 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 2, 4 ; length
	dw 44 * 10 ; weight
	tx SwellowDescription ; description
	db AI_INFO_BENCH_UTILITY ; AI info

BarboachCard:
	db TYPE_PKMN_WATER ; type
	gfx BarboachCardGfx ; gfx
	tx BarboachName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw BARBOACH
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SplashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx MudSlapName ; name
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

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx WhiskersName ; category
	db 127 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 4 * 10 ; weight
	tx BarboachDescription ; description
	db HAS_EVOLUTION ; AI info

CorphishLv11Card:
	db TYPE_PKMN_WATER ; type
	gfx CorphishLv11CardGfx ; gfx
	tx CorphishName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw CORPHISH_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PoisonClawsName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy WATER, 1 ; energies
	tx BubbleName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BUBBLES ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RuffianName ; category
	db 129 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx TeamAquasCorphishDescription ; description
	db HAS_EVOLUTION ; AI info

CorphishLv14Card:
	db TYPE_PKMN_WATER ; type
	gfx CorphishLv14CardGfx ; gfx
	tx CorphishName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw CORPHISH_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx IrongripName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx SlashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RuffianName ; category
	db 129 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx TeamAquasCorphishDescription ; description
	db HAS_EVOLUTION ; AI info

HoundourCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx HoundourCardGfx ; gfx
	tx HoundourName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw HOUNDOUR
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RoarName ; name
	tx OpponentSwitchesDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WhismurWailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_CRY ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx BiteName ; name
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

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx DarkName ; category
	db 228 ; Pokedex number (National)
	db 0
	db 15 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx TeamMagmasHoundourDescription ; description
	db HAS_EVOLUTION ; AI info

MagnemiteLv11Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MagnemiteLv11CardGfx ; gfx
	tx MagnemiteName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw MAGNEMITE_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RolloutName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx HookName ; name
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

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx MagnetName ; category
	db 82 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 0 ; length
	dw 13 * 10 ; weight
	tx MagnemiteDescription ; description
	db HAS_EVOLUTION ; AI info

NincadaLv11Card:
	db TYPE_PKMN_GRASS ; type
	gfx NincadaLv11CardGfx ; gfx
	tx NincadaName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw NINCADA_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx PoisonBreathName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_TOXIC ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx TraineeName ; category
	db 42 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 8 ; length
	dw 12 * 10 ; weight
	tx NincadaDescription ; description
	db HAS_EVOLUTION ; AI info

NincadaLv14Card:
	db TYPE_PKMN_GRASS ; type
	gfx NincadaLv14CardGfx ; gfx
	tx NincadaName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw NINCADA_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx BiteName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx DoubleScratchName ; name
	tx DoubleAttackX20Description ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_X ; category
	dw DoubleScratch20EffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx TraineeName ; category
	db 42 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 12 * 10 ; weight
	tx NincadaDescription ; description
	db HAS_EVOLUTION ; AI info

NumelLv13Card:
	db TYPE_PKMN_FIRE ; type
	gfx NumelLv13CardGfx ; gfx
	tx NumelName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw NUMEL_LV13
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx FirebreathingName ; name
	tx EeveesQuickAttackDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw EeveeQuickAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx TackleName ; name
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

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx NumbName ; category
	db 101 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 2, 4 ; length
	dw 53 * 10 ; weight
	tx NumelDescription ; description
	db HAS_EVOLUTION ; AI info

SpoinkLv14Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx SpoinkLv14CardGfx ; gfx
	tx SpoinkName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw SPOINK_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HopName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx PsybeamName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BounceName ; category
	db 110 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 4 ; length
	dw 67 * 10 ; weight
	tx SpoinkDescription ; description
	db HAS_EVOLUTION ; AI info

TaillowLv14Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx TaillowLv14CardGfx ; gfx
	tx TaillowName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw TAILLOW_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx WhirlwindName ; name
	tx OpponentSwitchesDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WhismurWailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx TinySwallowName ; category
	db 25 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 0 ; length
	dw 5 * 10 ; weight
	tx TaillowDescription ; description
	db HAS_EVOLUTION ; AI info

WurmpleLv13Card:
	db TYPE_PKMN_GRASS ; type
	gfx WurmpleLv13CardGfx ; gfx
	tx WurmpleName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw WURMPLE_LV13
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CallforFriendsName ; name
	tx CallForFriendsDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw WurmpleCallForFriendsEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx StringShotName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STRING_SHOT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WormName ; category
	db 14 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 0 ; length
	dw 8 * 10 ; weight
	tx WurmpleDescription ; description
	db HAS_EVOLUTION ; AI info

CharmanderCard:
	db TYPE_PKMN_FIRE ; type
	gfx CharmanderCardGfx ; gfx
	tx CharmanderName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw CHARMANDER
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx FlareName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RageName ; name
	tx CharmandersRageDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw VigorothRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx LizardName ; category
	db 4 ; Pokedex number (National)
	db 0
	db 15 ; level
	db 2, 0 ; length
	dw 19 * 10 ; weight
	tx CharmanderDescription ; description
	db HAS_EVOLUTION ; AI info

CharmeleonCard:
	db TYPE_PKMN_FIRE ; type
	gfx CharmeleonCardGfx ; gfx
	tx CharmeleonName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw CHARMELEON
	db 70 ; hp
	db STAGE1 ; stage
	tx CharmanderName ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx SmokescreenName ; name
	tx MagmarExSmokescreenDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmarSmokescreenEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_GAS ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx FireworksName ; name
	tx CharmeleonsFireworksDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw TorchicFireworksEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FlameName ; category
	db 5 ; Pokedex number (National)
	db 0
	db 31 ; level
	db 3, 7 ; length
	dw 42 * 10 ; weight
	tx CharmeleonDescription ; description
	db HAS_EVOLUTION ; AI info

BulbasaurCard:
	db TYPE_PKMN_GRASS ; type
	gfx BulbasaurCardGfx ; gfx
	tx BulbasaurName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw BULBASAUR
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx GrowthName ; name
	tx GrowthDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ShroomishGrowthSpurtEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx RazorLeafName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx SeedName ; category
	db 1 ; Pokedex number (National)
	db 0
	db 13 ; level
	db 2, 4 ; length
	dw 15 * 10 ; weight
	tx BulbasaurDescription ; description
	db HAS_EVOLUTION ; AI info

CuboneCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx CuboneCardGfx ; gfx
	tx CuboneName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw CUBONE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx BoneAttackName ; name
	tx IfTailsNothingDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw CuboneBoneAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx LonelyName ; category
	db 104 ; Pokedex number (National)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 14 * 10 ; weight
	tx CuboneDescription ; description
	db HAS_EVOLUTION ; AI info

PikachuLv14Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx PikachuLv14CardGfx ; gfx
	tx PikachuName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw PIKACHU_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx AgilityName ; name
	tx PikachusAgilityDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw RaichuAgilityEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_AGILITY_PROTECT ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx ThundershockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx MouseName ; category
	db 25 ; Pokedex number
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 13 * 10 ; weight
	tx PikachuLv12Description ; description
	db HAS_EVOLUTION ; AI info

PsyduckLv11Card:
	db TYPE_PKMN_WATER ; type
	gfx PsyduckLv11CardGfx ; gfx
	tx PsyduckName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw PSYDUCK_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx BubbleName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BUBBLES ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
	tx ConfuseRayName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DuckName ; category
	db 54 ; Pokedex number
	db 0
	db 11 ; level
	db 2, 7 ; length
	dw 43 * 10 ; weight
	tx PsyduckDescription ; description
	db HAS_EVOLUTION ; AI info

SlowpokeCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx SlowpokeCardGfx ; gfx
	tx SlowpokeName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw SLOWPOKE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx AmnesiaName ; name
	tx AmnesiaDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw AmnesiaEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_AMNESIA ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx TailStrikeName ; name
	tx EeveesQuickAttackDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw EeveeQuickAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx DopeyName ; category
	db 79 ; Pokedex number (National)
	db 0
	db 14 ; level
	db 3, 11 ; length
	dw 79 * 10 ; weight
	tx SlowpokeDescription ; description
	db HAS_EVOLUTION ; AI info

AbsolLv31Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx AbsolLv31CardGfx ; gfx
	tx AbsolName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw ABSOL_LV31
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx QuickAttackName ; name
	tx EeveesQuickAttackDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw EeveeQuickAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	; attack 2
	energy DARKNESS, 2, COLORLESS, 1 ; energies
	tx FeintAttackName ; name
	tx FeintAttack30Description ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw AbsolFeintAttackEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx DisasterName ; category
	db 152 ; Pokedex number (Hoenn)
	db 0
	db 31 ; level
	db 3, 11 ; length
	dw 104 * 10 ; weight
	tx AbsolDescription ; description
	db 0 ; AI info

JirachiLv22Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx JirachiLv22CardGfx ; gfx
	tx JirachiName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw JIRACHI_LV22
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx HypnoblastName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx SwiftName ; name
	tx SwiftDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovyleSwiftEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx WishName ; category
	db 201 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx JirachiDescription ; description
	db 0 ; AI info

HuntailCard:
	db TYPE_PKMN_WATER ; type
	gfx HuntailCardGfx ; gfx
	tx HuntailName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw HUNTAIL
	db 80 ; hp
	db STAGE1 ; stage
	tx ClamperlName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx BiteName ; name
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

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx DarkSplashName ; name
	tx DarkSplashDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw HuntailDarkSplashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DeepSeaName ; category
	db 177 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 5, 7 ; length
	dw 60 * 10 ; weight
	tx HuntailDescription ; description
	db 0 ; AI info

ClaydolLv33Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx ClaydolLv33CardGfx ; gfx
	tx ClaydolName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw CLAYDOL_LV33
	db 80 ; hp
	db STAGE1 ; stage
	tx BaltoyName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx HyperBeamName ; name
	tx AquaCrushDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw KirliaRemovalBeamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYPER_BEAM ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx RamName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx ClayDollName ; category
	db 132 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 4, 11 ; length
	dw 238 * 10 ; weight
	tx ClaydolDescription ; description
	db 0 ; AI info

CorsolaCard:
	db TYPE_PKMN_WATER ; type
	gfx CorsolaCardGfx ; gfx
	tx CorsolaName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw CORSOLA
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CoralGlowName ; name
	tx CoralGlowDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CorsolaCoralGlowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx SurfName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx CoralName ; category
	db 180 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 2, 0 ; length
	dw 11 * 10 ; weight
	tx CorsolaDescription ; description
	db 0 ; AI info

SpindaCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SpindaCardGfx ; gfx
	tx SpindaName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw SPINDA
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx TheHulalaName ; name
	tx HulalaDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SpindaHulalaEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx FlailName ; name
	tx SpindasFlailDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw KinglerFlailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx SpotPandaName ; category
	db 114 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 3, 7 ; length
	dw 11 * 10 ; weight
	tx SpindaDescription ; description
	db 0 ; AI info

StarmieCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx StarmieCardGfx ; gfx
	tx StarmieName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw STARMIE
	db 80 ; hp
	db STAGE1 ; stage
	tx StaryuName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx WaterArrowName ; name
	tx ChooseTarget20Description ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw KyogreExWaterArrowEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_WATER_JETS ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx RainbowStarName ; name
	tx RainbowStarDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw StarmieRainbowStarEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx MysteriousName ; category
	db 144 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 3, 7 ; length
	dw 176 * 10 ; weight
	tx StarmieDescription ; description
	db 0 ; AI info

SwalotCard:
	db TYPE_PKMN_GRASS ; type
	gfx SwalotCardGfx ; gfx
	tx SwalotName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw SWALOT
	db 80 ; hp
	db STAGE1 ; stage
	tx GulpinName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx AmnesiaName ; name
	tx AmnesiaDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw AmnesiaEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_AMNESIA ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx SwallowUpName ; name
	tx SwallowUpDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw SwalotSwallowUpEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx PoisonBagName ; category
	db 96 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 5, 7 ; length
	dw 176 * 10 ; weight
	tx SwalotDescription ; description
	db 0 ; AI info

TentacruelCard:
	db TYPE_PKMN_WATER ; type
	gfx TentacruelCardGfx ; gfx
	tx TentacruelName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw TENTACRUEL
	db 70 ; hp
	db STAGE1 ; stage
	tx TentacoolName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx LongTentacleName ; name
	tx LongTentacleDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw TentacruelLongTentacleEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx ToxicName ; name
	tx ToxicDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NidokingToxicEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_TOXIC ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx JellyfishName ; category
	db 67 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 5, 3 ; length
	dw 121 * 10 ; weight
	tx TentacruelDescription ; description
	db 0 ; AI info

BaltoyLv11Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx BaltoyLv11CardGfx ; gfx
	tx BaltoyName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw BALTOY_LV11
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx PsyshockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ClayDollName ; category
	db 131 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 8 ; length
	dw 47 * 10 ; weight
	tx BaltoyDescription ; description
	db HAS_EVOLUTION ; AI info

ChikoritaCard:
	db TYPE_PKMN_GRASS ; type
	gfx ChikoritaCardGfx ; gfx
	tx ChikoritaName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw CHIKORITA
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PoisonpowderName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_POWDER ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx LeafName ; category
	db 152 ; Pokedex number (National)
	db 0
	db 11 ; level
	db 2, 11 ; length
	dw 14 * 10 ; weight
	tx ChikoritaDescription ; description
	db HAS_EVOLUTION ; AI info

CyndaquilLv14Card:
	db TYPE_PKMN_FIRE ; type
	gfx CyndaquilLv14CardGfx ; gfx
	tx CyndaquilName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw CYNDAQUIL_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SwiftName ; name
	tx SwiftDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovyleSwiftEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RageName ; name
	tx CyndaquilsRageDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw VigorothRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FireMouseName ; category
	db 155 ; Pokedex number (National)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 17 * 10 ; weight
	tx CyndaquilDescription ; description
	db HAS_EVOLUTION ; AI info

DoduoCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DoduoCardGfx ; gfx
	tx DoduoName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw DODUO
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DrillPeckName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx TwinBirdName ; category
	db 92 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 4, 7 ; length
	dw 86 * 10 ; weight
	tx DoduoDescription ; description
	db HAS_EVOLUTION ; AI info

GulpinCard:
	db TYPE_PKMN_GRASS ; type
	gfx GulpinCardGfx ; gfx
	tx GulpinName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw GULPIN
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx YawnName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SING ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx SpitPoisonName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_TOXIC ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx StomachName ; category
	db 95 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 23 * 10 ; weight
	tx GulpinDescription ; description
	db HAS_EVOLUTION ; AI info

MachopCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx MachopCardGfx ; gfx
	tx MachopName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw MACHOP
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx KnucklePunchName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx KarateChopName ; name
	tx MachopsKarateChopDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw MachopKarateChopEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx SuperpowerName ; category
	db 73 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 2, 7 ; length
	dw 43 * 10 ; weight
	tx MachopDescription ; description
	db HAS_EVOLUTION ; AI info

MinunLv14Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MinunLv14CardGfx ; gfx
	tx MinunName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw MINUN_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx MinusEnergyName ; name
	tx MinusEnergyDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MinunMinusEnergyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx ThundershockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx CheeringName ; category
	db 81 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 9 * 10 ; weight
	tx MinunDescription ; description
	db 0 ; AI info

PlusleLv14Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx PlusleLv14CardGfx ; gfx
	tx PlusleName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw PLUSLE_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PlusEnergyName ; name
	tx PluslesPlusEnergyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw PluslePlusEnergyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx DazzleBlastName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx CheeringName ; category
	db 80 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 9 * 10 ; weight
	tx PlusleDescription ; description
	db 0 ; AI info

RhyhornCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx RhyhornCardGfx ; gfx
	tx RhyhornName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw RHYHORN
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DoubleStabName ; name
	tx Flip2CoinsX10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw SneaselExDoubleScratchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx TakeDownName ; name
	tx RhyhornsTakeDownDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw KoffingDoubleEdgeEffectCommands ; effect commands
	db LOW_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_HIT_RECOIL ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx SpikesName ; category
	db 169 ; Pokedex number (Hoenn)
	db 0
	db 17 ; level
	db 3, 3 ; length
	dw 254 * 10 ; weight
	tx TeamMagmasRhyhornDescription ; description
	db HAS_EVOLUTION ; AI info

SnoruntLv16Card:
	db TYPE_PKMN_WATER ; type
	gfx SnoruntLv16CardGfx ; gfx
	tx SnoruntName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw SNORUNT_LV16
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx IceBreathName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BLIZZARD ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx TackleName ; name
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

	db 1 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx SnowHatName ; category
	db 171 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 2, 4 ; length
	dw 37 * 10 ; weight
	tx SnoruntDescription ; description
	db HAS_EVOLUTION ; AI info

SurskitCard:
	db TYPE_PKMN_GRASS ; type
	gfx SurskitCardGfx ; gfx
	tx SurskitName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw SURSKIT
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SplashAboutName ; name
	tx SplashAboutDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw SurskitSplashAboutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx PondSkaterName ; category
	db 33 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 8 ; length
	dw 4 * 10 ; weight
	tx SurskitDescription ; description
	db HAS_EVOLUTION ; AI info

TogepiCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx TogepiCardGfx ; gfx
	tx TogepiName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw TOGEPI
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SleepySongName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LULLABY ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx SpikeBallName ; category
	db 175 ; Pokedex number (National)
	db 0
	db 12 ; level
	db 1, 0 ; length
	dw 3 * 10 ; weight
	tx TogepiDescription ; description
	db HAS_EVOLUTION ; AI info

TotodileCard:
	db TYPE_PKMN_WATER ; type
	gfx TotodileCardGfx ; gfx
	tx TotodileName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw TOTODILE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FlailName ; name
	tx TotodilesFlailDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw KinglerFlailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx BiteName ; name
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

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BigJawName ; category
	db 158 ; Pokedex number (National)
	db 0
	db 13 ; level
	db 2, 0 ; length
	dw 21 * 10 ; weight
	tx TotodileDescription ; description
	db HAS_EVOLUTION ; AI info

AbsolLv35Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx AbsolLv35CardGfx ; gfx
	tx AbsolName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw ABSOL_LV35
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy DARKNESS, 1 ; energies
	tx BadNewsName ; name
	tx BadNewsDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AbsolBadNewsEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx PrizeCountName ; name
	tx PrizeCountDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw AbsolPrizeCountEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx DisasterName ; category
	db 152 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 3, 11 ; length
	dw 104 * 10 ; weight
	tx AbsolDescription ; description
	db 0 ; AI info

CrawdauntLv42Card:
	db TYPE_PKMN_WATER ; type
	gfx CrawdauntLv42CardGfx ; gfx
	tx CrawdauntName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw CRAWDAUNT_LV42
	db 80 ; hp
	db STAGE1 ; stage
	tx CorphishName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PowerPinchersName ; name
	tx PowerPinchersDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx GuillotineName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RogueName ; category
	db 130 ; Pokedex number (Hoenn)
	db 0
	db 42 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx TeamAquasCrawdauntDescription ; description
	db 0 ; AI info

RoseliaCard:
	db TYPE_PKMN_GRASS ; type
	gfx RoseliaCardGfx ; gfx
	tx RoseliaName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw ROSELIA
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ThickSkinName ; name
	tx RoseliaThickSkinDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx SpeedGrowthName ; name
	tx SpeedGrowthDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw RoseliaSpeedGrowthEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx ThornName ; category
	db 94 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_ROSELIA ; extra attacks
	db 22 ; level
	db 1, 0 ; length
	dw 4 * 10 ; weight
	tx RoseliaDescription ; description
	db 0 ; AI info

TorkoalCard:
	db TYPE_PKMN_FIRE ; type
	gfx TorkoalCardGfx ; gfx
	tx TorkoalName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw TORKOAL
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PowerGenerationName ; name
	tx PowerGenerationDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw TorkoalPowerGenerationEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIRE, 1 ; energies
	tx ScorchingSmokeName ; name
	tx ScorchingSmokeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw TorkoalScorchingSmokeEffectCommands ; effect commands
	db NONE ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx CoalName ; category
	db 105 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 1, 8 ; length
	dw 177 * 10 ; weight
	tx TeamMagmasTorkoalDescription ; description
	db 0 ; AI info

GirafarigCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx GirafarigCardGfx ; gfx
	tx GirafarigName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw GIRAFARIG
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SynchronizedSearchName ; name
	tx SynchronizedSearchDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw GirafarigSynchronizedSearchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx BreakingImpactName ; name
	tx BreakingImpactDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw GirafarigBreakingImpactEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx LongNeckName ; category
	db 164 ; Pokedex number (Hoenn)
	db 0
	db 26 ; level
	db 4, 11 ; length
	dw 91 * 10 ; weight
	tx GirafarigDescription ; description
	db 0 ; AI info

SkarmoryCard:
	db TYPE_PKMN_METAL ; type
	gfx SkarmoryCardGfx ; gfx
	tx SkarmoryName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SKARMORY
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy METAL, 1 ; energies
	tx PickOnName ; name
	tx PickOnDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SkarmoryPickOnEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy METAL, 1, COLORLESS, 1 ; energies
	tx PowerCountName ; name
	tx PowerCountDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw SkarmoryPowerCountEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx ArmorBirdName ; category
	db 115 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 5, 7 ; length
	dw 111 * 10 ; weight
	tx SkarmoryDescription ; description
	db 0 ; AI info

ForretressCard:
	db TYPE_PKMN_METAL ; type
	gfx ForretressCardGfx ; gfx
	tx ForretressName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw FORRETRESS
	db 80 ; hp
	db STAGE1 ; stage
	tx PinecoName ; pre-evo name

	; attack 1
	energy METAL, 1, COLORLESS, 1 ; energies
	tx DoubleMetalBallName ; name
	tx DoubleMetalBallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ForretressDoubleMetalBallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx BackspinName ; name
	tx BackspinDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw ForretressBackspinEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx BagwormName ; category
	db 205 ; Pokedex number (National)
	db 0
	db 33 ; level
	db 3, 11 ; length
	dw 277 * 10 ; weight
	tx ForretressDescription ; description
	db 0 ; AI info

PinecoCard:
	db TYPE_PKMN_GRASS ; type
	gfx PinecoCardGfx ; gfx
	tx PinecoName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw PINECO
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ExoskeletonName ; name
	tx PinecoExoskeletonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx TackleName ; name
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

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx BagwormName ; category
	db 204 ; Pokedex number (National)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 16 * 10 ; weight
	tx PinecoDescription ; description
	db HAS_EVOLUTION ; AI info

SpoinkLv12Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx SpoinkLv12CardGfx ; gfx
	tx SpoinkName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw SPOINK_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx BounceName ; name
	tx BounceDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw SpoinkBounceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy 0 ; energies
	dw NONE ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BounceName ; category
	db 110 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 4 ; length
	dw 67 * 10 ; weight
	tx SpoinkDescription ; description
	db HAS_EVOLUTION ; AI info

CharizardCard:
	db TYPE_PKMN_FIRE ; type
	gfx CharizardCardGfx ; gfx
	tx CharizardName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw CHARIZARD
	db 120 ; hp
	db STAGE2 ; stage
	tx CharmeleonName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx CollectFireName ; name
	tx CollectFireDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw CharizardCollectFireEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 3 ; energies
	tx FlamePillarName ; name
	tx FlamePillarDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw CharizardFlamePillarEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FIRE_SPIN ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FlameName ; category
	db 6 ; Pokedex number (National)
	db 0
	db 52 ; level
	db 5, 7 ; length
	dw 200 * 10 ; weight
	tx CharizardDescription ; description
	db 0 ; AI info

RaichuCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx RaichuCardGfx ; gfx
	tx RaichuName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw RAICHU
	db 80 ; hp
	db STAGE1 ; stage
	tx PikachuName ; pre-evo name

	; attack 1
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx SparkName ; name
	tx ManectricsGigashockDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw ManectricGigashockEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx KerzapName ; name
	tx KerzapDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw RaichuKerzapEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERBOLT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx MouseName ; category
	db 157 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 2, 7 ; length
	dw 66 * 10 ; weight
	tx RaichuDescription ; description
	db 0 ; AI info

MeowthCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx MeowthCardGfx ; gfx
	tx MeowthName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw MEOWTH
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PlunderName ; name
	tx PlunderDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MeowthPlunderEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx ScratchName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx ScratchCatName ; category
	db 52 ; Pokedex number (National)
	db 0
	db 13 ; level
	db 1, 4 ; length
	dw 9 * 10 ; weight
	tx MeowthDescription ; description
	db HAS_EVOLUTION ; AI info

SquirtleCard:
	db TYPE_PKMN_WATER ; type
	gfx SquirtleCardGfx ; gfx
	tx SquirtleName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw SQUIRTLE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ShellRetreatName ; name
	tx ShellRetreatDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx TackleName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx TinyTurtleName ; category
	db 7 ; Pokedex number (National)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 20 * 10 ; weight
	tx SquirtleDescription ; description
	db HAS_EVOLUTION ; AI info

DarkCelebiCard:
	db TYPE_PKMN_GRASS ; type
	gfx DarkCelebiCardGfx ; gfx
	tx DarkCelebiName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw DARK_CELEBI
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DarkProvideName ; name
	tx DarkProvideDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw DarkCelebiDarkProvideEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 1, DARKNESS, 1 ; energies
	tx LeafPoisonName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_POWDER ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx TimeTravelName ; category
	db 251 ; Pokedex number (National)
	db 0
	db 32 ; level
	db 2, 0 ; length
	dw 11 * 10 ; weight
	tx DarkCelebiDescription ; description
	db 0 ; AI info

ElectrodeCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElectrodeCardGfx ; gfx
	tx ElectrodeName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw ELECTRODE
	db 70 ; hp
	db STAGE1 ; stage
	tx VoltorbName ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx SwiftName ; name
	tx SwiftDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovyleSwiftEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx MassDestructionName ; name
	tx MassDestructionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectrodeMassDestructionEffectCommands ; effect commands
	db HIGH_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 70
	db ATK_ANIM_BIG_SELFDESTRUCTION ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BallName ; category
	db 85 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 3, 11 ; length
	dw 147 * 10 ; weight
	tx ElectrodeDescription ; description
	db 0 ; AI info

HeracrossCard:
	db TYPE_PKMN_GRASS ; type
	gfx HeracrossCardGfx ; gfx
	tx HeracrossName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw HERACROSS
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ExtraDrawName ; name
	tx ExtraDrawDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw HeracrossExtraDrawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 2, COLORLESS, 1 ; energies
	tx SonicboomName ; name
	tx NoWeaknessResistanceDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw IgnoreWeaknessResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SONICBOOM ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx SingleHornName ; category
	db 168 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 4, 11 ; length
	dw 119 * 10 ; weight
	tx HeracrossDescription ; description
	db 0 ; AI info

JirachiLv28Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx JirachiLv28CardGfx ; gfx
	tx JirachiName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw JIRACHI_LV28
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx MakeaWishName ; name
	tx MakeAWishDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw JirachiMakeAWishEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy PSYCHIC, 1, METAL, 1 ; energies
	tx MindBendName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WishName ; category
	db 201 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx JirachiDescription ; description
	db 0 ; AI info

MachampCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx MachampCardGfx ; gfx
	tx MachampName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw MACHAMP
	db 120 ; hp
	db STAGE2 ; stage
	tx MachokeName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx OverzealousName ; name
	tx OverzealousDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx BrickSmashName ; name
	tx SwiftDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovyleSwiftEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx SuperpowerName ; category
	db 75 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_MACHAMP ; extra attacks
	db 54 ; level
	db 5, 3 ; length
	dw 287 * 10 ; weight
	tx MachampDescription ; description
	db 0 ; AI info

PinsirCard:
	db TYPE_PKMN_GRASS ; type
	gfx PinsirCardGfx ; gfx
	tx PinsirName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw PINSIR
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx CrustName ; name
	tx CrustDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx SonicboomName ; name
	tx NoWeaknessResistanceDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw IgnoreWeaknessResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SONICBOOM ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx StagBeetleName ; category
	db 167 ; Pokedex number (Hoenn)
	db 0
	db 29 ; level
	db 4, 11 ; length
	dw 121 * 10 ; weight
	tx PinsirDescription ; description
	db 0 ; AI info

ChimechoCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx ChimechoCardGfx ; gfx
	tx ChimechoName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw CHIMECHO
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ChimeName ; name
	tx ChimeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ChimechoChimeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
	tx PsychicBoomName ; name
	tx PsychicBoomDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw RaltsPsychicBoomEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx WindChimeName ; category
	db 151 ; Pokedex number (Hoenn)
	db 0
	db 25 ; level
	db 2, 0 ; length
	dw 2 * 10 ; weight
	tx ChimechoDescription ; description
	db 0 ; AI info

MasquerainCard:
	db TYPE_PKMN_GRASS ; type
	gfx MasquerainCardGfx ; gfx
	tx MasquerainName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw MASQUERAIN
	db 70 ; hp
	db STAGE1 ; stage
	tx SurskitName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx WhirlwindName ; name
	tx OpponentSwitchesDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw WhismurWailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx SilverWindName ; name
	tx SilverWindDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw MasquerainSilverWindEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND_ZIGZAG ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx EyeballName ; category
	db 34 ; Pokedex number (Hoenn)
	db 0
	db 31 ; level
	db 2, 7 ; length
	dw 8 * 10 ; weight
	tx MasquerainDescription ; description
	db 0 ; AI info

TropiusCard:
	db TYPE_PKMN_GRASS ; type
	gfx TropiusCardGfx ; gfx
	tx TropiusName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw TROPIUS
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx FruitionName ; name
	tx FruitionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw TropiusFruitionEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx GustName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx FruitName ; category
	db 150 ; Pokedex number (Hoenn)
	db 0
	db 29 ; level
	db 6, 7 ; length
	dw 221 * 10 ; weight
	tx TropiusDescription ; description
	db 0 ; AI info

GlalieCard:
	db TYPE_PKMN_WATER ; type
	gfx GlalieCardGfx ; gfx
	tx GlalieName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw GLALIE
	db 80 ; hp
	db STAGE1 ; stage
	tx SnoruntName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx IceWallName ; name
	tx IceWallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx HeavyBlizzardName ; name
	tx HeavyBlizzardDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw GlalieHeavyBlizzardEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BLIZZARD ; animation

	db 1 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx FaceName ; category
	db 172 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 4, 11 ; length
	dw 566 * 10 ; weight
	tx GlalieDescription ; description
	db 0 ; AI info

IgglybuffCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx IgglybuffCardGfx ; gfx
	tx IgglybuffName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw IGGLYBUFF
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx BabyEvolutionName ; name
	tx IgglybuffBabyEvolutionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw BabyEvolutionEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx SetSongName ; name
	tx SetSongDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw IgglybuffSetSongEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BalloonName ; category
	db 137 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx IgglybuffDescription ; description
	db HAS_EVOLUTION ; AI info

LuvdiscCard:
	db TYPE_PKMN_WATER ; type
	gfx LuvdiscCardGfx ; gfx
	tx LuvdiscName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw LUVDISC
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx LovingDrawName ; name
	tx LovingDrawDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw LuvdiscLovingDrawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1 ; energies
	tx SweetTemptationName ; name
	tx SweetTemptationDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw LuvdiscSweetTemptationEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_BOYFRIENDS ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RendezvousName ; category
	db 183 ; Pokedex number (Hoenn)
	db 0
	db 23 ; level
	db 2, 0 ; length
	dw 19 * 10 ; weight
	tx LuvdiscDescription ; description
	db 0 ; AI info

MachokeCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx MachokeCardGfx ; gfx
	tx MachokeName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw MACHOKE
	db 80 ; hp
	db STAGE1 ; stage
	tx MachopName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx StrikesBackName ; name
	tx MachokeStrikesBackDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx LowKickName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx SuperpowerName ; category
	db 74 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 4, 11 ; length
	dw 155 * 10 ; weight
	tx MachokeDescription ; description
	db HAS_EVOLUTION ; AI info

StaryuCard:
	db TYPE_PKMN_WATER ; type
	gfx StaryuCardGfx ; gfx
	tx StaryuName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw STARYU
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx CoreGuardName ; name
	tx CoreGuardDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1 ; energies
	tx PoundName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx StarShapeName ; category
	db 143 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 2, 7 ; length
	dw 76 * 10 ; weight
	tx StaryuDescription ; description
	db HAS_EVOLUTION ; AI info

TentacoolCard:
	db TYPE_PKMN_WATER ; type
	gfx TentacoolCardGfx ; gfx
	tx TentacoolName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw TENTACOOL
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx FreefloatingName ; name
	tx FreefloatingDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx WrapName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx JellyfishName ; category
	db 66 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 11 ; length
	dw 100 * 10 ; weight
	tx TentacoolDescription ; description
	db HAS_EVOLUTION ; AI info

VoltorbCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx VoltorbCardGfx ; gfx
	tx VoltorbName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw VOLTORB
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RechargeName ; name
	tx RechargeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw VoltorbRechargeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx RollingAttackName ; name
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

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BallName ; category
	db 84 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 23 * 10 ; weight
	tx VoltorbDescription ; description
	db HAS_EVOLUTION ; AI info

MinunLv24Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MinunLv24CardGfx ; gfx
	tx MinunName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw MINUN_LV24
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ChainofEventsName ; name
	tx ChainOfEventsDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx CheerOnName ; name
	tx CheerOnDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CheerOnEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx CheeringName ; category
	db 81 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_MINUN_LV24 ; extra attacks
	db 24 ; level
	db 1, 4 ; length
	dw 9 * 10 ; weight
	tx MinunDescription ; description
	db 0 ; AI info

PlusleLv24Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx PlusleLv24CardGfx ; gfx
	tx PlusleName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw PLUSLE_LV24
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ChainofEventsName ; name
	tx ChainOfEventsDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx CheerOnName ; name
	tx CheerOnDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CheerOnEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx CheeringName ; category
	db 80 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_PLUSLE_LV24 ; extra attacks
	db 24 ; level
	db 1, 4 ; length
	dw 9 * 10 ; weight
	tx PlusleDescription ; description
	db 0 ; AI info

ShedinjaCard:
	db TYPE_PKMN_GRASS ; type
	gfx ShedinjaCardGfx ; gfx
	tx ShedinjaName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SHEDINJA
	db 30 ; hp
	db STAGE1 ; stage
	tx NincadaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx WonderGuardName ; name
	tx WonderGuardDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx DamageCurseName ; name
	tx DamageCurseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ShedinjaDamageCurseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db NONE ; weakness
	db NONE ; resistance
	tx ShedName ; category
	db 44 ; Pokedex number (Hoenn)
	db 0
	db 20 ; level
	db 2, 7 ; length
	dw 3 * 10 ; weight
	tx ShedinjaDescription ; description
	db 0 ; AI info

NinjaskLv33Card:
	db TYPE_PKMN_GRASS ; type
	gfx NinjaskLv33CardGfx ; gfx
	tx NinjaskName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw NINJASK_LV33
	db 70 ; hp
	db STAGE1 ; stage
	tx NincadaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx LooseShellName ; name
	tx LooseShellDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw NinjaskLooseShellEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx QuickTouchName ; name
	tx QuickTouchDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NinjaskQuickTouchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	db 0 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx NinjaName ; category
	db 43 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 2, 7 ; length
	dw 26 * 10 ; weight
	tx NinjaskDescription ; description
	db 0 ; AI info

WhiscashCard:
	db TYPE_PKMN_WATER ; type
	gfx WhiscashCardGfx ; gfx
	tx WhiscashName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw WHISCASH
	db 90 ; hp
	db STAGE1 ; stage
	tx BarboachName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx SubmergeName ; name
	tx SubmergeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx SurfName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	db 2 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx WhiskersName ; category
	db 128 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_WHISCASH ; extra attacks
	db 38 ; level
	db 2, 11 ; length
	dw 52 * 10 ; weight
	tx WhiscashDescription ; description
	db 0 ; AI info

ClaydolLv36Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx ClaydolLv36CardGfx ; gfx
	tx ClaydolName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw CLAYDOL_LV36
	db 80 ; hp
	db STAGE1 ; stage
	tx BaltoyName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PrimalPullName ; name
	tx PrimalPullDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
	tx MuddyEyeName ; name
	tx MuddyEyeDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw ClaydolMuddyEyeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ClayDollName ; category
	db 132 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 4, 11 ; length
	dw 238 * 10 ; weight
	tx ClaydolDescription ; description
	db 0 ; AI info

CastformCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx CastformCardGfx ; gfx
	tx CastformName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw CASTFORM
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx TemperamentalWeatherName ; name
	tx TemperamentalWeatherDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw TemperamentalWeatherEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx ForecastName ; name
	tx ForecastDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CastformForecastEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx WeatherName ; category
	db 142 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_CASTFORM ; extra attacks
	db 23 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx CastformDescription ; description
	db 0 ; AI info

RainCastformCard:
	db TYPE_PKMN_WATER ; type
	gfx RainCastformCardGfx ; gfx
	tx RainCastformName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw RAIN_CASTFORM
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx TemperamentalWeatherName ; name
	tx TemperamentalWeatherDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw TemperamentalWeatherEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1 ; energies
	tx ScatteredShowerName ; name
	tx ScatteredShowerDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CastformScatteredShowerEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx WeatherName ; category
	db 142 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_RAIN_CASTFORM ; extra attacks
	db 24 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx RainCastformDescription ; description
	db 0 ; AI info

SnowCloudCastformCard:
	db TYPE_PKMN_WATER ; type
	gfx SnowCloudCastformCardGfx ; gfx
	tx SnowcloudCastformName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw SNOW_CLOUD_CASTFORM
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx TemperamentalWeatherName ; name
	tx TemperamentalWeatherDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw TemperamentalWeatherEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1 ; energies
	tx FlurriesName ; name
	tx FlurriesDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw CastformFlurriesEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BLIZZARD ; animation

	db 2 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx WeatherName ; category
	db 142 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_SNOW_CLOUD_CASTFORM ; extra attacks
	db 28 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx SnowcloudCastformDescription ; description
	db 0 ; AI info

SunnyCastformCard:
	db TYPE_PKMN_FIRE ; type
	gfx SunnyCastformCardGfx ; gfx
	tx SunnyCastformName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw SUNNY_CASTFORM
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx TemperamentalWeatherName ; name
	tx TemperamentalWeatherDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw TemperamentalWeatherEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy FIRE, 1 ; energies
	tx SunshineName ; name
	tx SunshineDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CastformSunshineEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx WeatherName ; category
	db 142 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_SUNNY_CASTFORM ; extra attacks
	db 27 ; level
	db 1, 0 ; length
	dw 2 * 10 ; weight
	tx SunnyCastformDescription ; description
	db 0 ; AI info

RelicanthCard:
	db TYPE_PKMN_WATER ; type
	gfx RelicanthCardGfx ; gfx
	tx RelicanthName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw RELICANTH
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx DeepSleepName ; name
	tx DeepSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1 ; energies
	tx YawnName ; name
	tx MayInflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LatiasExHypnoblastEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx LongevityName ; category
	db 179 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 3, 3 ; length
	dw 52 * 10 ; weight
	tx RelicanthDescription ; description
	db 0 ; AI info

DodrioCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DodrioCardGfx ; gfx
	tx DodrioName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw DODRIO
	db 80 ; hp
	db STAGE1 ; stage
	tx DoduoName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx FastFeetName ; name
	tx FastFeetDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RetaliateName ; name
	tx DodriosRetaliateDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw KinglerFlailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx TripleBirdName ; category
	db 93 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_DODRIO ; extra attacks
	db 35 ; level
	db 5, 11 ; length
	dw 188 * 10 ; weight
	tx DodrioDescription ; description
	db 0 ; AI info

RhydonCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx RhydonCardGfx ; gfx
	tx RhydonName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw RHYDON
	db 90 ; hp
	db STAGE1 ; stage
	tx RhyhornName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PowerDiffusionName ; name
	tx PowerDiffusionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx HornDrillName ; name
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

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx DrillName ; category
	db 170 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_RHYDON ; extra attacks
	db 37 ; level
	db 6, 3 ; length
	dw 265 * 10 ; weight
	tx TeamMagmasRhydonDescription ; description
	db 0 ; AI info

BalloonBerryCard:
	db TYPE_TRAINER ; type
	gfx BalloonBerryCardGfx ; gfx
	tx BalloonBerryName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw BALLOON_BERRY
	dw BalloonBerryEffectCommands ; effect commands
	tx BalloonBerryDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

BufferPieceCard:
	db TYPE_TRAINER ; type
	gfx BufferPieceCardGfx ; gfx
	tx BufferPieceName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw BUFFER_PIECE
	dw BufferPieceEffectCommands ; effect commands
	tx BufferPieceDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

EnergyRecycleSystemCard:
	db TYPE_TRAINER ; type
	gfx EnergyRecycleSystemCardGfx ; gfx
	tx EnergyRecycleSystemName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw ENERGY_RECYCLE_SYSTEM
	dw EnergyRecycleSystemEffectCommands ; effect commands
	tx EnergyRecycleSystemDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

AncientTechnicalMachineIceCard:
	db TYPE_TRAINER ; type
	gfx AncientTechnicalMachineIceCardGfx ; gfx
	tx AncientTechnicalMachineIceName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANCIENT_TECHNICAL_MACHINE_ICE
	dw AncientTechnicalMachineIceEffectCommands ; effect commands
	tx AncientTechnicalMachineIceDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TECHNICAL_MACHINE ; Trainer kind

AncientTechnicalMachineSteelCard:
	db TYPE_TRAINER ; type
	gfx AncientTechnicalMachineSteelCardGfx ; gfx
	tx AncientTechnicalMachineSteelName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANCIENT_TECHNICAL_MACHINE_STEEL
	dw AncientTechnicalMachineSteelEffectCommands ; effect commands
	tx AncientTechnicalMachineSteelDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TECHNICAL_MACHINE ; Trainer kind

AncientTombCard:
	db TYPE_TRAINER ; type
	gfx AncientTombCardGfx ; gfx
	tx AncientTombName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANCIENT_TOMB
	dw AncientTombEffectCommands ; effect commands
	tx AncientTombDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

LifeHerbCard:
	db TYPE_TRAINER ; type
	gfx LifeHerbCardGfx ; gfx
	tx LifeHerbName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw LIFE_HERB
	dw LifeHerbEffectCommands ; effect commands
	tx LifeHerbDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind
