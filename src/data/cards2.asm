; more cards. CardPointers is in cards.asm

DustoxCard:
	db TYPE_PKMN_GRASS ; type
	gfx DustoxCardGfx ; gfx
	tx DustoxName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw DUSTOX
	db 90 ; hp
	db STAGE2 ; stage
	tx CascoonName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ProtectiveDustName ; name
	tx ProtectiveDustDescription ; description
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
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx PoisonMothName ; category
	db 18 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_DUSTOX ; extra attacks
	db 42 ; level
	db 3, 11 ; length
	dw 70 * 10 ; weight
	tx DustoxDescription ; description
	db 0 ; AI info

HariyamaLv36Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx HariyamaLv36CardGfx ; gfx
	tx HariyamaName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw HARIYAMA_LV36
	db 90 ; hp
	db STAGE1 ; stage
	tx MakuhitaName ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx SuperSlapPushName ; name
	tx SuperSlapPushDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw HariyamaSuperSlapPushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx MegaThrowName ; name
	tx MegaThrowDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw HariyamaMegaThrowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SEISMIC_TOSS ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ArmThrustName ; category
	db 48 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 7, 7 ; length
	dw 560 * 10 ; weight
	tx HariyamaDescription ; description
	db 0 ; AI info

MightyenaLv32Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx MightyenaLv32CardGfx ; gfx
	tx MightyenaName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw MIGHTYENA_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx PoochyenaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx IntimidatingFangName ; name
	tx MightyenaFangDescription ; description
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
	energy DARKNESS, 1, COLORLESS, 2 ; energies
	tx ShakedownName ; name
	tx DiscardFromHandDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw DiscardFromHandEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 11 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 3, 3 ; length
	dw 82 * 10 ; weight
	tx MightyenaDescription ; description
	db 0 ; AI info

BlazikenLv50Card:
	db TYPE_PKMN_FIRE ; type
	gfx BlazikenLv50CardGfx ; gfx
	tx BlazikenName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw BLAZIKEN_LV50
	db 110 ; hp
	db STAGE2 ; stage
	tx CombuskenName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx ClutchName ; name
	tx CantRetreatNextTurnDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw CantRetreatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 3 ; energies
	tx FlamethrowerName ; name
	tx FlareonsFlamethrowerDescription ; description
	dw NONE ; description (cont)
	db 80 ; damage
	db DAMAGE_NORMAL ; category
	dw FlareonFlamethrowerEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx BlazeName ; category
	db 6 ; Pokedex number (Hoenn)
	db 0
	db 50 ; level
	db 6, 3 ; length
	dw 115 * 10 ; weight
	tx BlazikenDescription ; description
	db 0 ; AI info

PelipperLv30Card:
	db TYPE_PKMN_WATER ; type
	gfx PelipperLv30CardGfx ; gfx
	tx PelipperName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw PELIPPER_LV30
	db 70 ; hp
	db STAGE1 ; stage
	tx WingullName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx StockpileName ; name
	tx StockpileDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw PelipperStockpileEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx SpitUpName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw PelipperSpitUpEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx WaterBirdName ; category
	db 28 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_PELIPPER_LV30 ; extra attacks
	db 30 ; level
	db 3, 11 ; length
	dw 62 * 10 ; weight
	tx PelipperDescription ; description
	db 0 ; AI info

SharpedoCard:
	db TYPE_PKMN_WATER ; type
	gfx SharpedoCardGfx ; gfx
	tx SharpedoName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw SHARPEDO
	db 70 ; hp
	db STAGE1 ; stage
	tx CarvanhaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx RoughSkinName ; name
	tx SharpedoRoughSkinDescription ; description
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
	tx DarkSlashName ; name
	tx DarkSlashDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw SharpedoDarkSlashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BrutalName ; category
	db 98 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 5, 11 ; length
	dw 196 * 10 ; weight
	tx SharpedoDescription ; description
	db 0 ; AI info

SwampertLv46Card:
	db TYPE_PKMN_WATER ; type
	gfx SwampertLv46CardGfx ; gfx
	tx SwampertName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SWAMPERT_LV46
	db 100 ; hp
	db STAGE2 ; stage
	tx MarshtompName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx NaturalRemedyName ; name
	tx NaturalRemedyDescription ; description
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
	tx WaterArrowName ; name
	tx WaterArrowDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SeakingWaterArrowEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_WATER_JETS ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx MudFishName ; category
	db 9 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_SWAMPERT_LV46 ; extra attacks
	db 46 ; level
	db 4, 11 ; length
	dw 181 * 10 ; weight
	tx SwampertDescription ; description
	db 0 ; AI info

CascoonCard:
	db TYPE_PKMN_GRASS ; type
	gfx CascoonCardGfx ; gfx
	tx CascoonName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw CASCOON
	db 70 ; hp
	db STAGE1 ; stage
	tx WurmpleName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx HardCocoonName ; name
	tx HardCocoonDescription ; description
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
	energy GRASS, 1 ; energies
	tx PoisonThreadName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STRING_SHOT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx CocoonName ; category
	db 17 ; Pokedex number (Hoenn)
	db 0
	db 20 ; level
	db 2, 4 ; length
	dw 25 * 10 ; weight
	tx CascoonDescription ; description
	db HAS_EVOLUTION ; AI info

CombuskenLv29Card:
	db TYPE_PKMN_FIRE ; type
	gfx CombuskenLv29CardGfx ; gfx
	tx CombuskenName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw COMBUSKEN_LV29
	db 80 ; hp
	db STAGE1 ; stage
	tx TorchicName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx NaturalCureName ; name
	tx CombuskenNaturalCureDescription ; description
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
	tx LungeName ; name
	tx CombuskensLungeDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw CombuskenLungeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx YoungFowlName ; category
	db 5 ; Pokedex number (Hoenn)
	db 0
	db 29 ; level
	db 2, 11 ; length
	dw 43 * 10 ; weight
	tx CombuskenDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

DelcattyLv31Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx DelcattyLv31CardGfx ; gfx
	tx DelcattyName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw DELCATTY_LV31
	db 80 ; hp
	db STAGE1 ; stage
	tx SkittyName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx EnergyCallName ; name
	tx EnergyCallDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw DelcattyEnergyCallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx CannonballName ; name
	tx CannonballDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw DelcattyCannonballEffectCommands ; effect commands
	db NONE ; flags 1
	db ATTACHED_ENERGY_BOOST ; flags 2
	db NONE ; flags 3
	db MAX_ENERGY_BOOST_IS_NOT_LIMITED
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx PrimName ; category
	db 62 ; Pokedex number (Hoenn)
	db 0
	db 31 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx DelcattyDescription ; description
	db 0 ; AI info

GrovyleLv27Card:
	db TYPE_PKMN_GRASS ; type
	gfx GrovyleLv27CardGfx ; gfx
	tx GrovyleName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw GROVYLE_LV27
	db 80 ; hp
	db STAGE1 ; stage
	tx TreeckoName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx NaturalCureName ; name
	tx GrovyleNaturalCureDescription ; description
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
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx WoodGeckoName ; category
	db 2 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 2, 11 ; length
	dw 48 * 10 ; weight
	tx GrovyleDescription ; description
	db HAS_EVOLUTION ; AI info

KirliaLv26Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx KirliaLv26CardGfx ; gfx
	tx KirliaName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw KIRLIA_LV26
	db 70 ; hp
	db STAGE1 ; stage
	tx RaltsName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx RemovalBeamName ; name
	tx RemovalBeamDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw KirliaRemovalBeamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx SuperPsyName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx EmotionName ; category
	db 30 ; Pokedex number (Hoenn)
	db 0
	db 26 ; level
	db 2, 7 ; length
	dw 45 * 10 ; weight
	tx KirliaDescription ; description
	db HAS_EVOLUTION ; AI info

LaironLv34Card:
	db TYPE_PKMN_METAL ; type
	gfx LaironLv34CardGfx ; gfx
	tx LaironName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw LAIRON_LV34
	db 70 ; hp
	db STAGE1 ; stage
	tx AronName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx RamName ; name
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
	energy METAL, 1, COLORLESS, 2 ; energies
	tx MetalClawName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 71 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 2, 11 ; length
	dw 265 * 10 ; weight
	tx LaironDescription ; description
	db HAS_EVOLUTION ; AI info

MarshtompLv28Card:
	db TYPE_PKMN_WATER ; type
	gfx MarshtompLv28CardGfx ; gfx
	tx MarshtompName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw MARSHTOMP_LV28
	db 80 ; hp
	db STAGE1 ; stage
	tx MudkipName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx NaturalCureName ; name
	tx MarshtompNaturalCureDescription ; description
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
	tx AquaSonicName ; name
	tx AquaSonicDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw VaporeonAquaSonicEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx MudFishName ; category
	db 8 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 2, 4 ; length
	dw 62 * 10 ; weight
	tx MarshtompDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

AronLv13Card:
	db TYPE_PKMN_METAL ; type
	gfx AronLv13CardGfx ; gfx
	tx AronName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw ARON_LV13
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx TearyEyesName ; name
	tx TearyEyesDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AronTearyEyesEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CRY ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RamName ; name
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
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 70 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 4 ; length
	dw 132 * 10 ; weight
	tx AronDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

AronLv16Card:
	db TYPE_PKMN_METAL ; type
	gfx AronLv16CardGfx ; gfx
	tx AronName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw ARON_LV16
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx GnawName ; name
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

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 70 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 1, 4 ; length
	dw 132 * 10 ; weight
	tx AronDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

CarvanhaCard:
	db TYPE_PKMN_WATER ; type
	gfx CarvanhaCardGfx ; gfx
	tx CarvanhaName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw CARVANHA
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx RoughSkinName ; name
	tx CarvanhaRoughSkinDescription ; description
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
	tx BigBiteName ; name
	tx CantRetreatNextTurnDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw CantRetreatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx SavageName ; category
	db 97 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 2, 7 ; length
	dw 46 * 10 ; weight
	tx CarvanhaDescription ; description
	db HAS_EVOLUTION ; AI info

ElectrikeLv12Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElectrikeLv12CardGfx ; gfx
	tx ElectrikeName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw ELECTRIKE_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HeadbuttName ; name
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
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightningName ; category
	db 78 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 34 * 10 ; weight
	tx ElectrikeLv13Description ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

MakuhitaLv14Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx MakuhitaLv14CardGfx ; gfx
	tx MakuhitaName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw MAKUHITA_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SlapPushName ; name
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
	tx LungeOutName ; name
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
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx GutsName ; category
	db 47 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 3, 3 ; length
	dw 191 * 10 ; weight
	tx MakuhitaDescription ; description
	db HAS_EVOLUTION ; AI info

MakuhitaLv16Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx MakuhitaLv16CardGfx ; gfx
	tx MakuhitaName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw MAKUHITA_LV16
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx FakeOutName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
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
	tx GutsName ; category
	db 47 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 3, 3 ; length
	dw 191 * 10 ; weight
	tx MakuhitaDescription ; description
	db HAS_EVOLUTION ; AI info

MudkipLv12Card:
	db TYPE_PKMN_WATER ; type
	gfx MudkipLv12CardGfx ; gfx
	tx MudkipName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw MUDKIP_LV12
	db 50 ; hp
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
	db NONE ; resistance
	tx MudFishName ; category
	db 7 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 17 * 10 ; weight
	tx MudkipDescription ; description
	db AI_INFO_UNK_05 | HAS_EVOLUTION ; AI info

PoochyenaLv10Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx PoochyenaLv10CardGfx ; gfx
	tx PoochyenaName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw POOCHYENA_LV10
	db 40 ; hp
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
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 10 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

PoochyenaLv14Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx PoochyenaLv14CardGfx ; gfx
	tx PoochyenaName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw POOCHYENA_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy DARKNESS, 1 ; energies
	tx KnockOffName ; name
	tx DiscardFromHandDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw DiscardFromHandEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RearKickName ; name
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
	tx BiteName ; category
	db 10 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

RaltsLv11Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx RaltsLv11CardGfx ; gfx
	tx RaltsName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw RALTS_LV11
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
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
	tx FeelingName ; category
	db 29 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 4 ; length
	dw 15 * 10 ; weight
	tx RaltsDescription ; description
	db HAS_EVOLUTION ; AI info

RaltsLv14Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx RaltsLv14CardGfx ; gfx
	tx RaltsName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw RALTS_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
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

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx LinkBlastName ; name
	tx RaltsLinkBlastDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw LinkBlastEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx FeelingName ; category
	db 29 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 15 * 10 ; weight
	tx RaltsDescription ; description
	db HAS_EVOLUTION ; AI info

SkittyLv12Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SkittyLv12CardGfx ; gfx
	tx SkittyName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw SKITTY_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PlusEnergyName ; name
	tx PlusEnergyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SkittyPlusEnergyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx ScratchName ; name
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
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx KittenName ; category
	db 61 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx SkittyLv14Description ; description
	db HAS_EVOLUTION ; AI info

TorchicLv12Card:
	db TYPE_PKMN_FIRE ; type
	gfx TorchicLv12CardGfx ; gfx
	tx TorchicName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw TORCHIC_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SingeName ; name
	tx MayInflictBurnDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NumelBurnOffEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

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
	db WR_WATER ; weakness
	db NONE ; resistance
	tx ChickName ; category
	db 4 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 6 * 10 ; weight
	tx TorchicDescription ; description
	db AI_INFO_UNK_05 | HAS_EVOLUTION ; AI info

TreeckoLv11Card:
	db TYPE_PKMN_GRASS ; type
	gfx TreeckoLv11CardGfx ; gfx
	tx TreeckoName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw TREECKO_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx PoisonBreathName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FOUL_GAS ; animation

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
	tx WoodGeckoName ; category
	db 1 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 8 ; length
	dw 11 * 10 ; weight
	tx TreeckoDescription ; description
	db HAS_EVOLUTION ; AI info

CacneaLv12Card:
	db TYPE_PKMN_GRASS ; type
	gfx CacneaLv12CardGfx ; gfx
	tx CacneaName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw CACNEA_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PoisonPaybackName ; name
	tx CacneaPoisonPaybackDescription ; description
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
	tx LightPunchName ; name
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
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx CactusName ; category
	db 119 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 113 * 10 ; weight
	tx CacneaDescription ; description
	db HAS_EVOLUTION ; AI info

CacneaLv14Card:
	db TYPE_PKMN_GRASS ; type
	gfx CacneaLv14CardGfx ; gfx
	tx CacneaName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw CACNEA_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx PoisonStingName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NEEDLES ; animation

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
	tx CactusName ; category
	db 119 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 113 * 10 ; weight
	tx CacneaDescription ; description
	db HAS_EVOLUTION ; AI info

CacturneCard:
	db TYPE_PKMN_GRASS ; type
	gfx CacturneCardGfx ; gfx
	tx CacturneName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw CACTURNE
	db 80 ; hp
	db STAGE1 ; stage
	tx CacneaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PoisonPaybackName ; name
	tx CacturnePoisonPaybackDescription ; description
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
	energy COLORLESS, 3 ; energies
	tx FeintAttackName ; name
	tx FeintAttackDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ShiftryFeintAttackEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 4
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx ScarecrowName ; category
	db 120 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 4, 3 ; length
	dw 171 * 10 ; weight
	tx CacturneDescription ; description
	db 0 ; AI info

CyndaquilCard:
	db TYPE_PKMN_FIRE ; type
	gfx CyndaquilCardGfx ; gfx
	tx CyndaquilName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw CYNDAQUIL
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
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

	; attack 2
	energy FIRE, 1 ; energies
	tx SingeName ; name
	tx MayInflictBurnDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NumelBurnOffEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FireMouseName ; category
	db 155 ; Pokedex number (National)
	db 0
	db 12 ; level
	db 1, 8 ; length
	dw 17 * 10 ; weight
	tx CyndaquilDescription ; description
	db HAS_EVOLUTION ; AI info

QuilavaCard:
	db TYPE_PKMN_FIRE ; type
	gfx QuilavaCardGfx ; gfx
	tx QuilavaName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw QUILAVA
	db 80 ; hp
	db STAGE1 ; stage
	tx CyndaquilName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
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

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx BurningClawName ; name
	tx BurningClawDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw QuilavaBurningClawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx VolcanoName ; category
	db 156 ; Pokedex number (National)
	db 0
	db 28 ; level
	db 2, 11 ; length
	dw 42 * 10 ; weight
	tx QuilavaDescription ; description
	db HAS_EVOLUTION ; AI info

TyphlosionExCard:
	db TYPE_PKMN_FIRE ; type
	gfx TyphlosionExCardGfx ; gfx
	tx TyphlosionexName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw TYPHLOSION_EX
	db 160 ; hp
	db STAGE2 ; stage
	tx QuilavaName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx RingofFireName ; name
	tx RingOfFireDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw TyphlosionExRingOfFireEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FIRE_SPIN ; animation

	; attack 2
	energy FIRE, 3, COLORLESS, 2 ; energies
	tx SplitBlastName ; name
	tx SplitBlastDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw TyphlosionExSplitBlastEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 5
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_FIGHTING | WR_WATER ; weakness
	db NONE ; resistance
	tx VolcanoName ; category
	db 157 ; Pokedex number (National)
	db 0
	db 80 ; level
	db 5, 7 ; length
	dw 175 * 10 ; weight
	tx TyphlosionexDescription ; description
	db 0 ; AI info

BaltoyCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx BaltoyCardGfx ; gfx
	tx BaltoyName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw BALTOY
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RapidSpinName ; name
	tx RapidSpinDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw BaltoyRapidSpinEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND_ZIGZAG ; animation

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
	tx ClayDollName ; category
	db 131 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 47 * 10 ; weight
	tx BaltoyDescription ; description
	db 0 ; AI info

BreloomLv30Card:
	db TYPE_PKMN_GRASS ; type
	gfx BreloomLv30CardGfx ; gfx
	tx BreloomName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw BRELOOM_LV30
	db 70 ; hp
	db STAGE1 ; stage
	tx ShroomishName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SuperPoisonBreathName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FOUL_GAS ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx SkyUppercutName ; name
	tx SkyUppercutDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw HitmonchanExSkyUppercutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx MushroomName ; category
	db 35 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 3, 11 ; length
	dw 86 * 10 ; weight
	tx BreloomDescription ; description
	db 0 ; AI info

ShroomishLv12Card:
	db TYPE_PKMN_GRASS ; type
	gfx ShroomishLv12CardGfx ; gfx
	tx ShroomishName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw SHROOMISH_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx GrowthSpurtName ; name
	tx GrowthSpurtDescription ; description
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
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx PoisonpowderName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_POWDER ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx MushroomName ; category
	db 34 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 10 * 10 ; weight
	tx ShroomishDescription ; description
	db HAS_EVOLUTION ; AI info

SeedotLv10Card:
	db TYPE_PKMN_GRASS ; type
	gfx SeedotLv10CardGfx ; gfx
	tx SeedotName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw SEEDOT_LV10
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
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
	tx AcornName ; category
	db 22 ; Pokedex number (National)
	db 0
	db 10 ; level
	db 1, 8 ; length
	dw 9 * 10 ; weight
	tx SeedotDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

NuzleafLv26Card:
	db TYPE_PKMN_GRASS ; type
	gfx NuzleafLv26CardGfx ; gfx
	tx NuzleafName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw NUZLEAF_LV26
	db 80 ; hp
	db STAGE1 ; stage
	tx SeedotName ; pre-evo name

	; attack 1
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx StunSporeName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SPORE ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx RazorWindName ; name
	tx CombuskensLungeDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw NuzleafRazorWindEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WilyName ; category
	db 23 ; Pokedex number (Hoenn)
	db 0
	db 26 ; level
	db 3, 3 ; length
	dw 62 * 10 ; weight
	tx NuzleafDescription ; description
	db HAS_EVOLUTION ; AI info

ShiftryLv45Card:
	db TYPE_PKMN_GRASS ; type
	gfx ShiftryLv45CardGfx ; gfx
	tx ShiftryName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SHIFTRY_LV45
	db 120 ; hp
	db STAGE2 ; stage
	tx NuzleafName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx FanAwayName ; name
	tx FanAwayDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ShiftryFanAwayEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 2, COLORLESS, 2 ; energies
	tx LightTouchThrowName ; name
	tx LightTouchThrowDescription ; description
	dw NONE ; description (cont)
	db 80 ; damage
	db DAMAGE_MINUS ; category
	dw ShiftryLightTouchThrowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SEISMIC_TOSS ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WickedName ; category
	db 24 ; Pokedex number (Hoenn)
	db 0
	db 45 ; level
	db 4, 3 ; length
	dw 131 * 10 ; weight
	tx ShiftryDescription ; description
	db 0 ; AI info

LotadLv11Card:
	db TYPE_PKMN_WATER ; type
	gfx LotadLv11CardGfx ; gfx
	tx LotadName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw LOTAD_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx RainDishName ; name
	tx LotadRainDishDescription ; description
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
	tx RamName ; name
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
	tx WaterWeedName ; category
	db 19 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 8 ; length
	dw 6 * 10 ; weight
	tx LotadDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

LombreLv24Card:
	db TYPE_PKMN_WATER ; type
	gfx LombreLv24CardGfx ; gfx
	tx LombreName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw LOMBRE_LV24
	db 60 ; hp
	db STAGE1 ; stage
	tx LotadName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx RainDishName ; name
	tx LombreRainDishDescription ; description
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
	tx DoubleScratchName ; name
	tx DoubleScratch30Description ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_X ; category
	dw NidorinaDoubleKickEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx JollyName ; category
	db 20 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 3, 11 ; length
	dw 72 * 10 ; weight
	tx LombreDescription ; description
	db HAS_EVOLUTION ; AI info

NatuCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx NatuCardGfx ; gfx
	tx NatuName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw NATU
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PeckName ; name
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
	energy PSYCHIC, 1 ; energies
	tx SoothingWaveName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYPNOSIS ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx LittleBirdName ; category
	db 162 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 0, 8 ; length
	dw 4 * 10 ; weight
	tx NatuDescription ; description
	db HAS_EVOLUTION ; AI info

XatuCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx XatuCardGfx ; gfx
	tx XatuName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw XATU
	db 70 ; hp
	db STAGE1 ; stage
	tx NatuName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx HealingWindName ; name
	tx XatuHealingWindDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw XatuHealingWindEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx PsyimpactName ; name
	tx PsyimpactDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw XatuPsyimpactEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 0 ; retreat cost
	db WR_PSYCHIC ; weakness
	db WR_FIGHTING ; resistance
	tx MysticName ; category
	db 163 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 4, 11 ; length
	dw 33 * 10 ; weight
	tx XatuDescription ; description
	db 0 ; AI info

SandshrewCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx SandshrewCardGfx ; gfx
	tx SandshrewName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw SANDSHREW
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx PoisonNeedleName ; name
	tx MayInflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw PoisonBreath50EffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NEEDLES ; animation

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
	tx MouseName ; category
	db 112 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 26 * 10 ; weight
	tx SandshrewDescription ; description
	db HAS_EVOLUTION ; AI info

SandslashCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx SandslashCardGfx ; gfx
	tx SandslashName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw SANDSLASH
	db 70 ; hp
	db STAGE1 ; stage
	tx SandshrewName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx SandSwirlName ; name
	tx SandSwirlDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SandslashSandSwirlEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx EarthquakeName ; name
	tx EarthquakeDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw DugtrioEarthquakeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 0 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx MouseName ; category
	db 113 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 3, 3 ; length
	dw 65 * 10 ; weight
	tx SandslashDescription ; description
	db 0 ; AI info

SpearowCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SpearowCardGfx ; gfx
	tx SpearowName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SPEAROW
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SuperSpeedName ; name
	tx SuperSpeedDescription ; description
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
	energy COLORLESS, 1 ; energies
	tx PeckName ; name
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
	db WR_FIGHTING ; resistance
	tx TinyBirdName ; category
	db 21 ; Pokedex number (National)
	db 0
	db 13 ; level
	db 1, 0 ; length
	dw 4 * 10 ; weight
	tx SpearowDescription ; description
	db HAS_EVOLUTION ; AI info

FearowCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx FearowCardGfx ; gfx
	tx FearowName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw FEAROW
	db 70 ; hp
	db STAGE1 ; stage
	tx SpearowName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx DoubleWingAttackName ; name
	tx SuperSlapPushDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw HariyamaSuperSlapPushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx RendName ; name
	tx FearowRendDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw FearowRendEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx BeakName ; category
	db 22 ; Pokedex number (National)
	db 0
	db 27 ; level
	db 3, 11 ; length
	dw 84 * 10 ; weight
	tx FearowDescription ; description
	db 0 ; AI info

TrapinchCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx TrapinchCardGfx ; gfx
	tx TrapinchName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw TRAPINCH
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SandPitName ; name
	tx CantRetreatNextTurnDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw CantRetreatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx IrongripName ; name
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
	tx AntPitName ; category
	db 116 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 4 ; length
	dw 33 * 10 ; weight
	tx TrapinchDescription ; description
	db 0 ; AI info

WingullLv10Card:
	db TYPE_PKMN_WATER ; type
	gfx WingullLv10CardGfx ; gfx
	tx WingullName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw WINGULL_LV10
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SupersonicName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ZubatSupersonicEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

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
	tx SeagullName ; category
	db 27 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 2, 0 ; length
	dw 21 * 10 ; weight
	tx WingullDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

EspeonCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx EspeonCardGfx ; gfx
	tx EspeonName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw ESPEON
	db 80 ; hp
	db STAGE1 ; stage
	tx EeveeName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx ConfuseRayName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx EnergyCrushName ; name
	tx EnergyCrushDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw EspeonEnergyCrushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx SunName ; category
	db 196 ; Pokedex number (National)
	db 0
	db 40 ; level
	db 2, 11 ; length
	dw 58 * 10 ; weight
	tx EspeonDescription ; description
	db 0 ; AI info

UmbreonCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx UmbreonCardGfx ; gfx
	tx UmbreonName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw UMBREON
	db 80 ; hp
	db STAGE1 ; stage
	tx EeveeName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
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

	; attack 2
	energy DARKNESS, 1, COLORLESS, 2 ; energies
	tx MoonImpactName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx MoonlightName ; category
	db 197 ; Pokedex number (National)
	db 0
	db 40 ; level
	db 3, 3 ; length
	dw 60 * 10 ; weight
	tx UmbreonDescription ; description
	db 0 ; AI info

SteelixCard:
	db TYPE_PKMN_METAL ; type
	gfx SteelixCardGfx ; gfx
	tx SteelixName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw STEELIX
	db 100 ; hp
	db STAGE1 ; stage
	tx OnixName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx RageName ; name
	tx SteelixRageDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw FlareonRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy METAL, 2, COLORLESS, 2 ; energies
	tx SpinningTailName ; name
	tx SpinningTailDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SteelixSpinningTailEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_WHIP ; animation

	db 4 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronSnakeName ; category
	db 208 ; Pokedex number (National)
	db 0
	db 50 ; level
	db 30, 2 ; length
	dw 882 * 10 ; weight
	tx SteelixDescription ; description
	db 0 ; AI info

DelcattyLv34Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx DelcattyLv34CardGfx ; gfx
	tx DelcattyName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw DELCATTY_LV34
	db 80 ; hp
	db STAGE1 ; stage
	tx SkittyName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx ScratchName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx UltraEnergySourceName ; name
	tx UltraEnergySourceDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw DelcattyUltraEnergySourceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx PrimName ; category
	db 62 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx DelcattyDescription ; description
	db 0 ; AI info

KirliaLv30Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx KirliaLv30CardGfx ; gfx
	tx KirliaName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw KIRLIA_LV30
	db 70 ; hp
	db STAGE1 ; stage
	tx RaltsName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx PsyshockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx LinkBlastName ; name
	tx KirliaLinkBlastDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw KirliaLinkBlastEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx EmotionName ; category
	db 30 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 2, 7 ; length
	dw 45 * 10 ; weight
	tx KirliaDescription ; description
	db HAS_EVOLUTION ; AI info

LaironLv32Card:
	db TYPE_PKMN_METAL ; type
	gfx LaironLv32CardGfx ; gfx
	tx LaironName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw LAIRON_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx AronName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx IronDefenseName ; name
	tx IronDefenseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw RaichuAgilityEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PROTECT ; animation

	; attack 2
	energy METAL, 1, COLORLESS, 2 ; energies
	tx HeadbuttName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 71 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 2, 11 ; length
	dw 265 * 10 ; weight
	tx LaironDescription ; description
	db HAS_EVOLUTION ; AI info

LinooneLv26Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx LinooneLv26CardGfx ; gfx
	tx LinooneName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw LINOONE_LV26
	db 70 ; hp
	db STAGE1 ; stage
	tx ZigzagoonName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SniffOutName ; name
	tx SniffOutDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw LinooneSniffOutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx FurySwipesName ; name
	tx VigorothsFurySwipesDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_X ; category
	dw VigorothFurySwipesEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 0 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx RushingName ; category
	db 13 ; Pokedex number (Hoenn)
	db 0
	db 26 ; level
	db 1, 8 ; length
	dw 72 * 10 ; weight
	tx LinooneDescription ; description
	db 0 ; AI info

MurkrowCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx MurkrowCardGfx ; gfx
	tx MurkrowName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw MURKROW
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SurpriseName ; name
	tx MurkrowSurpriseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw LombreSurpriseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LEER ; animation

	; attack 2
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx DarkMindName ; name
	tx DarkMindDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw HypnoDarkMindEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_DARK_MIND ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx DarknessName ; category
	db 198 ; Pokedex number (National)
	db 0
	db 20 ; level
	db 1, 8 ; length
	dw 5 * 10 ; weight
	tx MurkrowDescription ; description
	db 0 ; AI info

VigorothLv30Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx VigorothLv30CardGfx ; gfx
	tx VigorothName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw VIGOROTH_LV30
	db 70 ; hp
	db STAGE1 ; stage
	tx SlakothName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FocusEnergyName ; name
	tx VigorothFocusEnergyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw PelipperStockpileEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx SlashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw VigorothFocusedSlashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx WildMonkeyName ; category
	db 37 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 4, 7 ; length
	dw 103 * 10 ; weight
	tx VigorothDescription ; description
	db HAS_EVOLUTION ; AI info

AronLv12Card:
	db TYPE_PKMN_METAL ; type
	gfx AronLv12CardGfx ; gfx
	tx AronName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw ARON_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy METAL, 1, COLORLESS, 1 ; energies
	tx SteelHeadbuttName ; name
	tx SteelHeadbuttDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw AronSteelHeadbuttEffectCommands ; effect commands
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
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 70 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 132 * 10 ; weight
	tx AronDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

DunsparceCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DunsparceCardGfx ; gfx
	tx DunsparceName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw DUNSPARCE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx StrikeandRunName ; name
	tx StrikeAndRunDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw DunsparceStrikeAndRunEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx SuddenFlashName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx LandSnakeName ; category
	db 206 ; Pokedex number (National)
	db 0
	db 16 ; level
	db 4, 11 ; length
	dw 31 * 10 ; weight
	tx DunsparceDescription ; description
	db 0 ; AI info

MarillCard:
	db TYPE_PKMN_WATER ; type
	gfx MarillCardGfx ; gfx
	tx MarillName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw MARILL
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1, COLORLESS, 1 ; energies
	tx DoubleBubbleName ; name
	tx DoubleBubbleDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw MarillDoubleBubbleEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BUBBLES ; animation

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
	db NONE ; resistance
	tx AquaMouseName ; category
	db 55 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 19 * 10 ; weight
	tx MarillDescription ; description
	db HAS_EVOLUTION ; AI info

AzumarillCard:
	db TYPE_PKMN_WATER ; type
	gfx AzumarillCardGfx ; gfx
	tx AzumarillName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw AZUMARILL
	db 70 ; hp
	db STAGE1 ; stage
	tx MarillName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DrizzleName ; name
	tx DrizzleDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AzumarillDrizzleEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx MaxBubblesName ; name
	tx MaxBubblesDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_X ; category
	dw AzumarillMaxBubblesEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BUBBLES ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx AquaRabbitName ; category
	db 56 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 2, 7 ; length
	dw 63 * 10 ; weight
	tx AzumarillDescription ; description
	db 0 ; AI info

RaltsLv12Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx RaltsLv12CardGfx ; gfx
	tx RaltsName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw RALTS_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HypnosisName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYPNOSIS ; animation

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
	tx FeelingName ; category
	db 29 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 15 * 10 ; weight
	tx RaltsDescription ; description
	db HAS_EVOLUTION ; AI info

SkittyLv16Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SkittyLv16CardGfx ; gfx
	tx SkittyName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw SKITTY_LV16
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx EnergyCatchName ; name
	tx EnergyCatchDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SkittyEnergyCatchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx DoubleEdgeName ; name
	tx SkittyDoubleEdgeDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw KoffingDoubleEdgeEffectCommands ; effect commands
	db LOW_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_HIT_RECOIL ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx KittenName ; category
	db 61 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx SkittyLv14Description ; description
	db HAS_EVOLUTION ; AI info

SlakothLv12Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SlakothLv12CardGfx ; gfx
	tx SlakothName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw SLAKOTH_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx LazyPunchName ; name
	tx LazyPunchDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw SlakothLazyPunchEffectCommands ; effect commands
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
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx SlackerName ; category
	db 36 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 7 ; length
	dw 53 * 10 ; weight
	tx SlakothDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

WailmerLv22Card:
	db TYPE_PKMN_WATER ; type
	gfx WailmerLv22CardGfx ; gfx
	tx WailmerName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw WAILMER_LV22
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx RolloutName ; name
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
	tx SuperHypnoWaveName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYPNOSIS ; animation

	db 3 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BallWhaleName ; category
	db 99 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 6, 7 ; length
	dw 287 * 10 ; weight
	tx WailmerDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

ZigzagoonLv11Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx ZigzagoonLv11CardGfx ; gfx
	tx ZigzagoonName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw ZIGZAGOON_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CollectName ; name
	tx CollectDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw KangaskhanFetchEffectCommands ; effect commands
	db NONE ; flags 1
	db DRAW_CARD ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx HeadbuttName ; name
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
	tx TinyRaccoonName ; category
	db 12 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 4 ; length
	dw 39 * 10 ; weight
	tx ZigzagoonDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

WailordExCard:
	db TYPE_PKMN_WATER ; type
	gfx WailordExCardGfx ; gfx
	tx WailordexName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw WAILORD_EX
	db 200 ; hp
	db STAGE1 ; stage
	tx WailmerName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SuperDeepDiveName ; name
	tx SuperDeepDiveDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw WailordExSuperDeepDiveEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_RECOVER ; animation

	; attack 2
	energy WATER, 3, COLORLESS, 1 ; energies
	tx DwindlingWaveName ; name
	tx DwindlingWaveDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_MINUS ; category
	dw WailordExDwindlingWaveEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 5 ; retreat cost
	db WR_GRASS | WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx FloatWhaleName ; category
	db 100 ; Pokedex number (Hoenn)
	db 0
	db 99 ; level
	db 47, 7 ; length
	dw 877 * 10 ; weight
	tx WailordDescription ; description
	db 0 ; AI info

LunatoneCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx LunatoneCardGfx ; gfx
	tx LunatoneName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw LUNATONE
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx LunarEclipseName ; name
	tx LunarEclipseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw LunarEclipseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx CosmicDrawName ; name
	tx CosmicDrawDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CosmicDrawEffectCommands ; effect commands
	db NONE ; flags 1
	db DRAW_CARD ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx MeteoriteName ; category
	db 125 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_LUNATONE ; extra attacks
	db 28 ; level
	db 3, 3 ; length
	dw 370 * 10 ; weight
	tx LunatoneDescription ; description
	db 0 ; AI info

SolrockCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx SolrockCardGfx ; gfx
	tx SolrockName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SOLROCK
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx SolarEclipseName ; name
	tx SolarEclipseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SolarEclipseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx CosmicDrawName ; name
	tx CosmicDrawDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw CosmicDrawEffectCommands ; effect commands
	db NONE ; flags 1
	db DRAW_CARD ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx MeteoriteName ; category
	db 126 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_SOLROCK ; extra attacks
	db 30 ; level
	db 3, 11 ; length
	dw 340 * 10 ; weight
	tx SolrockDescription ; description
	db 0 ; AI info

MawileCard:
	db TYPE_PKMN_METAL ; type
	gfx MawileCardGfx ; gfx
	tx MawileName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw MAWILE
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ScamName ; name
	tx ScamDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw MawileScamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy METAL, 1, COLORLESS, 1 ; energies
	tx MetalHookName ; name
	tx MetalHookDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw MawileMetalHookEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx DeceiverName ; category
	db 69 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx MawileDescription ; description
	db 0 ; AI info

SableyeCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx SableyeCardGfx ; gfx
	tx SableyeName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SABLEYE
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SupernaturalName ; name
	tx SupernaturalDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SableyeSupernaturalEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx DarkBindName ; name
	tx DarkBindDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw SableyeDarkBindEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_GAS ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx DarknessName ; category
	db 68 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 1, 8 ; length
	dw 24 * 10 ; weight
	tx SableyeDescription ; description
	db 0 ; AI info

KecleonCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx KecleonCardGfx ; gfx
	tx KecleonName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw KECLEON
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx EnergyVariationName ; name
	tx EnergyVariationDescription ; description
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
	tx DoubleScratchName ; name
	tx DoubleScratch20Description ; description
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
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx ColorSwapName ; category
	db 145 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 3, 3 ; length
	dw 49 * 10 ; weight
	tx KecleonDescription ; description
	db 0 ; AI info

WobbuffetCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx WobbuffetCardGfx ; gfx
	tx WobbuffetName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw WOBBUFFET
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx SafeguardName ; name
	tx SafeguardDescription ; description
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
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx FlipOverName ; name
	tx FlipOverDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw WobbuffetFlipOverEffectCommands ; effect commands
	db LOW_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_HIT_RECOIL ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx PatientName ; category
	db 161 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 4, 3 ; length
	dw 63 * 10 ; weight
	tx WobbuffetDescription ; description
	db 0 ; AI info

PichuCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx PichuCardGfx ; gfx
	tx PichuName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw PICHU
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx BabyEvolutionName ; name
	tx PichuBabyEvolutionDescription ; description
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
	energy LIGHTNING, 1 ; energies
	tx EnergyRetrievalName ; name
	tx EnergyRetrievalAttackDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw PichuEnergyRetrievalEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx TinyMouseName ; category
	db 155 ; Pokedex number (Hoenn)
	db 0
	db 5 ; level
	db 1, 0 ; length
	dw 4 * 10 ; weight
	tx PichuDescription ; description
	db 0 ; AI info

AzurillCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx AzurillCardGfx ; gfx
	tx AzurillName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw AZURILL
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx BabyEvolutionName ; name
	tx AzurillBabyEvolutionDescription ; description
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
	tx JumpCatchName ; name
	tx JumpCatchDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AzurillJumpCatchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx PolkaDotName ; category
	db 54 ; Pokedex number (Hoenn)
	db 0
	db 6 ; level
	db 0, 8 ; length
	dw 4 * 10 ; weight
	tx AzurillDescription ; description
	db 0 ; AI info

ElekidCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElekidCardGfx ; gfx
	tx ElekidName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw ELEKID
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx BabyEvolutionName ; name
	tx ElekidBabyEvolutionDescription ; description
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
	energy LIGHTNING, 1 ; energies
	tx GatherEnergyName ; name
	tx GatherEnergyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ElekidGatherEnergyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx ElectricName ; category
	db 239 ; Pokedex number (National)
	db 0
	db 8 ; level
	db 2, 0 ; length
	dw 52 * 10 ; weight
	tx ElekidDescription ; description
	db 0 ; AI info

WynautCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx WynautCardGfx ; gfx
	tx WynautName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw WYNAUT
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx BabyEvolutionName ; name
	tx WynautBabyEvolutionDescription ; description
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
	energy PSYCHIC, 1 ; energies
	tx AlluringSmileName ; name
	tx AlluringSmileDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw WynautAlluringSmileEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BrightName ; category
	db 160 ; Pokedex number (Hoenn)
	db 0
	db 8 ; level
	db 2, 0 ; length
	dw 31 * 10 ; weight
	tx WynautDescription ; description
	db 0 ; AI info

BlazikenExCard:
	db TYPE_PKMN_FIRE ; type
	gfx BlazikenExCardGfx ; gfx
	tx BlazikenexName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw BLAZIKEN_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx CombuskenName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx BlazeKickName ; name
	tx BlazeKickDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw BlazikenExBlazeKickEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FIRE_PUNCH ; animation

	; attack 2
	energy FIRE, 2, COLORLESS, 2 ; energies
	tx VolcanicAshName ; name
	tx VolcanicAshDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw BlazikenExVolcanicAshEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER | WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BlazeName ; category
	db 6 ; Pokedex number (Hoenn)
	db 0
	db 75 ; level
	db 6, 3 ; length
	dw 115 * 10 ; weight
	tx BlazikenDescription ; description
	db 0 ; AI info

SwampertExCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx SwampertExCardGfx ; gfx
	tx SwampertexName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw SWAMPERT_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx MarshtompName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HyperPumpName ; name
	tx HyperPumpDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw SwampertExHyperPumpEffectCommands ; effect commands
	db NONE ; flags 1
	db ATTACHED_ENERGY_BOOST ; flags 2
	db NONE ; flags 3
	db MAX_ENERGY_BOOST_IS_NOT_LIMITED
	db ATK_ANIM_HYDRO_PUMP ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx CrushingWaveName ; name
	tx CrushingWaveDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SwampertExCrushingWaveEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 40
	db ATK_ANIM_WATER_JETS ; animation

	db 3 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx MudFishName ; category
	db 9 ; Pokedex number (Hoenn)
	db 0
	db 75 ; level
	db 4, 11 ; length
	dw 181 * 10 ; weight
	tx SwampertDescription ; description
	db 0 ; AI info

SceptileExCard:
	db TYPE_PKMN_GRASS ; type
	gfx SceptileExCardGfx ; gfx
	tx SceptileexName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw SCEPTILE_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx GrovyleName ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx GreenHealName ; name
	tx GreenHealDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SceptileExGreenHealEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_HEAL ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx PoisonRingName ; name
	tx PoisonRingDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw SceptileExPoisonRingEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIP ; animation

	db 2 ; retreat cost
	db WR_GRASS | WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx WoodGeckoName ; category
	db 3 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_SCEPTILE_EX ; extra attacks
	db 75 ; level
	db 5, 7 ; length
	dw 115 * 10 ; weight
	tx SceptileLv64Description ; description
	db 0 ; AI info

SuicuneExCard:
	db TYPE_PKMN_WATER ; type
	gfx SuicuneExCardGfx ; gfx
	tx SuicuneexName ; name
	db STAR ; rarity
	db PROMOTIONAL | NONE ; sets
	dw SUICUNE_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx EnergyFlipName ; name
	tx EnergyFlipDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SuicuneExEnergyFlipEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_WATER_GUN ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx ReverseStreamName ; name
	tx ReverseStreamDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw SuicuneExReverseStreamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx AuroraName ; category
	db 245 ; Pokedex number (National)
	db 0
	db 50 ; level
	db 6, 7 ; length
	dw 412 * 10 ; weight
	tx SuicuneexDescription ; description
	db 0 ; AI info

RayquazaExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx RayquazaExCardGfx ; gfx
	tx RayquazaexName ; name
	db STAR ; rarity
	db PROMOTIONAL | NONE ; sets
	dw RAYQUAZA_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SpiralGrowthName ; name
	tx SpiralGrowthDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw RayquazaExSpiralGrowthEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIRE, 1, LIGHTNING, 1 ; energies
	tx DragonBurstName ; name
	tx DragonBurstDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_X ; category
	dw RayquazaExDragonBurstEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_DRAGON_RAGE ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_FIGHTING | WR_WATER ; resistance
	tx SkyHighName ; category
	db 200 ; Pokedex number (Hoenn)
	db 0
	db 50 ; level
	db 23, 0 ; length
	dw 455 * 10 ; weight
	tx RayquazaexDescription ; description
	db 0 ; AI info

MagnemiteCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MagnemiteCardGfx ; gfx
	tx MagnemiteName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw MAGNEMITE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx RandomSparkName ; name
	tx RandomSparkDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw RandomSparkEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERSHOCK ; animation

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
	db WR_METAL ; resistance
	tx MagnetName ; category
	db 82 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 0 ; length
	dw 13 * 10 ; weight
	tx MagnemiteDescription ; description
	db HAS_EVOLUTION ; AI info

MagnetonCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MagnetonCardGfx ; gfx
	tx MagnetonName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw MAGNETON
	db 70 ; hp
	db STAGE1 ; stage
	tx MagnemiteName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx MagneticFieldName ; name
	tx MagneticFieldDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw MagnetonMagneticFieldEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx MagneticForceName ; name
	tx MagneticForceDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw MagnetonMagneticForceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx MagnetName ; category
	db 83 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 3, 3 ; length
	dw 132 * 10 ; weight
	tx MagnetonDescription ; description
	db 0 ; AI info

OddishLv12Card:
	db TYPE_PKMN_GRASS ; type
	gfx OddishLv12CardGfx ; gfx
	tx OddishName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw ODDISH_LV12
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
	tx WeedName ; category
	db 43 ; Pokedex number
	db 0
	db 12 ; level
	db 1, 8 ; length
	dw 12 * 10 ; weight
	tx OddishDescription ; description
	db HAS_EVOLUTION ; AI info

BellossomCard:
	db TYPE_PKMN_GRASS ; type
	gfx BellossomCardGfx ; gfx
	tx BellossomName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw BELLOSSOM
	db 100 ; hp
	db STAGE2 ; stage
	tx GloomName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx HealDanceName ; name
	tx HealDanceDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw BellossomHealDanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx MiraclePowderName ; name
	tx MiraclePowderDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw BellossomMiraclePowderEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POWDER_EFFECT_CHANCE ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx FlowerName ; category
	db 91 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_BELLOSSOM ; extra attacks
	db 42 ; level
	db 1, 4 ; length
	dw 13 * 10 ; weight
	tx BellossomDescription ; description
	db 0 ; AI info

TeamAquasElectrikeCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx TeamAquasElectrikeCardGfx ; gfx
	tx TeamAquasElectrikeName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_ELECTRIKE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx RandomSparkName ; name
	tx RandomSparkDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw RandomSparkEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx PlasmaName ; name
	tx AquaPlasmaDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectabuzzPlasmaEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightningName ; category
	db 78 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 0 ; length
	dw 34 * 10 ; weight
	tx ElectrikeLv13Description ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

TeamAquasManectricCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx TeamAquasManectricCardGfx ; gfx
	tx TeamAquasManectricName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_MANECTRIC
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamAquasElectrikeName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PowerShiftName ; name
	tx PowerShiftDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw AquaManectricPowerShiftEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx ThundersparkName ; name
	tx ThundersparkDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaManectricThundersparkEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDER_WAVE ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx DischargeName ; category
	db 79 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 4, 11 ; length
	dw 89 * 10 ; weight
	tx ManectricLv28Description ; description
	db 0 ; AI info

TeamMagmasGroudonCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasGroudonCardGfx ; gfx
	tx TeamMagmasGroudonName ; name
	db STAR ; rarity
	db PROMOTIONAL | NONE ; sets
	dw TEAM_MAGMAS_GROUDON
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PowerSaverName ; name
	tx PowerSaverDescription ; description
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
	tx LinearAttackName ; name
	tx WaterArrowDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SeakingWaterArrowEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_BEAM ; animation

	db 3 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx ContinentName ; category
	db 199 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_TEAM_MAGMAS_GROUDON ; extra attacks
	db 50 ; level
	db 11, 6 ; length
	dw 2094 * 10 ; weight
	tx TeamMagmasGroudonDescription ; description
	db 0 ; AI info

TeamMagmasZangooseCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx TeamMagmasZangooseCardGfx ; gfx
	tx TeamMagmasZangooseName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_ZANGOOSE
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CallforFamilyName ; name
	tx MagmaCallForFamilyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw MagmaZangooseCallForFamilyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx TeamPlayName ; name
	tx TeamPlayDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw MagmaZangooseTeamPlayEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx CatFerretName ; category
	db 123 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 4, 3 ; length
	dw 89 * 10 ; weight
	tx ZangooseDescription ; description
	db 0 ; AI info

TeamMagmasBaltoyCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx TeamMagmasBaltoyCardGfx ; gfx
	tx TeamMagmasBaltoyName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_BALTOY
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PsymistName ; name
	tx PsymistDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaBaltoyPsymistEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx PainAmplifierName ; name
	tx PainAmplifierDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaBaltoyPainAmplifierEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ClayDollName ; category
	db 131 ; Pokedex number (Hoenn)
	db 0
	db 19 ; level
	db 1, 8 ; length
	dw 47 * 10 ; weight
	tx BaltoyDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasClaydolCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx TeamMagmasClaydolCardGfx ; gfx
	tx TeamMagmasClaydolName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_CLAYDOL
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamMagmasBaltoyName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx MagmaSwitchName ; name
	tx MagmaSwitchDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw MagmaClaydolMagmaSwitchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx DarkHandName ; name
	tx DarkHandDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaClaydolDarkHandEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ClayDollName ; category
	db 132 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 4, 11 ; length
	dw 238 * 10 ; weight
	tx TeamMagmasClaydolDescription ; description
	db 0 ; AI info

TeamMagmasNumelCard:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasNumelCardGfx ; gfx
	tx TeamMagmasNumelName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_NUMEL
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CollectName ; name
	tx FetchDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw KangaskhanFetchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx CombustionName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx NumbName ; category
	db 101 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 2, 4 ; length
	dw 53 * 10 ; weight
	tx NumelDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasCameruptCard:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasCameruptCardGfx ; gfx
	tx TeamMagmasCameruptName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_CAMERUPT
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamMagmasNumelName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx OverheatName ; name
	tx OverheatDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw MagmaCameruptOverheatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx FlameBallName ; name
	tx FlameBallDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaCameruptFlameBallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx EruptionName ; category
	db 102 ; Pokedex number (Hoenn)
	db 0
	db 37 ; level
	db 6, 3 ; length
	dw 485 * 10 ; weight
	tx CameruptDescription ; description
	db 0 ; AI info

MaxieCard:
	db TYPE_TRAINER ; type
	gfx MaxieCardGfx ; gfx
	tx MaxieName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw MAXIE
	dw MaxieEffectCommands ; effect commands
	tx MaxieDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

TeamMagmaBallCard:
	db TYPE_TRAINER ; type
	gfx TeamMagmaBallCardGfx ; gfx
	tx TeamMagmaBallName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMA_BALL
	dw TeamMagmaBallEffectCommands ; effect commands
	tx TeamMagmaBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

TeamMagmaConspiratorCard:
	db TYPE_TRAINER ; type
	gfx TeamMagmaConspiratorCardGfx ; gfx
	tx TeamMagmaConspiratorName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMA_CONSPIRATOR
	dw TeamMagmaConspiratorEffectCommands ; effect commands
	tx TeamMagmaConspiratorDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

MagmaEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx MagmaEnergyCardGfx ; gfx
	tx MagmaEnergyName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw MAGMA_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx MagmaEnergyDescription ; description
	dw NONE ; description (cont)

MagnetonLv32Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MagnetonLv32CardGfx ; gfx
	tx MagnetonName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw MAGNETON_LV32
	db 80 ; hp
	db STAGE1 ; stage
	tx MagnemiteName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx RamName ; name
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
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx TripleSmashName ; name
	tx TripleSmashDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw MagnetonTripleSmashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx MagnetName ; category
	db 83 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 3, 3 ; length
	dw 132 * 10 ; weight
	tx MagnetonDescription ; description
	db 0 ; AI info

GrimerCard:
	db TYPE_PKMN_GRASS ; type
	gfx GrimerCardGfx ; gfx
	tx GrimerName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw GRIMER
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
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

	; attack 2
	energy GRASS, 1 ; energies
	tx PoisonSpurtName ; name
	tx PoisonSpurtDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw GrimerPoisonSpurtEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_SPIT_POISON ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx SludgeName ; category
	db 106 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 11 ; length
	dw 66 * 10 ; weight
	tx GrimerDescription ; description
	db HAS_EVOLUTION ; AI info

MukExCard:
	db TYPE_PKMN_GRASS ; type
	gfx MukExCardGfx ; gfx
	tx MukexName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw MUK_EX
	db 100 ; hp
	db STAGE1 ; stage
	tx GrimerName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ToxicGasName ; name
	tx ToxicGasDescription ; description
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
	energy GRASS, 1 ; energies
	tx PoisonBreathName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovylePoisonBreathEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_POWDER ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx SludgeName ; category
	db 107 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_MUK_EX ; extra attacks
	db 50 ; level
	db 3, 11 ; length
	dw 66 * 10 ; weight
	tx MukexDescription ; description
	db 0 ; AI info

ShuppetLv15Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx ShuppetLv15CardGfx ; gfx
	tx ShuppetName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw SHUPPET_LV15
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HypnosisName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExeggcuteHypnosisEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYPNOSIS ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
	tx NightAttackName ; name
	tx NightAttackDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ShuppetNightAttackEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_DARKNESS ; weakness
	db WR_FIGHTING ; resistance
	tx PuppetName ; category
	db 146 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 2, 0 ; length
	dw 5 * 10 ; weight
	tx ShuppetDescription ; description
	db HAS_EVOLUTION ; AI info

ShuppetLv12Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx ShuppetLv12CardGfx ; gfx
	tx ShuppetName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw SHUPPET_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx ShadowCrushName ; name
	tx ShadowCrushDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ShuppetShadowCrushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_MIND ; animation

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
	db WR_DARKNESS ; weakness
	db WR_FIGHTING ; resistance
	tx PuppetName ; category
	db 146 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 5 * 10 ; weight
	tx ShuppetDescription ; description
	db HAS_EVOLUTION ; AI info

BanetteCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx BanetteCardGfx ; gfx
	tx BanetteName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw BANETTE
	db 70 ; hp
	db STAGE1 ; stage
	tx ShuppetName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx ShadowStealName ; name
	tx ShadowStealDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw BanetteShadowStealEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_MIND ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx DarknessChantName ; name
	tx DarknessChantDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw BanetteDarknessChantEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_DARKNESS ; weakness
	db WR_FIGHTING ; resistance
	tx MarionetteName ; category
	db 147 ; Pokedex number (Hoenn)
	db 0
	db 37 ; level
	db 3, 7 ; length
	dw 28 * 10 ; weight
	tx BanetteDescription ; description
	db 0 ; AI info

ZubatCard:
	db TYPE_PKMN_GRASS ; type
	gfx ZubatCardGfx ; gfx
	tx ZubatName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw ZUBAT
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx QuickTurnName ; name
	tx Flip2CoinsX10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw SneaselExDoubleScratchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx SurpriseName ; name
	tx ZubatsSurpriseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw LombreSurpriseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BatName ; category
	db 63 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 7 ; length
	dw 17 * 10 ; weight
	tx ZubatDescription ; description
	db HAS_EVOLUTION ; AI info

GolbatCard:
	db TYPE_PKMN_GRASS ; type
	gfx GolbatCardGfx ; gfx
	tx GolbatName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw GOLBAT
	db 70 ; hp
	db STAGE1 ; stage
	tx ZubatName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SupersonicName ; name
	tx InflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WeezingConfusionGasEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx SharpFangName ; name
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
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BatName ; category
	db 64 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 5, 3 ; length
	dw 121 * 10 ; weight
	tx GolbatDescription ; description
	db HAS_EVOLUTION ; AI info

CrobatCard:
	db TYPE_PKMN_GRASS ; type
	gfx CrobatCardGfx ; gfx
	tx CrobatName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw CROBAT
	db 90 ; hp
	db STAGE2 ; stage
	tx GolbatName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FlutterTrickName ; name
	tx FlutterTrickDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw CrobatFlutterTrickEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx TriplePoisonName ; name
	tx TriplePoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw CrobatTriplePoisonEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_POISON_FANG ; animation

	db 0 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx BatName ; category
	db 65 ; Pokedex number (Hoenn)
	db 0
	db 45 ; level
	db 5, 11 ; length
	dw 165 * 10 ; weight
	tx CrobatDescription ; description
	db 0 ; AI info

WhismurCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx WhismurCardGfx ; gfx
	tx WhismurName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw WHISMUR
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx WailName ; name
	tx WailDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw WhismurWailEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CRY ; animation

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
	tx WhisperName ; category
	db 45 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 2, 0 ; length
	dw 36 * 10 ; weight
	tx WhismurDescription ; description
	db HAS_EVOLUTION ; AI info

LoudredCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx LoudredCardGfx ; gfx
	tx LoudredName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw LOUDRED
	db 80 ; hp
	db STAGE1 ; stage
	tx WhismurName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx CrackingVoiceName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CRY ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx LightPunchName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	db 2 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BigVoiceName ; category
	db 46 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 3, 3 ; length
	dw 89 * 10 ; weight
	tx LoudredDescription ; description
	db HAS_EVOLUTION ; AI info

ExploudCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx ExploudCardGfx ; gfx
	tx ExploudName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw EXPLOUD
	db 120 ; hp
	db STAGE2 ; stage
	tx LoudredName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx BreakingSoundName ; name
	tx BreakingSoundDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExploudBreakingSoundEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_CRY ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx BassControlName ; name
	tx BassControlDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ExploudBassControlEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 30
	db ATK_ANIM_SONICBOOM ; animation

	db 2 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx LoudNoiseName ; category
	db 47 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_EXPLOUD ; extra attacks
	db 46 ; level
	db 4, 11 ; length
	dw 185 * 10 ; weight
	tx ExploudDescription ; description
	db 0 ; AI info

MedititeLv11Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx MedititeLv11CardGfx ; gfx
	tx MedititeName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw MEDITITE_LV11
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DoubleChopName ; name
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
	energy PSYCHIC, 1 ; energies
	tx CalmMindName ; name
	tx CalmMindDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw MedititeCalmMindEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_RECOVER ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx MeditateName ; category
	db 76 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx MedititeDescription ; description
	db HAS_EVOLUTION ; AI info

MedititeLv13Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx MedititeLv13CardGfx ; gfx
	tx MedititeName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw MEDITITE_LV13
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx JabName ; name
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
	energy COLORLESS, 2 ; energies
	tx SteadyPunchName ; name
	tx FlipPlus10Description ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw NuzleafSteadyPunchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx MeditateName ; category
	db 76 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx MedititeDescription ; description
	db HAS_EVOLUTION ; AI info

MedichamLv32Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx MedichamLv32CardGfx ; gfx
	tx MedichamName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw MEDICHAM_LV32
	db 80 ; hp
	db STAGE1 ; stage
	tx MedititeName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SteadyPunchName ; name
	tx FlipPlus10Description ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw NuzleafSteadyPunchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx PowerHealName ; name
	tx PowerHealDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw MedichamPowerHealEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx MeditateName ; category
	db 77 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 4, 3 ; length
	dw 69 * 10 ; weight
	tx MedichamDescription ; description
	db 0 ; AI info

MedichamLv38Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx MedichamLv38CardGfx ; gfx
	tx MedichamName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw MEDICHAM_LV38
	db 80 ; hp
	db STAGE1 ; stage
	tx MedititeName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx MeditateName ; name
	tx MeditateDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw MedichamMeditateEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx ChakraPointsName ; name
	tx ChakraPointsDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw MedichamChakraPointsEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STRETCH_KICK ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx MeditateName ; category
	db 77 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 4, 3 ; length
	dw 69 * 10 ; weight
	tx MedichamDescription ; description
	db 0 ; AI info

ChinchouLv12Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ChinchouLv12CardGfx ; gfx
	tx ChinchouName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw CHINCHOU_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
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

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx SparkName ; name
	tx ChinchousSparkDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ManectricGigashockEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx AnglerName ; category
	db 181 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 8 ; length
	dw 26 * 10 ; weight
	tx ChinchouDescription ; description
	db HAS_EVOLUTION ; AI info

ChinchouLv14Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ChinchouLv14CardGfx ; gfx
	tx ChinchouName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw CHINCHOU_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx RandomSparkName ; name
	tx RandomSparkDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw RandomSparkEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx LightningBallName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx AnglerName ; category
	db 181 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 8 ; length
	dw 26 * 10 ; weight
	tx ChinchouDescription ; description
	db HAS_EVOLUTION ; AI info

LanturnCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx LanturnCardGfx ; gfx
	tx LanturnName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw LANTURN
	db 80 ; hp
	db STAGE1 ; stage
	tx ChinchouName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx EnergyGroundingName ; name
	tx EnergyGroundingDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw ZangoosePoisonResistanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx LightningStrikeName ; name
	tx LanturnsLightningStrikeDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw LanturnLightningStrikeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERBOLT ; animation

	db 2 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx LightName ; category
	db 182 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 3, 11 ; length
	dw 50 * 10 ; weight
	tx LanturnDescription ; description
	db 0 ; AI info

BeldumLv14Card:
	db TYPE_PKMN_METAL ; type
	gfx BeldumLv14CardGfx ; gfx
	tx BeldumName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw BELDUM_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx LevitateName ; name
	tx BeldumLevitateDescription ; description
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

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronBallName ; category
	db 190 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 0 ; length
	dw 210 * 10 ; weight
	tx BeldumDescription ; description
	db HAS_EVOLUTION ; AI info

BeldumLv11Card:
	db TYPE_PKMN_METAL ; type
	gfx BeldumLv11CardGfx ; gfx
	tx BeldumName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw BELDUM_LV11
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx MagneticCallName ; name
	tx MagneticCallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw BeldumMagneticCallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy METAL, 1, COLORLESS, 1 ; energies
	tx MetalChargeName ; name
	tx MetalChargeDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw BeldumMetalChargeEffectCommands ; effect commands
	db LOW_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronBallName ; category
	db 190 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 2, 0 ; length
	dw 210 * 10 ; weight
	tx BeldumDescription ; description
	db HAS_EVOLUTION ; AI info

MetangLv30Card:
	db TYPE_PKMN_METAL ; type
	gfx MetangLv30CardGfx ; gfx
	tx MetangName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw METANG_LV30
	db 80 ; hp
	db STAGE1 ; stage
	tx BeldumName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx MetalLoadName ; name
	tx MetalLoadDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw MetangMetalLoadEffectCommands ; effect commands
	db NONE ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy METAL, 1, COLORLESS, 1 ; energies
	tx MetalClawName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronClawName ; category
	db 191 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 3, 11 ; length
	dw 446 * 10 ; weight
	tx MetangDescription ; description
	db HAS_EVOLUTION ; AI info

MetangLv27Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx MetangLv27CardGfx ; gfx
	tx MetangName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw METANG_LV27
	db 80 ; hp
	db STAGE1 ; stage
	tx BeldumName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx PsyshockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx MetalBallName ; name
	tx MetalBallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MetangMetalBallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx IronClawName ; category
	db 191 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 3, 11 ; length
	dw 446 * 10 ; weight
	tx MetangDescription ; description
	db HAS_EVOLUTION ; AI info

MetagrossCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx MetagrossCardGfx ; gfx
	tx MetagrossName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw METAGROSS
	db 100 ; hp
	db STAGE2 ; stage
	tx MetangName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx MetalJunctureName ; name
	tx MetalJunctureDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw MetagrossMetalJunctureEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy PSYCHIC, 1, METAL, 1, COLORLESS, 1 ; energies
	tx SquaredAttackName ; name
	tx SquaredAttackDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_X ; category
	dw MetagrossSquaredAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_PSYCHIC ; resistance
	tx IronLegName ; category
	db 192 ; Pokedex number (Hoenn)
	db 0
	db 48 ; level
	db 5, 3 ; length
	dw 1213 * 10 ; weight
	tx MetagrossDescription ; description
	db 0 ; AI info

ClamperlCard:
	db TYPE_PKMN_WATER ; type
	gfx ClamperlCardGfx ; gfx
	tx ClamperlName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw CLAMPERL
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ExoskeletonName ; name
	tx ClamperlExoskeletonDescription ; description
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
	tx BubbleName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw MarshtompBubbleEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BUBBLES ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BivalveName ; category
	db 174 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 4 ; length
	dw 116 * 10 ; weight
	tx ClamperlDescription ; description
	db HAS_EVOLUTION ; AI info

GorebyssCard:
	db TYPE_PKMN_WATER ; type
	gfx GorebyssCardGfx ; gfx
	tx GorebyssName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw GOREBYSS
	db 70 ; hp
	db STAGE1 ; stage
	tx ClamperlName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx StunNeedleName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NEEDLES ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx MysticWaterName ; name
	tx MysticWaterDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw GorebyssMysticWaterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx SouthSeaName ; category
	db 176 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 5, 11 ; length
	dw 50 * 10 ; weight
	tx GorebyssDescription ; description
	db 0 ; AI info

FeebasCard:
	db TYPE_PKMN_WATER ; type
	gfx FeebasCardGfx ; gfx
	tx FeebasName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw FEEBAS
	db 30 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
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

	; attack 2
	energy WATER, 1 ; energies
	tx AscensionName ; name
	tx AscensionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw FeebasAscensionEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx FishName ; category
	db 140 ; Pokedex number (Hoenn)
	db 0
	db 6 ; level
	db 2, 0 ; length
	dw 16 * 10 ; weight
	tx FeebasDescription ; description
	db HAS_EVOLUTION ; AI info

MiloticCard:
	db TYPE_PKMN_WATER ; type
	gfx MiloticCardGfx ; gfx
	tx MiloticName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw MILOTIC
	db 100 ; hp
	db STAGE1 ; stage
	tx FeebasName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx HealingShowerName ; name
	tx HealingShowerDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw MiloticHealingShowerEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx WaveSplashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx TenderName ; category
	db 141 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_MILOTIC ; extra attacks
	db 41 ; level
	db 20, 4 ; length
	dw 357 * 10 ; weight
	tx MiloticDescription ; description
	db 0 ; AI info

SphealCard:
	db TYPE_PKMN_WATER ; type
	gfx SphealCardGfx ; gfx
	tx SphealName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw SPHEAL
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FreezingBreathName ; name
	tx FreezingBreathDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SphealFreezingBreathEffectCommands ; effect commands
	db INFLICT_SLEEP | INFLICT_PARALYSIS ; flags 1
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
	tx ClapName ; category
	db 171 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 7 ; length
	dw 87 * 10 ; weight
	tx SphealDescription ; description
	db HAS_EVOLUTION ; AI info

SealeoCard:
	db TYPE_PKMN_WATER ; type
	gfx SealeoCardGfx ; gfx
	tx SealeoName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw SEALEO
	db 70 ; hp
	db STAGE1 ; stage
	tx SphealName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx SuperIcyWindName ; name
	tx SuperIcyWindDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SealeoSuperIcyWindEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_BLIZZARD ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx SkullBashName ; name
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
	db WR_METAL ; weakness
	db NONE ; resistance
	tx BallRollName ; category
	db 172 ; Pokedex number (Hoenn)
	db 0
	db 29 ; level
	db 3, 7 ; length
	dw 193 * 10 ; weight
	tx SealeoDescription ; description
	db HAS_EVOLUTION ; AI info

WalreinCard:
	db TYPE_PKMN_WATER ; type
	gfx WalreinCardGfx ; gfx
	tx WalreinName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw WALREIN
	db 120 ; hp
	db STAGE2 ; stage
	tx SealeoName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx CrushDrawName ; name
	tx CrushDrawDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw WalreinCrushDrawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx SheerColdName ; name
	tx SheerColdDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw WalreinSheerColdEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BLIZZARD ; animation

	db 3 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx IceBreakName ; category
	db 173 ; Pokedex number (Hoenn)
	db 0
	db 44 ; level
	db 4, 7 ; length
	dw 332 * 10 ; weight
	tx WalreinDescription ; description
	db 0 ; AI info

VileplumeCard:
	db TYPE_PKMN_GRASS ; type
	gfx VileplumeCardGfx ; gfx
	tx VileplumeName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw VILEPLUME
	db 100 ; hp
	db STAGE2 ; stage
	tx GloomName ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx PoisonScentName ; name
	tx PoisonScentDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw VileplumePoisonScentEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_FOUL_ODOR ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx AddictivePollenName ; name
	tx AddictivePollenDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw VileplumeAddictivePollenEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PETAL_DANCE ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx FlowerName ; category
	db 90 ; Pokedex number (Hoenn)
	db 0
	db 43 ; level
	db 3, 11 ; length
	dw 41 * 10 ; weight
	tx VileplumeDescription ; description
	db 0 ; AI info

TeamAquasKyogreCard:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasKyogreCardGfx ; gfx
	tx TeamAquasKyogreName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_KYOGRE
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PowerSaverName ; name
	tx AquaPowerSaverDescription ; description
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
	tx AquaTripName ; name
	tx AquaTripDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaKyogreAquaTripEffectCommands ; effect commands
	db INFLICT_CONFUSION | INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	db 3 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx SeaBasinName ; category
	db 198 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_TEAM_AQUAS_KYOGRE ; extra attacks
	db 50 ; level
	db 14, 9 ; length
	dw 776 * 10 ; weight
	tx TeamAquasKyogreDescription ; description
	db 0 ; AI info

TeamAquasSeviperCard:
	db TYPE_PKMN_GRASS ; type
	gfx TeamAquasSeviperCardGfx ; gfx
	tx TeamAquasSeviperName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SEVIPER
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CallforFamilyName ; name
	tx AquaCallForFamilyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AquaSeviperCallForFamilyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx ThickPoisonName ; name
	tx ThickPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaSeviperThickPoisonEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_FANG ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx FangSnakeName ; category
	db 124 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 8, 10 ; length
	dw 116 * 10 ; weight
	tx SeviperDescription ; description
	db 0 ; AI info

TeamAquasElectrikeLv12Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx TeamAquasElectrikeLv12CardGfx ; gfx
	tx TeamAquasElectrikeName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_ELECTRIKE_LV12
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SelfChargeName ; name
	tx SelfChargeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AquaElectrikeSelfChargeEffectCommands ; effect commands
	db NONE ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_GLOW_EFFECT ; animation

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
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightningName ; category
	db 78 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 34 * 10 ; weight
	tx ElectrikeLv13Description ; description
	db HAS_EVOLUTION ; AI info

TeamAquasManectricLv32Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx TeamAquasManectricLv32CardGfx ; gfx
	tx TeamAquasManectricName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_MANECTRIC_LV32
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasElectrikeName ; pre-evo name

	; attack 1
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx AquaBeamName ; name
	tx AquaBeamDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaManectricAquaBeamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx ChaosCrushName ; name
	tx ChaosCrushDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaManectricChaosCrushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx DischargeName ; category
	db 79 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 4, 11 ; length
	dw 89 * 10 ; weight
	tx ManectricLv28Description ; description
	db 0 ; AI info

SentretCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SentretCardGfx ; gfx
	tx SentretName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw SENTRET
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SpyName ; name
	tx SpyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SentretSpyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx DoubleScratchName ; name
	tx Flip2CoinsX10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw SneaselExDoubleScratchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CAT_PUNCH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx ScoutName ; category
	db 161 ; Pokedex number (National)
	db 0
	db 10 ; level
	db 2, 7 ; length
	dw 13 * 10 ; weight
	tx SentretDescription ; description
	db HAS_EVOLUTION ; AI info

FurretCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx FurretCardGfx ; gfx
	tx FurretName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw FURRET
	db 70 ; hp
	db STAGE1 ; stage
	tx SentretName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ScavengerHuntName ; name
	tx ScavengerHuntDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw FurretScavengerHuntEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx SpinningAttackName ; name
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
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx LongBodyName ; category
	db 162 ; Pokedex number (National)
	db 0
	db 26 ; level
	db 5, 11 ; length
	dw 72 * 10 ; weight
	tx FurretDescription ; description
	db 0 ; AI info

DittoCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DittoCardGfx ; gfx
	tx DittoName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw DITTO
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PrismaticBodyName ; name
	tx PrismaticBodyDescription ; description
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
	tx CopyName ; name
	tx CopyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw DittoCopyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx TransformName ; category
	db 132 ; Pokedex number (National)
	db 0
	db 14 ; level
	db 1, 0 ; length
	dw 9 * 10 ; weight
	tx DittoDescription ; description
	db 0 ; AI info

TeamAquaConspiratorCard:
	db TYPE_TRAINER ; type
	gfx TeamAquaConspiratorCardGfx ; gfx
	tx TeamAquaConspiratorName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUA_CONSPIRATOR
	dw TeamAquaConspiratorEffectCommands ; effect commands
	tx TeamAquaConspiratorDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

DoubleRainbowEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx DoubleRainbowEnergyCardGfx ; gfx
	tx DoubleRainbowEnergyName ; name
	db STAR ; rarity
	db ENERGY | NONE ; sets
	dw DOUBLE_RAINBOW_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx DoubleRainbowEnergyDescription ; description
	dw NONE ; description (cont)

IslandCaveCard:
	db TYPE_TRAINER ; type
	gfx IslandCaveCardGfx ; gfx
	tx IslandCaveName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ISLAND_CAVE
	dw IslandCaveEffectCommands ; effect commands
	tx IslandCaveDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

JugglerCard:
	db TYPE_TRAINER ; type
	gfx JugglerCardGfx ; gfx
	tx JugglerName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw JUGGLER
	dw JugglerEffectCommands ; effect commands
	tx JugglerDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

MasterBallCard:
	db TYPE_TRAINER ; type
	gfx MasterBallCardGfx ; gfx
	tx MasterBallName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw MASTER_BALL
	dw MasterBallEffectCommands ; effect commands
	tx MasterBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

FastBallCard:
	db TYPE_TRAINER ; type
	gfx FastBallCardGfx ; gfx
	tx FastBallName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw FAST_BALL
	dw FastBallEffectCommands ; effect commands
	tx FastBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

RelicHunterCard:
	db TYPE_TRAINER ; type
	gfx RelicHunterCardGfx ; gfx
	tx RelicHunterName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw RELIC_HUNTER
	dw RelicHunterEffectCommands ; effect commands
	tx RelicHunterDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

ApricornMakerCard:
	db TYPE_TRAINER ; type
	gfx ApricornMakerCardGfx ; gfx
	tx ApricornMakerName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw APRICORN_MAKER
	dw ApricornMakerEffectCommands ; effect commands
	tx ApricornMakerDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

TravelingSalesmanCard:
	db TYPE_TRAINER ; type
	gfx TravelingSalesmanCardGfx ; gfx
	tx TravelingSalesmanName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw TRAVELING_SALESMAN
	dw TravelingSalesmanEffectCommands ; effect commands
	tx TravelingSalesmanDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

MysteryZoneCard:
	db TYPE_TRAINER ; type
	gfx MysteryZoneCardGfx ; gfx
	tx MysteryZoneName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw MYSTERY_ZONE
	dw MysteryZoneEffectCommands ; effect commands
	tx MysteryZoneDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

AncientRuinsCard:
	db TYPE_TRAINER ; type
	gfx AncientRuinsCardGfx ; gfx
	tx AncientRuinsName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANCIENT_RUINS
	dw AncientRuinsEffectCommands ; effect commands
	tx AncientRuinsDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

AncientTechnicalMachineRockCard:
	db TYPE_TRAINER ; type
	gfx AncientTechnicalMachineRockCardGfx ; gfx
	tx AncientTechnicalMachineRockName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANCIENT_TECHNICAL_MACHINE_ROCK
	dw AncientTechnicalMachineRockEffectCommands ; effect commands
	tx AncientTechnicalMachineRockDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TECHNICAL_MACHINE ; Trainer kind

SwabluCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SwabluCardGfx ; gfx
	tx SwabluName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SWABLU
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx LullabyName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw SkittyLullabyEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LULLABY ; animation

	; attack 2
	energy LIGHTNING, 1 ; energies
	tx StiflingFluffName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx CottonBirdName ; category
	db 161 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 4 ; length
	dw 3 * 10 ; weight
	tx SwabluDescription ; description
	db HAS_EVOLUTION ; AI info

AltariaCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx AltariaCardGfx ; gfx
	tx AltariaName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw ALTARIA
	db 80 ; hp
	db STAGE1 ; stage
	tx SwabluName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DragonDanceName ; name
	tx DragonDanceDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AltariaDragonDanceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1, LIGHTNING, 1 ; energies
	tx DragonSongName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw AltariaDragonSongEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LULLABY ; animation

	db 1 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_GRASS | WR_FIGHTING ; resistance
	tx HummingName ; category
	db 162 ; Pokedex number (Hoenn)
	db 0
	db 42 ; level
	db 3, 7 ; length
	dw 45 * 10 ; weight
	tx AltariaDescription ; description
	db 0 ; AI info

TrapinchLv14Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TrapinchLv14CardGfx ; gfx
	tx TrapinchName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw TRAPINCH_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DigName ; name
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
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx AntPitName ; category
	db 116 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 4 ; length
	dw 33 * 10 ; weight
	tx TrapinchDescription ; description
	db HAS_EVOLUTION ; AI info

VibravaLv38Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx VibravaLv38CardGfx ; gfx
	tx VibravaName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw VIBRAVA_LV38
	db 80 ; hp
	db STAGE1 ; stage
	tx TrapinchName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx QuickChargeName ; name
	tx QuickChargeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw VibravaQuickChargeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 1, LIGHTNING, 1 ; energies
	tx DragonSparkName ; name
	tx DragonSparkDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_PLUS ; category
	dw VibravaDragonSparkEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_THUNDERSTORM ; animation

	db 1 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_FIRE | WR_LIGHTNING ; resistance
	tx VibrationName ; category
	db 117 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 3, 7 ; length
	dw 34 * 10 ; weight
	tx VibravaDescription ; description
	db HAS_EVOLUTION ; AI info

VibravaLv35Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx VibravaLv35CardGfx ; gfx
	tx VibravaName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw VIBRAVA_LV35
	db 70 ; hp
	db STAGE1 ; stage
	tx TrapinchName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx LevitateName ; name
	tx VibravaLevitateDescription ; description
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
	tx RazorWingName ; name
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
	db NONE ; weakness
	db NONE ; resistance
	tx VibrationName ; category
	db 117 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 3, 7 ; length
	dw 34 * 10 ; weight
	tx VibravaDescription ; description
	db HAS_EVOLUTION ; AI info

FlygonLv57Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx FlygonLv57CardGfx ; gfx
	tx FlygonName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw FLYGON_LV57
	db 120 ; hp
	db STAGE2 ; stage
	tx VibravaName ; pre-evo name

	; attack 1
	energy GRASS, 1, LIGHTNING, 1 ; energies
	tx EnergyShowerName ; name
	tx EnergyShowerDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw FlygonEnergyShowerEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx RainbowBurnName ; name
	tx RainbowBurnDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw FlygonRainbowBurnEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_FIRE | WR_LIGHTNING ; resistance
	tx MysticName ; category
	db 118 ; Pokedex number (Hoenn)
	db 0
	db 57 ; level
	db 6, 7 ; length
	dw 181 * 10 ; weight
	tx FlygonDescription ; description
	db 0 ; AI info

FlygonLv52Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx FlygonLv52CardGfx ; gfx
	tx FlygonName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw FLYGON_LV52
	db 100 ; hp
	db STAGE2 ; stage
	tx VibravaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx SandGuardName ; name
	tx SandGuardDescription ; description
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
	energy GRASS, 1, LIGHTNING, 1, COLORLESS, 1 ; energies
	tx AirSlashName ; name
	tx AirSlashDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw FlygonAirSlashEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_SLASH ; animation

	db 2 ; retreat cost
	db NONE ; weakness
	db NONE ; resistance
	tx MysticName ; category
	db 118 ; Pokedex number (Hoenn)
	db 0
	db 52 ; level
	db 6, 7 ; length
	dw 181 * 10 ; weight
	tx FlygonDescription ; description
	db 0 ; AI info

BagonLv17Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx BagonLv17CardGfx ; gfx
	tx BagonName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw BAGON_LV17
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx ParalyzingGazeName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx CombustionName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	db 1 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_FIGHTING | WR_FIRE ; resistance
	tx RockHeadName ; category
	db 187 ; Pokedex number (Hoenn)
	db 0
	db 17 ; level
	db 2, 0 ; length
	dw 93 * 10 ; weight
	tx BagonDescription ; description
	db HAS_EVOLUTION ; AI info

BagonLv12Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx BagonLv12CardGfx ; gfx
	tx BagonName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw BAGON_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HeadbuttName ; name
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
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx FlareName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	db 1 ; retreat cost
	db NONE ; weakness
	db NONE ; resistance
	tx RockHeadName ; category
	db 187 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 93 * 10 ; weight
	tx BagonDescription ; description
	db HAS_EVOLUTION ; AI info

ShelgonLv38Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx ShelgonLv38CardGfx ; gfx
	tx ShelgonName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SHELGON_LV38
	db 80 ; hp
	db STAGE1 ; stage
	tx BagonName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ScrunchName ; name
	tx ShelgonScrunchDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ShelgonScrunchEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIRE, 1, WATER, 1, COLORLESS, 1 ; energies
	tx RollingAttackName ; name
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
	db WR_COLORLESS ; weakness
	db WR_FIGHTING | WR_FIRE ; resistance
	tx EnduranceName ; category
	db 188 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 3, 7 ; length
	dw 244 * 10 ; weight
	tx ShelgonDescription ; description
	db HAS_EVOLUTION ; AI info

ShelgonLv34Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx ShelgonLv34CardGfx ; gfx
	tx ShelgonName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SHELGON_LV34
	db 70 ; hp
	db STAGE1 ; stage
	tx BagonName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx EnergyGuardName ; name
	tx EnergyGuardDescription ; description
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
	tx RolloutName ; name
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
	db NONE ; weakness
	db NONE ; resistance
	tx EnduranceName ; category
	db 188 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 3, 7 ; length
	dw 244 * 10 ; weight
	tx ShelgonDescription ; description
	db HAS_EVOLUTION ; AI info

SalamenceLv60Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SalamenceLv60CardGfx ; gfx
	tx SalamenceName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SALAMENCE_LV60
	db 120 ; hp
	db STAGE2 ; stage
	tx ShelgonName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx DragonWindName ; name
	tx DragonWindDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SalamenceDragonWindEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx AgilityName ; name
	tx SalamenceAgilityDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw RaichuAgilityEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_FIGHTING | WR_FIRE ; resistance
	tx DragonName ; category
	db 189 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_SALAMENCE_LV60 ; extra attacks
	db 60 ; level
	db 4, 11 ; length
	dw 226 * 10 ; weight
	tx SalamenceDescription ; description
	db 0 ; AI info

SalamenceLv54Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SalamenceLv54CardGfx ; gfx
	tx SalamenceName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SALAMENCE_LV54
	db 100 ; hp
	db STAGE2 ; stage
	tx ShelgonName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx IntimidatingFangName ; name
	tx SalamenceIntimidatingFangDescription ; description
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
	energy FIRE, 1, WATER, 1, COLORLESS, 1 ; energies
	tx DragonFlameName ; name
	tx DragonFlameDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw SalamenceDragonFlameEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db NONE ; weakness
	db NONE ; resistance
	tx DragonName ; category
	db 189 ; Pokedex number (Hoenn)
	db 0
	db 54 ; level
	db 4, 11 ; length
	dw 226 * 10 ; weight
	tx SalamenceDescription ; description
	db 0 ; AI info

DratiniLv15Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx DratiniLv15CardGfx ; gfx
	tx DratiniName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw DRATINI_LV15
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx DragonDewName ; name
	tx DragonDewDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw DratiniDragonDewEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy LIGHTNING, 1 ; energies
	tx TailSlapName ; name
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
	db WR_COLORLESS ; weakness
	db WR_GRASS | WR_FIGHTING ; resistance
	tx DragonName ; category
	db 147 ; Pokedex number
	db 0
	db 15 ; level
	db 5, 11 ; length
	dw 7 * 10 ; weight
	tx DratiniDescription ; description
	db HAS_EVOLUTION ; AI info

DragonairCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DragonairCardGfx ; gfx
	tx DragonairName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw DRAGONAIR
	db 70 ; hp
	db STAGE1 ; stage
	tx DratiniName ; pre-evo name

	; attack 1
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx DazzleBlastName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw RaichuExDazzleBlastEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx HealingWaveName ; name
	tx HealingWaveDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw DragonairHealingWaveEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_WATER_JETS ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_GRASS | WR_FIGHTING ; resistance
	tx DragonName ; category
	db 148 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 13, 1 ; length
	dw 36 * 10 ; weight
	tx DragonairDescription ; description
	db HAS_EVOLUTION ; AI info

MagikarpCard:
	db TYPE_PKMN_WATER ; type
	gfx MagikarpCardGfx ; gfx
	tx MagikarpName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw MAGIKARP
	db 30 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx CallforFamilyName ; name
	tx MagikarpCallForFamilyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw MagikarpCallForFamilyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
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
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx FishName ; category
	db 52 ; Pokedex number (Hoenn)
	db 0
	db 8 ; level
	db 2, 11 ; length
	dw 22 * 10 ; weight
	tx MagikarpDescription ; description
	db HAS_EVOLUTION ; AI info

GyaradosCard:
	db TYPE_PKMN_WATER ; type
	gfx GyaradosCardGfx ; gfx
	tx GyaradosName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw GYARADOS
	db 100 ; hp
	db STAGE1 ; stage
	tx MagikarpName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx DragonCrushName ; name
	tx DragonCrushDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_PLUS ; category
	dw GyaradosDragonCrushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 4 ; energies
	tx AquaSonicName ; name
	tx AquaSonicDescription ; description
	dw NONE ; description (cont)
	db 80 ; damage
	db DAMAGE_NORMAL ; category
	dw HitmonchanExSkyUppercutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx AtrociousName ; category
	db 53 ; Pokedex number (Hoenn)
	db 0
	db 43 ; level
	db 21, 4 ; length
	dw 518 * 10 ; weight
	tx GyaradosDescription ; description
	db 0 ; AI info

HorseaLv14Card:
	db TYPE_PKMN_WATER ; type
	gfx HorseaLv14CardGfx ; gfx
	tx HorseaName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw HORSEA_LV14
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RetaliateName ; name
	tx HorseaRetaliateDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw AggronRetaliateEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy WATER, 1 ; energies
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

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DragonName ; category
	db 184 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 18 * 10 ; weight
	tx HorseaDescription ; description
	db HAS_EVOLUTION ; AI info

HorseaLv17Card:
	db TYPE_PKMN_WATER ; type
	gfx HorseaLv17CardGfx ; gfx
	tx HorseaName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw HORSEA_LV17
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ParalyzingGazeName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx WaveSplashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DragonName ; category
	db 184 ; Pokedex number (Hoenn)
	db 0
	db 17 ; level
	db 1, 4 ; length
	dw 18 * 10 ; weight
	tx HorseaDescription ; description
	db HAS_EVOLUTION ; AI info

SeadraLv35Card:
	db TYPE_PKMN_WATER ; type
	gfx SeadraLv35CardGfx ; gfx
	tx SeadraName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SEADRA_LV35
	db 70 ; hp
	db STAGE1 ; stage
	tx HorseaName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx EnergyCannonName ; name
	tx EnergyCannonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw LaprasExEnergyBallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx WaterArrowName ; name
	tx ChooseTarget30Description ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SeadraWaterArrowEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 30
	db ATK_ANIM_WATER_JETS ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DragonName ; category
	db 185 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 3, 11 ; length
	dw 55 * 10 ; weight
	tx SeadraDescription ; description
	db HAS_EVOLUTION ; AI info

SeadraLv32Card:
	db TYPE_PKMN_WATER ; type
	gfx SeadraLv32CardGfx ; gfx
	tx SeadraName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SEADRA_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx HorseaName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx AgilityName ; name
	tx SeadraAgilityDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw RaichuAgilityEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx WaterfallName ; name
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
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DragonName ; category
	db 185 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 3, 11 ; length
	dw 55 * 10 ; weight
	tx SeadraDescription ; description
	db HAS_EVOLUTION ; AI info

GeodudeLv15Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx GeodudeLv15CardGfx ; gfx
	tx GeodudeName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw GEODUDE_LV15
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx LightPunchName ; name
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
	energy FIGHTING, 1 ; energies
	tx PebbleThrowName ; name
	tx ChooseBenched10Description ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw GeodudePebbleThrowEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_STONE_BARRAGE ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx RockName ; category
	db 57 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 1, 4 ; length
	dw 44 * 10 ; weight
	tx GeodudeDescription ; description
	db HAS_EVOLUTION ; AI info

GeodudeLv12Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx GeodudeLv12CardGfx ; gfx
	tx GeodudeName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw GEODUDE_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx SteadyPunchName ; name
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
	db WR_WATER ; weakness
	db NONE ; resistance
	tx RockName ; category
	db 57 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 44 * 10 ; weight
	tx GeodudeDescription ; description
	db HAS_EVOLUTION ; AI info

GravelerLv33Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx GravelerLv33CardGfx ; gfx
	tx GravelerName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw GRAVELER_LV33
	db 80 ; hp
	db STAGE1 ; stage
	tx GeodudeName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx GrindName ; name
	tx GrindDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw GravelerGrindEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 2 ; energies
	tx BigExplosionName ; name
	tx BigExplosionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw GravelerBigExplosionEffectCommands ; effect commands
	db HIGH_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 80
	db ATK_ANIM_BIG_SELFDESTRUCTION ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx RockName ; category
	db 58 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 3, 3 ; length
	dw 232 * 10 ; weight
	tx GravelerDescription ; description
	db HAS_EVOLUTION ; AI info

GravelerLv29Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx GravelerLv29CardGfx ; gfx
	tx GravelerName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw GRAVELER_LV29
	db 80 ; hp
	db STAGE1 ; stage
	tx GeodudeName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx MagnitudeName ; name
	tx LaironsMagnitudeDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw LaironMagnitudeEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_SELFDESTRUCT ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx RolloutName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx RockName ; category
	db 58 ; Pokedex number (Hoenn)
	db 0
	db 29 ; level
	db 3, 3 ; length
	dw 232 * 10 ; weight
	tx GravelerDescription ; description
	db HAS_EVOLUTION ; AI info

GolemCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx GolemCardGfx ; gfx
	tx GolemName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw GOLEM
	db 120 ; hp
	db STAGE2 ; stage
	tx GravelerName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx RockVengeanceName ; name
	tx RockVengeanceDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw VigorothRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STONE_BARRAGE ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 3 ; energies
	tx RockSlideName ; name
	tx RockSlideDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw GolemRockSlideEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_STONE_BARRAGE ; animation

	db 4 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx MegatonName ; category
	db 59 ; Pokedex number (Hoenn)
	db 0
	db 54 ; level
	db 4, 7 ; length
	dw 662 * 10 ; weight
	tx GolemDescription ; description
	db 0 ; AI info

MareepCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx MareepCardGfx ; gfx
	tx MareepName ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw MAREEP
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx JoltName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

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
	db WR_METAL ; resistance
	tx WoolName ; category
	db 179 ; Pokedex number (National)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 17 * 10 ; weight
	tx MareepDescription ; description
	db HAS_EVOLUTION ; AI info

FlaaffyCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx FlaaffyCardGfx ; gfx
	tx FlaaffyName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw FLAAFFY
	db 80 ; hp
	db STAGE1 ; stage
	tx MareepName ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx EnergyRecallName ; name
	tx EnergyRecallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw FlaaffyEnergyRecallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx LightningBallName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx WoolName ; category
	db 180 ; Pokedex number (National)
	db 0
	db 28 ; level
	db 2, 7 ; length
	dw 29 * 10 ; weight
	tx FlaaffyDescription ; description
	db HAS_EVOLUTION ; AI info

SlugmaCard:
	db TYPE_PKMN_FIRE ; type
	gfx SlugmaCardGfx ; gfx
	tx SlugmaName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw SLUGMA
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RamName ; name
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
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx LuringFlameName ; name
	tx LuringFlameDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SlugmaLuringFlameEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx LavaName ; category
	db 103 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 4 ; length
	dw 77 * 10 ; weight
	tx SlugmaDescription ; description
	db HAS_EVOLUTION ; AI info

JigglypuffLv13Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx JigglypuffLv13CardGfx ; gfx
	tx JigglypuffName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw JIGGLYPUFF_LV13
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DoubleslapName ; name
	tx Flip2CoinsX10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw SneaselExDoubleScratchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CAT_PUNCH ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RestName ; name
	tx JigglypuffRestDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw JigglypuffRestEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_RECOVER ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BalloonName ; category
	db 138 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 8 ; length
	dw 12 * 10 ; weight
	tx JigglypuffDescription ; description
	db HAS_EVOLUTION ; AI info

JigglypuffLv16Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx JigglypuffLv16CardGfx ; gfx
	tx JigglypuffName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw JIGGLYPUFF_LV16
	db 50 ; hp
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
	tx SleepySongName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw SkittyLullabyEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LULLABY ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BalloonName ; category
	db 138 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 1, 8 ; length
	dw 12 * 10 ; weight
	tx JigglypuffDescription ; description
	db HAS_EVOLUTION ; AI info

VulpixCard:
	db TYPE_PKMN_FIRE ; type
	gfx VulpixCardGfx ; gfx
	tx VulpixName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw VULPIX
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ScratchName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CAT_PUNCH ; animation

	; attack 2
	energy FIRE, 1 ; energies
	tx AscensionName ; name
	tx VulpixAscensionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw FeebasAscensionEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FoxName ; category
	db 153 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 22 * 10 ; weight
	tx VulpixDescription ; description
	db HAS_EVOLUTION ; AI info

NinetalesCard:
	db TYPE_PKMN_FIRE ; type
	gfx NinetalesCardGfx ; gfx
	tx NinetalesName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw NINETALES
	db 70 ; hp
	db STAGE1 ; stage
	tx VulpixName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx SafeguardName ; name
	tx NinetalesSafeguardDescription ; description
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
	tx QuickAttackName ; name
	tx Coin20Plus20Description ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw NinetalesQuickAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FoxName ; category
	db 154 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_NINETALES ; extra attacks
	db 35 ; level
	db 3, 7 ; length
	dw 44 * 10 ; weight
	tx NinetalesDescription ; description
	db 0 ; AI info

GroudonCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx GroudonCardGfx ; gfx
	tx GroudonName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw GROUDON
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx MudShotName ; name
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
	energy FIGHTING, 3, COLORLESS, 1 ; energies
	tx EarthquakeName ; name
	tx EarthquakeDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw DugtrioEarthquakeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 3 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx ContinentName ; category
	db 199 ; Pokedex number (Hoenn)
	db 0
	db 50 ; level
	db 11, 6 ; length
	dw 2094 * 10 ; weight
	tx TeamMagmasGroudonDescription ; description
	db 0 ; AI info

GolemExCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx GolemExCardGfx ; gfx
	tx GolemexName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw GOLEM_EX
	db 160 ; hp
	db STAGE2 ; stage
	tx GravelerName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx MagnitudeName ; name
	tx LaironsMagnitudeDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw LaironMagnitudeEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_SELFDESTRUCT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 3 ; energies
	tx DoubleEdgeName ; name
	tx GolemExDoubleEdgeDescription ; description
	dw NONE ; description (cont)
	db 120 ; damage
	db DAMAGE_NORMAL ; category
	dw GolemExDoubleEdgeEffectCommands ; effect commands
	db HIGH_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 50
	db ATK_ANIM_HIT_RECOIL ; animation

	db 5 ; retreat cost
	db WR_GRASS | WR_WATER ; weakness
	db NONE ; resistance
	tx MegatonName ; category
	db 59 ; Pokedex number (Hoenn)
	db 0
	db 62 ; level
	db 4, 7 ; length
	dw 662 * 10 ; weight
	tx GolemDescription ; description
	db 0 ; AI info

LatiasExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx LatiasExCardGfx ; gfx
	tx LatiasexName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw LATIAS_EX
	db 90 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HypnoblastName ; name
	tx MayInflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LatiasExHypnoblastEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy FIRE, 1, WATER, 1, COLORLESS, 1 ; energies
	tx MistBallName ; name
	tx MistBallDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw LatiasExMistBallEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_FIGHTING | WR_PSYCHIC ; resistance
	tx EonName ; category
	db 196 ; Pokedex number (Hoenn)
	db 0
	db 45 ; level
	db 4, 7 ; length
	dw 88 * 10 ; weight
	tx LatiasexDescription ; description
	db 0 ; AI info

LatiosExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx LatiosExCardGfx ; gfx
	tx LatiosexName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw LATIOS_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx EnergyStreamName ; name
	tx EnergyStreamDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LatiosExEnergyStreamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 1, LIGHTNING, 1, COLORLESS, 1 ; energies
	tx LusterPurgeName ; name
	tx LatiosexDiscard3Description ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw LatiosExLusterPurgeEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_THUNDERSTORM ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_GRASS | WR_FIGHTING ; resistance
	tx EonName ; category
	db 197 ; Pokedex number (Hoenn)
	db 0
	db 48 ; level
	db 6, 7 ; length
	dw 132 * 10 ; weight
	tx LatiosexDescription ; description
	db 0 ; AI info

MagcargoExCard:
	db TYPE_PKMN_FIRE ; type
	gfx MagcargoExCardGfx ; gfx
	tx MagcargoexName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw MAGCARGO_EX
	db 100 ; hp
	db STAGE1 ; stage
	tx SlugmaName ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx MeltingMountainName ; name
	tx MeltingMountainDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw MagcargoExMeltingMountainEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	; attack 2
	energy FIRE, 2, COLORLESS, 1 ; energies
	tx LavaFlowName ; name
	tx LavaFlowDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw MagcargoExLavaFlowEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_BIG_FLAME ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx LavaName ; category
	db 104 ; Pokedex number (Hoenn)
	db 0
	db 50 ; level
	db 2, 7 ; length
	dw 121 * 10 ; weight
	tx MagcargoexDescription ; description
	db 0 ; AI info

CradilyExCard:
	db TYPE_PKMN_GRASS ; type
	gfx CradilyExCardGfx ; gfx
	tx CradilyexName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw CRADILY_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx LileepName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PrimalVibesName ; name
	tx PrimalVibesDescription ; description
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
	tx EerieLightName ; name
	tx InflictConfusionExDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw LaprasExConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	db 2 ; retreat cost
	db WR_WATER | WR_FIRE ; weakness
	db NONE ; resistance
	tx BarnacleName ; category
	db 126 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_CRADILY_EX ; extra attacks
	db 60 ; level
	db 4, 11 ; length
	dw 133 * 10 ; weight
	tx CradilyDescription ; description
	db 0 ; AI info

EnteiExCard:
	db TYPE_PKMN_FIRE ; type
	gfx EnteiExCardGfx ; gfx
	tx EnteiexName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw ENTEI_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx SearingFlameName ; name
	tx MayInflictBurnDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EnteiExSearingFlameEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	; attack 2
	energy FIRE, 2, COLORLESS, 1 ; energies
	tx BrightFlameName ; name
	tx EnteiexDiscard2Description ; description
	dw NONE ; description (cont)
	db 90 ; damage
	db DAMAGE_NORMAL ; category
	dw EnteiExBrightFlameEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx VolcanoName ; category
	db 244 ; Pokedex number (National)
	db 0
	db 50 ; level
	db 6, 11 ; length
	dw 437 * 10 ; weight
	tx EnteiexDescription ; description
	db 0 ; AI info

RaikouExCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx RaikouExCardGfx ; gfx
	tx RaikouexName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw RAIKOU_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx DazzleBlastName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw RaichuExDazzleBlastEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx LightningTackleName ; name
	tx LightningTackleDescription ; description
	dw NONE ; description (cont)
	db 70 ; damage
	db DAMAGE_NORMAL ; category
	dw RaikouExLightningTackleEffectCommands ; effect commands
	db LOW_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_THUNDERBOLT ; animation

	db 2 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx ThunderName ; category
	db 243 ; Pokedex number (National)
	db 0
	db 50 ; level
	db 6, 3 ; length
	dw 392 * 10 ; weight
	tx RaikouexDescription ; description
	db 0 ; AI info

MetagrossExCard:
	db TYPE_PKMN_METAL ; type
	gfx MetagrossExCardGfx ; gfx
	tx MetagrossexName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw METAGROSS_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx MetangName ; pre-evo name

	; attack 1
	energy METAL, 1, COLORLESS, 1 ; energies
	tx MetalReversalName ; name
	tx MetalReversalDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw MetagrossExMetalReversalEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy METAL, 2, COLORLESS, 2 ; energies
	tx ExtraCometPunchName ; name
	tx ExtraCometPunchDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw MetagrossExExtraCometPunchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	db 4 ; retreat cost
	db WR_FIGHTING | WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronLegName ; category
	db 192 ; Pokedex number (Hoenn)
	db 0
	db 68 ; level
	db 5, 3 ; length
	dw 1213 * 10 ; weight
	tx MetagrossDescription ; description
	db 0 ; AI info

NinetalesExCard:
	db TYPE_PKMN_FIRE ; type
	gfx NinetalesExCardGfx ; gfx
	tx NinetalesexName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw NINETALES_EX
	db 90 ; hp
	db STAGE1 ; stage
	tx VulpixName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx IntenseGlareName ; name
	tx IntenseGlareDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NinetalesExIntenseGlareEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 3 ; energies
	tx FireBlastName ; name
	tx NinetalesExFireBlastDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw NinetalesExFireBlastEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx FoxName ; category
	db 154 ; Pokedex number (Hoenn)
	db 0
	db 48 ; level
	db 3, 7 ; length
	dw 44 * 10 ; weight
	tx NinetalesDescription ; description
	db 0 ; AI info

RegisteelExCard:
	db TYPE_PKMN_METAL ; type
	gfx RegisteelExCardGfx ; gfx
	tx RegisteelexName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw REGISTEEL_EX
	db 90 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ExoskeletonName ; name
	tx RegisteelExExoskeletonDescription ; description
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
	energy METAL, 2, COLORLESS, 1 ; energies
	tx SteelWaveName ; name
	tx SteelWaveDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw RegisteelExSteelWaveEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronName ; category
	db 195 ; Pokedex number (Hoenn)
	db 0
	db 45 ; level
	db 6, 3 ; length
	dw 452 * 10 ; weight
	tx RegisteelexDescription ; description
	db 0 ; AI info

WigglytuffExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx WigglytuffExCardGfx ; gfx
	tx WigglytuffexName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw WIGGLYTUFF_EX
	db 100 ; hp
	db STAGE1 ; stage
	tx JigglypuffName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx SleepySongName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw SkittyLullabyEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LULLABY ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx DotheWaveName ; name
	tx DoTheWaveDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw WigglytuffExDoTheWaveEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx BalloonName ; category
	db 139 ; Pokedex number (Hoenn)
	db 0
	db 46 ; level
	db 3, 3 ; length
	dw 26 * 10 ; weight
	tx WigglytuffexDescription ; description
	db 0 ; AI info

AmpharosExCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx AmpharosExCardGfx ; gfx
	tx AmpharosexName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw AMPHAROS_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx FlaaffyName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ConductivityName ; name
	tx ConductivityDescription ; description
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
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx GigavoltName ; name
	tx GigavoltDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw AmpharosExGigavoltEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERBOLT ; animation

	db 3 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightName ; category
	db 181 ; Pokedex number (National)
	db 0
	db 62 ; level
	db 4, 7 ; length
	dw 136 * 10 ; weight
	tx AmpharosexDescription ; description
	db 0 ; AI info

DragoniteExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DragoniteExCardGfx ; gfx
	tx DragoniteexName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw DRAGONITE_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx DragonairName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx CallforPowerName ; name
	tx CallForPowerDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw DragoniteExCallForPowerEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1, LIGHTNING, 1 ; energies
	tx DragonWaveName ; name
	tx DragonWaveDescription ; description
	dw NONE ; description (cont)
	db 70 ; damage
	db DAMAGE_NORMAL ; category
	dw DragoniteExDragonWaveEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_THUNDERSTORM ; animation

	db 2 ; retreat cost
	db WR_COLORLESS ; weakness
	db WR_GRASS | WR_FIGHTING ; resistance
	tx DragonName ; category
	db 149 ; Pokedex number (National)
	db EXTRA_ATTACKS_DRAGONITE_EX ; extra attacks
	db 64 ; level
	db 7, 3 ; length
	dw 463 * 10 ; weight
	tx DragoniteexDescription ; description
	db 0 ; AI info

KingdraExCard:
	db TYPE_PKMN_WATER ; type
	gfx KingdraExCardGfx ; gfx
	tx KingdraexName ; name
	db STAR ; rarity
	db SKY_PILLAR | NONE ; sets
	dw KINGDRA_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx SeadraName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx GeneticMemoryName ; name
	tx GeneticMemoryDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw KingdraExGeneticMemoryEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx HydrocannonName ; name
	tx KingdraExHydrocannonDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw KingdraExHydrocannonEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 3 ; retreat cost
	db WR_GRASS | WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DragonName ; category
	db 186 ; Pokedex number (Hoenn)
	db 0
	db 62 ; level
	db 5, 11 ; length
	dw 335 * 10 ; weight
	tx KingdraexDescription ; description
	db 0 ; AI info

GroudonExCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx GroudonExCardGfx ; gfx
	tx GroudonexName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw GROUDON_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx MarkofAntiquityName ; name
	tx GroudonExMarkOfAntiquityDescription ; description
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
	tx RockTumbleName ; name
	tx AquaSonicDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw HitmonchanExSkyUppercutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STONE_BARRAGE ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx ContinentName ; category
	db 199 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_GROUDON_EX ; extra attacks
	db 55 ; level
	db 11, 6 ; length
	dw 2094 * 10 ; weight
	tx TeamMagmasGroudonDescription ; description
	db 0 ; AI info

KyogreExCard:
	db TYPE_PKMN_WATER ; type
	gfx KyogreExCardGfx ; gfx
	tx KyogreexName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw KYOGRE_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx MarkofAntiquityName ; name
	tx KyogreExMarkOfAntiquityDescription ; description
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

	db 3 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx SeaBasinName ; category
	db 198 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_KYOGRE_EX ; extra attacks
	db 55 ; level
	db 14, 9 ; length
	dw 776 * 10 ; weight
	tx TeamAquasKyogreDescription ; description
	db 0 ; AI info

RegiceExCard:
	db TYPE_PKMN_WATER ; type
	gfx RegiceExCardGfx ; gfx
	tx RegiceexName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw REGICE_EX
	db 90 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx CrystalBodyName ; name
	tx CrystalBodyDescription ; description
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
	energy WATER, 2, COLORLESS, 1 ; energies
	tx FreezeLockName ; name
	tx FreezeLockDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw RegiceExFreezeLockEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BLIZZARD ; animation

	db 2 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx IcebergName ; category
	db 194 ; Pokedex number (Hoenn)
	db 0
	db 45 ; level
	db 5, 11 ; length
	dw 386 * 10 ; weight
	tx RegiceexDescription ; description
	db 0 ; AI info

RegirockExCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx RegirockExCardGfx ; gfx
	tx RegirockexName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw REGIROCK_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx HealingStoneName ; name
	tx HealingStoneDescription ; description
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
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx TonnageName ; name
	tx TonnageDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_PLUS ; category
	dw RegirockExTonnageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx RockPeakName ; category
	db 193 ; Pokedex number (Hoenn)
	db 0
	db 45 ; level
	db 5, 7 ; length
	dw 507 * 10 ; weight
	tx RegirockexDescription ; description
	db 0 ; AI info

VileplumeExCard:
	db TYPE_PKMN_GRASS ; type
	gfx VileplumeExCardGfx ; gfx
	tx VileplumeexName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw VILEPLUME_EX
	db 140 ; hp
	db STAGE2 ; stage
	tx GloomName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx BlockDustName ; name
	tx BlockDustDescription ; description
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
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx SpecialFormulaName ; name
	tx SpecialFormulaDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw VileplumeExSpecialFormulaEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FOUL_ODOR ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx FlowerName ; category
	db 90 ; Pokedex number (Hoenn)
	db 0
	db 56 ; level
	db 3, 11 ; length
	dw 41 * 10 ; weight
	tx VileplumeDescription ; description
	db 0 ; AI info

TeamAquasCrawdauntLv34Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasCrawdauntLv34CardGfx ; gfx
	tx TeamAquasCrawdauntName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CRAWDAUNT_LV34
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasCorphishName ; pre-evo name

	; attack 1
	energy WATER, 1, COLORLESS, 1 ; energies
	tx PoisonReactionName ; name
	tx PoisonReactionDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw AquaCrawdauntPoisonReactionEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx DoubleClawName ; name
	tx DoubleClawDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw AquaCrawdauntDoubleClawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RogueName ; category
	db 130 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx TeamAquasCrawdauntDescription ; description
	db 0 ; AI info

TeamAquasMightyenaLv32Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamAquasMightyenaLv32CardGfx ; gfx
	tx TeamAquasMightyenaName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_MIGHTYENA_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamAquasPoochyenaName ; pre-evo name

	; attack 1
	energy DARKNESS, 1, COLORLESS, 1 ; energies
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
	tx MysticFangName ; name
	tx MysticFangDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaMightyenaMysticFangEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 11 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 3, 3 ; length
	dw 82 * 10 ; weight
	tx MightyenaDescription ; description
	db 0 ; AI info

TeamAquasSealeoLv32Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasSealeoLv32CardGfx ; gfx
	tx TeamAquasSealeoName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SEALEO_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamAquasSphealName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx AquaTranceName ; name
	tx AquaTranceDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaTranceEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx SuperHypnoblastName ; name
	tx SuperHypnoblastDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw AquaSealeoSuperHypnoblastEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	db 1 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx BallRollName ; category
	db 172 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 3, 7 ; length
	dw 193 * 10 ; weight
	tx SealeoDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasSharpedoLv36Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasSharpedoLv36CardGfx ; gfx
	tx TeamAquasSharpedoName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SHARPEDO_LV36
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamAquasCarvanhaName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx SlowActingPoisonName ; name
	tx SlowActingPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw SlowActingPoisonEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx AquaSmashName ; name
	tx SharpedosAquaSmashDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw VolbeatPesterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BrutalName ; category
	db 98 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 5, 11 ; length
	dw 196 * 10 ; weight
	tx SharpedoDescription ; description
	db 0 ; AI info

TeamAquasCarvanhaLv19Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasCarvanhaLv19CardGfx ; gfx
	tx TeamAquasCarvanhaName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CARVANHA_LV19
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx DarkLiftName ; name
	tx DarkLiftDescription ; description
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
	tx SlowActingPoisonName ; name
	tx SlowActingPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw SlowActingPoisonEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx SavageName ; category
	db 97 ; Pokedex number (Hoenn)
	db 0
	db 19 ; level
	db 2, 7 ; length
	dw 46 * 10 ; weight
	tx CarvanhaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasCorphishLv18Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasCorphishLv18CardGfx ; gfx
	tx TeamAquasCorphishName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CORPHISH_LV18
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DoublePinchersName ; name
	tx Flip2CoinsX10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw SneaselExDoubleScratchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	; attack 2
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx DarkPoisonName ; name
	tx DarkPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaCorphishDarkPoisonEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_TOXIC ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RuffianName ; category
	db 129 ; Pokedex number (Hoenn)
	db 0
	db 18 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx TeamAquasCorphishDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasMightyenaLv38Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamAquasMightyenaLv38CardGfx ; gfx
	tx TeamAquasMightyenaName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_MIGHTYENA_LV38
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasPoochyenaName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx AquaCallName ; name
	tx AquaCallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AquaMightyenaAquaCallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx WaveSplashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 11 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 3, 3 ; length
	dw 82 * 10 ; weight
	tx MightyenaDescription ; description
	db 0 ; AI info

TeamAquasSealeoLv36Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasSealeoLv36CardGfx ; gfx
	tx TeamAquasSealeoName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SEALEO_LV36
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasSphealName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx AuroraBeamName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx KnockOverName ; name
	tx KnockOverDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaSealeoKnockOverEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx BallRollName ; category
	db 172 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 3, 7 ; length
	dw 193 * 10 ; weight
	tx SealeoDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasCarvanhaLv12Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasCarvanhaLv12CardGfx ; gfx
	tx TeamAquasCarvanhaName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CARVANHA_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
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

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx PoisonFangName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx SavageName ; category
	db 97 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 7 ; length
	dw 46 * 10 ; weight
	tx CarvanhaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasChinchouCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx TeamAquasChinchouCardGfx ; gfx
	tx TeamAquasChinchouName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CHINCHOU
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ConfuseRayName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw DuskullConfuseRayEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx WaveSplashName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx AnglerName ; category
	db 181 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 1, 8 ; length
	dw 26 * 10 ; weight
	tx ChinchouDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasCorphishLv12Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasCorphishLv12CardGfx ; gfx
	tx TeamAquasCorphishName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CORPHISH_LV12
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ToxicGripName ; name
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
	db NONE ; resistance
	tx RuffianName ; category
	db 129 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 25 * 10 ; weight
	tx TeamAquasCorphishDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasPoochyenaLv11Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamAquasPoochyenaLv11CardGfx ; gfx
	tx TeamAquasPoochyenaName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_POOCHYENA_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DoubleScratchName ; name
	tx Flip2CoinsX10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw SneaselExDoubleScratchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx TailSlapName ; name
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
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 10 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasPoochyenaLv15Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamAquasPoochyenaLv15CardGfx ; gfx
	tx TeamAquasPoochyenaName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_POOCHYENA_LV15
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
	energy WATER, 1, COLORLESS, 1 ; energies
	tx AquaCrushName ; name
	tx AquaCrushDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw KirliaRemovalBeamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 10 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasSphealLv10Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasSphealLv10CardGfx ; gfx
	tx TeamAquasSphealName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SPHEAL_LV10
	db 40 ; hp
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
	tx ClapName ; category
	db 171 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 2, 7 ; length
	dw 87 * 10 ; weight
	tx SphealDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasSphealLv16Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasSphealLv16CardGfx ; gfx
	tx TeamAquasSphealName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SPHEAL_LV16
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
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
	energy WATER, 1, COLORLESS, 1 ; energies
	tx AquaTranceName ; name
	tx AquaTranceDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaTranceEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 1 ; retreat cost
	db WR_METAL ; weakness
	db NONE ; resistance
	tx ClapName ; category
	db 171 ; Pokedex number (Hoenn)
	db 0
	db 16 ; level
	db 2, 7 ; length
	dw 87 * 10 ; weight
	tx SphealDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasLaironLv36Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasLaironLv36CardGfx ; gfx
	tx TeamMagmasLaironName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_LAIRON_LV36
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamMagmasAronName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx BodySlamName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx TackleName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 2 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx IronArmorName ; category
	db 71 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 2, 11 ; length
	dw 265 * 10 ; weight
	tx LaironDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasMightyenaLv32Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamMagmasMightyenaLv32CardGfx ; gfx
	tx TeamMagmasMightyenaName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_MIGHTYENA_LV32
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamMagmasPoochyenaName ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx OverrunName ; name
	tx ChooseBenched10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw DuskullDarkMindEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy DARKNESS, 1, COLORLESS, 2 ; energies
	tx BiteOffName ; name
	tx BiteOffDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaMightyenaBiteOffEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 11 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 3, 3 ; length
	dw 82 * 10 ; weight
	tx MightyenaDescription ; description
	db 0 ; AI info

TeamMagmasRhydonLv36Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasRhydonLv36CardGfx ; gfx
	tx TeamMagmasRhydonName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_RHYDON_LV36
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamMagmasRhyhornName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx SecondStrikeName ; name
	tx SecondStrike20Description ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaGroudonPulverizeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx LandCrushName ; name
	tx LandCrushDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaRhydonLandCrushEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx DrillName ; category
	db 170 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 6, 3 ; length
	dw 265 * 10 ; weight
	tx TeamMagmasRhydonDescription ; description
	db 0 ; AI info

TeamMagmasHoundoomLv34Card:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasHoundoomLv34CardGfx ; gfx
	tx TeamMagmasHoundoomName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_HOUNDOOM_LV34
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamMagmasHoundourName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx TargetScorchName ; name
	tx TargetScorchDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaHoundoomTargetScorchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx DamageBurnName ; name
	tx DamageBurnDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw DonphanRendEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx DarkName ; category
	db 229 ; Pokedex number (National)
	db 0
	db 34 ; level
	db 4, 7 ; length
	dw 77 * 10 ; weight
	tx TeamMagmasHoundoomDescription ; description
	db 0 ; AI info

TeamMagmasHoundourLv17Card:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasHoundourLv17CardGfx ; gfx
	tx TeamMagmasHoundourName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_HOUNDOUR_LV17
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx SingeName ; name
	tx MayInflictBurnDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NumelBurnOffEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	; attack 2
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx DarkShockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw EkansWrapEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_GAS ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx DarkName ; category
	db 228 ; Pokedex number (National)
	db 0
	db 17 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx TeamMagmasHoundourDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasLaironLv30Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasLaironLv30CardGfx ; gfx
	tx TeamMagmasLaironName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_LAIRON_LV30
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamMagmasAronName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx GnawName ; name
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
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx LandSonicName ; name
	tx LandSonicDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw ConfusedIfDamagedEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SELFDESTRUCT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx IronArmorName ; category
	db 71 ; Pokedex number (Hoenn)
	db 0
	db 30 ; level
	db 2, 11 ; length
	dw 265 * 10 ; weight
	tx LaironDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasRhyhornLv19Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasRhyhornLv19CardGfx ; gfx
	tx TeamMagmasRhyhornName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_RHYHORN_LV19
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DoubleDamageName ; name
	tx DoubleDamageDescription ; description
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
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx HornRushName ; name
	tx IfTailsNothingDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaRhyhornHornRushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx SpikesName ; category
	db 169 ; Pokedex number (Hoenn)
	db 0
	db 19 ; level
	db 3, 3 ; length
	dw 254 * 10 ; weight
	tx TeamMagmasRhyhornDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasAronLv13Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasAronLv13CardGfx ; gfx
	tx TeamMagmasAronName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_ARON_LV13
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx MudSlapName ; name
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
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx IronArmorName ; category
	db 70 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 4 ; length
	dw 132 * 10 ; weight
	tx AronDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasAronLv15Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasAronLv15CardGfx ; gfx
	tx TeamMagmasAronName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_ARON_LV15
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx DigUnderName ; name
	tx DigUnderDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaAronDigUnderEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_STONE_BARRAGE ; animation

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
	tx IronArmorName ; category
	db 70 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 1, 4 ; length
	dw 132 * 10 ; weight
	tx AronDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasHoundourLv13Card:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasHoundourLv13CardGfx ; gfx
	tx TeamMagmasHoundourName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_HOUNDOUR_LV13
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx CombustionName ; name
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
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx SuperSingeName ; name
	tx InflictBurnDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmarExSuperSingeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx DarkName ; category
	db 228 ; Pokedex number (National)
	db 0
	db 13 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx TeamMagmasHoundourDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasPoochyenaLv11Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamMagmasPoochyenaLv11CardGfx ; gfx
	tx TeamMagmasPoochyenaName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_POOCHYENA_LV11
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SnarlName ; name
	tx SnarlDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaPoochyenaSnarlEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CRY ; animation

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
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 10 ; Pokedex number (Hoenn)
	db 0
	db 11 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasPoochyenaLv15Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamMagmasPoochyenaLv15CardGfx ; gfx
	tx TeamMagmasPoochyenaName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_POOCHYENA_LV15
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DarknessCallName ; name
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
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx SharpFangName ; name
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
	tx BiteName ; category
	db 10 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamMagmasRhyhornLv14Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasRhyhornLv14CardGfx ; gfx
	tx TeamMagmasRhyhornName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_RHYHORN_LV14
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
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
	energy COLORLESS, 2 ; energies
	tx SecondStrikeName ; name
	tx SecondStrike10Description ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaGroudonPulverizeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx SpikesName ; category
	db 169 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 3, 3 ; length
	dw 254 * 10 ; weight
	tx TeamMagmasRhyhornDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasCacturneCard:
	db TYPE_PKMN_GRASS ; type
	gfx TeamAquasCacturneCardGfx ; gfx
	tx TeamAquasCacturneName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CACTURNE
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasCacneaName ; pre-evo name

	; attack 1
	energy DARKNESS, 1 ; energies
	tx DarkBindName ; name
	tx AquaCacturnesDarkBindDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw SableyeDarkBindEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_GAS ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx PoisonBarbName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx ScarecrowName ; category
	db 120 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 4, 3 ; length
	dw 171 * 10 ; weight
	tx CacturneDescription ; description
	db 0 ; AI info

TeamAquasCrawdauntLv40Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasCrawdauntLv40CardGfx ; gfx
	tx TeamAquasCrawdauntName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CRAWDAUNT_LV40
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasCorphishName ; pre-evo name

	; attack 1
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx AquaReverseName ; name
	tx AquaReverseDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaCrawdauntAquaReverseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLPOOL ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx DeepImpactName ; name
	tx LandSonicDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw ConfusedIfDamagedEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx RogueName ; category
	db 130 ; Pokedex number (Hoenn)
	db 0
	db 40 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx TeamAquasCrawdauntDescription ; description
	db 0 ; AI info

TeamAquasSharpedoLv42Card:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasSharpedoLv42CardGfx ; gfx
	tx TeamAquasSharpedoName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_SHARPEDO_LV42
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamAquasCarvanhaName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx RageName ; name
	tx AquaSharpedosRageDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw VigorothRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx AquaSlashName ; name
	tx AquaSlashDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw AquaSharpedoAquaSlashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BrutalName ; category
	db 98 ; Pokedex number (Hoenn)
	db 0
	db 42 ; level
	db 5, 11 ; length
	dw 196 * 10 ; weight
	tx SharpedoDescription ; description
	db 0 ; AI info

TeamAquasWalreinCard:
	db TYPE_PKMN_WATER ; type
	gfx TeamAquasWalreinCardGfx ; gfx
	tx TeamAquasWalreinName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_WALREIN
	db 120 ; hp
	db STAGE2 ; stage
	tx TeamAquasSealeoName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx PowerBlowName ; name
	tx PowerBlowDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw AquaWalreinPowerBlowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 2 ; energies
	tx HydroReverseName ; name
	tx HydroReverseDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw AquaWalreinHydroReverseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 2 ; retreat cost
	db WR_FIGHTING | WR_METAL ; weakness
	db NONE ; resistance
	tx IceBreakName ; category
	db 173 ; Pokedex number (Hoenn)
	db 0
	db 54 ; level
	db 4, 7 ; length
	dw 332 * 10 ; weight
	tx WalreinDescription ; description
	db 0 ; AI info

TeamMagmasAggronCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasAggronCardGfx ; gfx
	tx TeamMagmasAggronName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_AGGRON
	db 120 ; hp
	db STAGE2 ; stage
	tx TeamMagmasLaironName ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx CrushName ; name
	tx CrushDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_X ; category
	dw MagmaAggronCrushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 2 ; energies
	tx LandStreamName ; name
	tx LandStreamDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaAggronLandStreamEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SELFDESTRUCT ; animation

	db 2 ; retreat cost
	db WR_GRASS | WR_WATER ; weakness
	db NONE ; resistance
	tx IronArmorName ; category
	db 72 ; Pokedex number (Hoenn)
	db 0
	db 56 ; level
	db 6, 11 ; length
	dw 794 * 10 ; weight
	tx AggronDescription ; description
	db 0 ; AI info

TeamMagmasHoundoomLv40Card:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasHoundoomLv40CardGfx ; gfx
	tx TeamMagmasHoundoomName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_HOUNDOOM_LV40
	db 70 ; hp
	db STAGE1 ; stage
	tx TeamMagmasHoundourName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx RoastingHeatName ; name
	tx RoastingHeatDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw MagmaHoundoomRoastingHeatEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx MagmaSpurtName ; name
	tx MagmaSpurtDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_X ; category
	dw MagmaHoundoomMagmaSpurtEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx DarkName ; category
	db 229 ; Pokedex number (National)
	db 0
	db 40 ; level
	db 4, 7 ; length
	dw 77 * 10 ; weight
	tx TeamMagmasHoundoomDescription ; description
	db 0 ; AI info

TeamMagmasRhydonLv44Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasRhydonLv44CardGfx ; gfx
	tx TeamMagmasRhydonName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_RHYDON_LV44
	db 90 ; hp
	db STAGE1 ; stage
	tx TeamMagmasRhyhornName ; pre-evo name

	; attack 1
	energy DARKNESS, 1, COLORLESS, 1 ; energies
	tx MagmaJabName ; name
	tx AquaSonicDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw HitmonchanExSkyUppercutEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx ShootDownName ; name
	tx ShootDownDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaRhydonShootDownEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STONE_BARRAGE ; animation

	db 2 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx DrillName ; category
	db 170 ; Pokedex number (Hoenn)
	db 0
	db 44 ; level
	db 6, 3 ; length
	dw 265 * 10 ; weight
	tx TeamMagmasRhydonDescription ; description
	db 0 ; AI info

TeamMagmasTorkoalCard:
	db TYPE_PKMN_FIRE ; type
	gfx TeamMagmasTorkoalCardGfx ; gfx
	tx TeamMagmasTorkoalName ; name
	db STAR ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_TORKOAL
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
	tx MagmaBurnName ; name
	tx MagmaBurnDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaTorkoalMagmaBurnEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx HotAirName ; name
	tx HotAirDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaTorkoalHotAirEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx CoalName ; category
	db 105 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 1, 8 ; length
	dw 177 * 10 ; weight
	tx TeamMagmasTorkoalDescription ; description
	db 0 ; AI info

TeamAquasCacneaCard:
	db TYPE_PKMN_GRASS ; type
	gfx TeamAquasCacneaCardGfx ; gfx
	tx TeamAquasCacneaName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_CACNEA
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ParalyzingGazeName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MewPsyshockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx PinMissileName ; name
	tx PinMissileDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw AquaCacneaPinMissileEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx CactusName ; category
	db 119 ; Pokedex number (Hoenn)
	db 0
	db 17 ; level
	db 1, 4 ; length
	dw 113 * 10 ; weight
	tx CacneaDescription ; description
	db HAS_EVOLUTION ; AI info

TeamAquasLanturnCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx TeamAquasLanturnCardGfx ; gfx
	tx TeamAquasLanturnName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUAS_LANTURN
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamAquasChinchouName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx AuxiliaryLightName ; name
	tx AuxiliaryLightDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw AquaLanturnAuxiliaryLightEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx LightningBallName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERBOLT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightName ; category
	db 182 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 3, 11 ; length
	dw 50 * 10 ; weight
	tx LanturnDescription ; description
	db 0 ; AI info

TeamMagmasClaydolLv34Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx TeamMagmasClaydolLv34CardGfx ; gfx
	tx TeamMagmasClaydolName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_CLAYDOL_LV34
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamMagmasBaltoyName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx ClayCurseName ; name
	tx ClayCurseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaClaydolClayCurseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 1 ; energies
	tx ClayPulseName ; name
	tx ClayPulseDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmaClaydolClayPulseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SELFDESTRUCT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx ClayDollName ; category
	db 132 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 4, 11 ; length
	dw 238 * 10 ; weight
	tx TeamMagmasClaydolDescription ; description
	db 0 ; AI info

TeamMagmasMightyenaLv38Card:
	db TYPE_PKMN_DARKNESS ; type
	gfx TeamMagmasMightyenaLv38CardGfx ; gfx
	tx TeamMagmasMightyenaName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMAS_MIGHTYENA_LV38
	db 80 ; hp
	db STAGE1 ; stage
	tx TeamMagmasPoochyenaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx CallforHelpName ; name
	tx CallForHelpDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw MagmaMightyenaCallForHelpEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx LungeName ; name
	tx IfTailsNothingDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw CombuskenLungeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 11 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 3, 3 ; length
	dw 82 * 10 ; weight
	tx MightyenaDescription ; description
	db 0 ; AI info

TeamAquaSchemerCard:
	db TYPE_TRAINER ; type
	gfx TeamAquaSchemerCardGfx ; gfx
	tx TeamAquaSchemerName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUA_SCHEMER
	dw TeamAquaSchemerEffectCommands ; effect commands
	tx TeamAquaSchemerDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

TeamMagmaSchemerCard:
	db TYPE_TRAINER ; type
	gfx TeamMagmaSchemerCardGfx ; gfx
	tx TeamMagmaSchemerName ; name
	db CIRCLE ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMA_SCHEMER
	dw TeamMagmaSchemerEffectCommands ; effect commands
	tx TeamMagmaSchemerDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

ArchieCard:
	db TYPE_TRAINER ; type
	gfx ArchieCardGfx ; gfx
	tx ArchieName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw ARCHIE
	dw ArchieEffectCommands ; effect commands
	tx ArchieDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

TeamAquaBallCard:
	db TYPE_TRAINER ; type
	gfx TeamAquaBallCardGfx ; gfx
	tx TeamAquaBallName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUA_BALL
	dw TeamAquaBallEffectCommands ; effect commands
	tx TeamAquaBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

TeamAquaBeltCard:
	db TYPE_TRAINER ; type
	gfx TeamAquaBeltCardGfx ; gfx
	tx TeamAquaBeltName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUA_BELT
	dw TeamAquaBeltEffectCommands ; effect commands
	tx TeamAquaBeltDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

TeamAquaHideoutCard:
	db TYPE_TRAINER ; type
	gfx TeamAquaHideoutCardGfx ; gfx
	tx TeamAquaHideoutName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUA_HIDEOUT
	dw TeamAquaHideoutEffectCommands ; effect commands
	tx TeamAquaHideoutDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

TeamAquaTechnicalMachine01Card:
	db TYPE_TRAINER ; type
	gfx TeamAquaTechnicalMachine01CardGfx ; gfx
	tx TeamAquaTechnicalMachine01Name ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_AQUA_TECHNICAL_MACHINE_01
	dw TeamAquaTechnicalMachine01EffectCommands ; effect commands
	tx TeamAquaTechnicalMachine01Description ; description
	dw NONE ; description (cont)
	db TRAINER_TECHNICAL_MACHINE ; Trainer kind

TeamMagmaBeltCard:
	db TYPE_TRAINER ; type
	gfx TeamMagmaBeltCardGfx ; gfx
	tx TeamMagmaBeltName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMA_BELT
	dw TeamMagmaBeltEffectCommands ; effect commands
	tx TeamMagmaBeltDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

TeamMagmaHideoutCard:
	db TYPE_TRAINER ; type
	gfx TeamMagmaHideoutCardGfx ; gfx
	tx TeamMagmaHideoutName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMA_HIDEOUT
	dw TeamMagmaHideoutEffectCommands ; effect commands
	tx TeamMagmaHideoutDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

TeamMagmaTechnicalMachine01Card:
	db TYPE_TRAINER ; type
	gfx TeamMagmaTechnicalMachine01CardGfx ; gfx
	tx TeamMagmaTechnicalMachine01Name ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw TEAM_MAGMA_TECHNICAL_MACHINE_01
	dw TeamMagmaTechnicalMachine01EffectCommands ; effect commands
	tx TeamMagmaTechnicalMachine01Description ; description
	dw NONE ; description (cont)
	db TRAINER_TECHNICAL_MACHINE ; Trainer kind

AquaEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx AquaEnergyCardGfx ; gfx
	tx AquaEnergyName ; name
	db DIAMOND ; rarity
	db TEAMS_SET | NONE ; sets
	dw AQUA_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx AquaEnergyDescription ; description
	dw NONE ; description (cont)
