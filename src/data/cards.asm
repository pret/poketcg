; TODO: Make card data structures more compact and rearrange the fields for
; convenience once the meaning of all fields is figured out.

; address and bank of the data of a card, which can be in any bank
MACRO card_pointer
	dw \1
	db BANK(\1)
ENDM

CardPointers::
	table_width CARD_POINTER_SIZE
	dwb NULL, 0
	card_pointer GrassEnergyCard
	card_pointer FireEnergyCard
	card_pointer WaterEnergyCard
	card_pointer LightningEnergyCard
	card_pointer FightingEnergyCard
	card_pointer PsychicEnergyCard
	card_pointer MetalEnergyCard
	card_pointer DarknessEnergyCard
	card_pointer RainbowEnergyCard
	card_pointer MultiEnergyCard
	card_pointer BoostEnergyCard
	card_pointer WarpEnergyCard
	card_pointer MagmaEnergyCard
	card_pointer TreeckoCard
	card_pointer GrovyleCard
	card_pointer SceptileLv64Card
	card_pointer SceptileLv67Card
	card_pointer WurmpleCard
	card_pointer SilcoonCard
	card_pointer BeautiflyCard
	card_pointer SeedotCard
	card_pointer NuzleafCard
	card_pointer ShiftryCard
	card_pointer EkansCard
	card_pointer ArbokCard
	card_pointer GloomCard
	card_pointer ShroomishCard
	card_pointer BreloomCard
	card_pointer KoffingCard
	card_pointer WeezingCard
	card_pointer VolbeatCard
	card_pointer IllumiseCard
	card_pointer SeviperCard
	card_pointer TorchicCard
	card_pointer CombuskenCard
	card_pointer BlazikenCard
	card_pointer GrowlitheCard
	card_pointer ArcanineLv45Card
	card_pointer NumelCard
	card_pointer CameruptCard
	card_pointer FlareonLv28Card
	card_pointer MudkipCard
	card_pointer MarshtompCard
	card_pointer SwampertCard
	card_pointer PsyduckCard
	card_pointer GolduckCard
	card_pointer LotadCard
	card_pointer LombreCard
	card_pointer LudicoloCard
	card_pointer WingullCard
	card_pointer PelipperCard
	card_pointer WailmerCard
	card_pointer WailordCard
	card_pointer GoldeenCard
	card_pointer SeakingCard
	card_pointer VaporeonLv42Card
	card_pointer OmanyteCard
	card_pointer OmastarCard
	card_pointer PikachuLv12Card
	card_pointer ElectrikeLv13Card
	card_pointer ElectrikeLv15Card
	card_pointer ManectricLv28Card
	card_pointer ManectricLv35Card
	card_pointer ElectabuzzLv35Card
	card_pointer JolteonLv29Card
	card_pointer PhanpyCard
	card_pointer DonphanCard
	card_pointer MakuhitaCard
	card_pointer HariyamaCard
	card_pointer AronCard
	card_pointer LaironCard
	card_pointer AggronCard
	card_pointer OnixCard
	card_pointer KabutoCard
	card_pointer KabutopsExCard
	card_pointer AerodactylExCard
	card_pointer RaltsCard
	card_pointer KirliaCard
	card_pointer GardevoirCard
	card_pointer DuskullLv9Card
	card_pointer DuskullLv18Card
	card_pointer DusclopsCard
	card_pointer SlakothCard
	card_pointer VigorothCard
	card_pointer NosepassCard
	card_pointer SlakingCard
	card_pointer PoochyenaCard
	card_pointer MightyenaCard
	card_pointer ZigzagoonCard
	card_pointer LinooneCard
	card_pointer SkittyLv14Card
	card_pointer SkittyLv15Card
	card_pointer DelcattyCard
	card_pointer TaillowCard
	card_pointer SwellowCard
	card_pointer ZangooseCard
	card_pointer EeveeCard
	card_pointer DratiniCard
	card_pointer StevensAdviceCard
	card_pointer CopycatCard
	card_pointer TvReporterCard
	card_pointer MrBrineysCompassionCard
	card_pointer DesertShamanCard
	card_pointer MagneticStormCard
	card_pointer ElmsTrainingMethodCard
	card_pointer RareCandyCard
	card_pointer ClawFossilCard
	card_pointer MysteriousFossilCard
	card_pointer EnergyRestoreCard
	card_pointer LadyOutingCard
	card_pointer EnergySearchCard
	card_pointer EnergyRemoval2Card
	card_pointer WarpPointCard
	card_pointer SwitchCard
	card_pointer PokemonNurseCard
	card_pointer PokeBallCard
	card_pointer SuperScoopUpCard
	card_pointer OracleCard
	card_pointer PokenavCard
	card_pointer StrengthCharmCard
	card_pointer LumBerryCard
	card_pointer DualBallCard
	card_pointer PokemonReversalCard
	card_pointer WallysTrainingCard
	card_pointer PotionCard
	card_pointer EnergySwitchCard
	card_pointer DoubleFullHealCard
	card_pointer CrystalShardCard
	card_pointer UndergroundExpeditionCard
	card_pointer FriendBallCard
	card_pointer LanettesNetSearchCard
	card_pointer TownVolunteersCard
	card_pointer OranBerryCard
	card_pointer ProfessorBirchCard
	card_pointer DesertRuinsCard
	card_pointer ProfessorOaksResearchCard
	card_pointer ChanseyExCard
	card_pointer ElectabuzzExCard
	card_pointer HitmonchanExCard
	card_pointer LaprasExCard
	card_pointer MewtwoExCard
	card_pointer ScytherExCard
	card_pointer SneaselExCard
	card_pointer AggronExCard
	card_pointer GardevoirExCard
	card_pointer RaichuExCard
	card_pointer MagmarExCard
	card_pointer HighPressureSystemCard
	card_pointer LowPressureSystemCard
	card_pointer RootFossilCard
	card_pointer AnorithLv24Card
	card_pointer AnorithLv26Card
	card_pointer ArmaldoCard
	card_pointer LileepLv22Card
	card_pointer LileepLv24Card
	card_pointer CradilyCard
	card_pointer DustoxCard
	card_pointer HariyamaLv36Card
	card_pointer MightyenaLv32Card
	card_pointer BlazikenLv50Card
	card_pointer PelipperLv30Card
	card_pointer SharpedoCard
	card_pointer SwampertLv46Card
	card_pointer CascoonCard
	card_pointer CombuskenLv29Card
	card_pointer DelcattyLv31Card
	card_pointer GrovyleLv27Card
	card_pointer KirliaLv26Card
	card_pointer LaironLv34Card
	card_pointer MarshtompLv28Card
	card_pointer AronLv13Card
	card_pointer AronLv16Card
	card_pointer CarvanhaCard
	card_pointer ElectrikeLv12Card
	card_pointer MakuhitaLv14Card
	card_pointer MakuhitaLv16Card
	card_pointer MudkipLv12Card
	card_pointer PoochyenaLv10Card
	card_pointer PoochyenaLv14Card
	card_pointer RaltsLv11Card
	card_pointer RaltsLv14Card
	card_pointer SkittyLv12Card
	card_pointer TorchicLv12Card
	card_pointer TreeckoLv11Card
	card_pointer CacneaLv12Card
	card_pointer CacneaLv14Card
	card_pointer CacturneCard
	card_pointer CyndaquilCard
	card_pointer QuilavaCard
	card_pointer TyphlosionExCard
	card_pointer BaltoyCard
	card_pointer BreloomLv30Card
	card_pointer ShroomishLv12Card
	card_pointer SeedotLv10Card
	card_pointer NuzleafLv26Card
	card_pointer ShiftryLv45Card
	card_pointer LotadLv11Card
	card_pointer LombreLv24Card
	card_pointer NatuCard
	card_pointer XatuCard
	card_pointer SandshrewCard
	card_pointer SandslashCard
	card_pointer SpearowCard
	card_pointer FearowCard
	card_pointer TrapinchCard
	card_pointer WingullLv10Card
	card_pointer EspeonCard
	card_pointer UmbreonCard
	card_pointer SteelixCard
	card_pointer DelcattyLv34Card
	card_pointer KirliaLv30Card
	card_pointer LaironLv32Card
	card_pointer LinooneLv26Card
	card_pointer MurkrowCard
	card_pointer VigorothLv30Card
	card_pointer AronLv12Card
	card_pointer DunsparceCard
	card_pointer MarillCard
	card_pointer AzumarillCard
	card_pointer RaltsLv12Card
	card_pointer SkittyLv16Card
	card_pointer SlakothLv12Card
	card_pointer WailmerLv22Card
	card_pointer ZigzagoonLv11Card
	card_pointer WailordExCard
	card_pointer LunatoneCard
	card_pointer SolrockCard
	card_pointer MawileCard
	card_pointer SableyeCard
	card_pointer KecleonCard
	card_pointer WobbuffetCard
	card_pointer PichuCard
	card_pointer AzurillCard
	card_pointer ElekidCard
	card_pointer WynautCard
	card_pointer BlazikenExCard
	card_pointer SwampertExCard
	card_pointer SceptileExCard
	card_pointer SuicuneExCard
	card_pointer RayquazaExCard
	card_pointer MagnemiteCard
	card_pointer MagnetonCard
	card_pointer OddishLv12Card
	card_pointer BellossomCard
	card_pointer TeamAquasElectrikeCard
	card_pointer TeamAquasManectricCard
	card_pointer TeamMagmasGroudonCard
	card_pointer TeamMagmasZangooseCard
	card_pointer TeamMagmasBaltoyCard
	card_pointer TeamMagmasClaydolCard
	card_pointer TeamMagmasNumelCard
	card_pointer TeamMagmasCameruptCard
	card_pointer MaxieCard
	card_pointer TeamMagmaBallCard
	card_pointer TeamMagmaConspiratorCard
	card_pointer MagnetonLv32Card
	card_pointer GrimerCard
	card_pointer MukExCard
	card_pointer ShuppetLv15Card
	card_pointer ShuppetLv12Card
	card_pointer BanetteCard
	card_pointer ZubatCard
	card_pointer GolbatCard
	card_pointer CrobatCard
	card_pointer WhismurCard
	card_pointer LoudredCard
	card_pointer ExploudCard
	card_pointer MedititeLv11Card
	card_pointer MedititeLv13Card
	card_pointer MedichamLv32Card
	card_pointer MedichamLv38Card
	card_pointer ChinchouLv12Card
	card_pointer ChinchouLv14Card
	card_pointer LanturnCard
	card_pointer BeldumLv14Card
	card_pointer BeldumLv11Card
	card_pointer MetangLv30Card
	card_pointer MetangLv27Card
	card_pointer MetagrossCard
	card_pointer ClamperlCard
	card_pointer GorebyssCard
	card_pointer FeebasCard
	card_pointer MiloticCard
	card_pointer SphealCard
	card_pointer SealeoCard
	card_pointer WalreinCard
	card_pointer VileplumeCard
	card_pointer TeamAquasKyogreCard
	card_pointer TeamAquasSeviperCard
	card_pointer TeamAquasElectrikeLv12Card
	card_pointer TeamAquasManectricLv32Card
	card_pointer SentretCard
	card_pointer FurretCard
	card_pointer DittoCard
	card_pointer TeamAquaConspiratorCard
	card_pointer DoubleRainbowEnergyCard
	card_pointer IslandCaveCard
	card_pointer JugglerCard
	card_pointer MasterBallCard
	card_pointer FastBallCard
	card_pointer RelicHunterCard
	card_pointer ApricornMakerCard
	card_pointer TravelingSalesmanCard
	card_pointer MysteryZoneCard
	card_pointer AncientRuinsCard
	card_pointer AncientTechnicalMachineRockCard
	card_pointer SwabluCard
	card_pointer AltariaCard
	card_pointer TrapinchLv14Card
	card_pointer VibravaLv38Card
	card_pointer VibravaLv35Card
	card_pointer FlygonLv57Card
	card_pointer FlygonLv52Card
	card_pointer BagonLv17Card
	card_pointer BagonLv12Card
	card_pointer ShelgonLv38Card
	card_pointer ShelgonLv34Card
	card_pointer SalamenceLv60Card
	card_pointer SalamenceLv54Card
	card_pointer DratiniLv15Card
	card_pointer DragonairCard
	card_pointer MagikarpCard
	card_pointer GyaradosCard
	card_pointer HorseaLv14Card
	card_pointer HorseaLv17Card
	card_pointer SeadraLv35Card
	card_pointer SeadraLv32Card
	card_pointer GeodudeLv15Card
	card_pointer GeodudeLv12Card
	card_pointer GravelerLv33Card
	card_pointer GravelerLv29Card
	card_pointer GolemCard
	card_pointer MareepCard
	card_pointer FlaaffyCard
	card_pointer SlugmaCard
	card_pointer JigglypuffLv13Card
	card_pointer JigglypuffLv16Card
	card_pointer VulpixCard
	card_pointer NinetalesCard
	card_pointer GroudonCard
	card_pointer GolemExCard
	card_pointer LatiasExCard
	card_pointer LatiosExCard
	card_pointer MagcargoExCard
	card_pointer CradilyExCard
	card_pointer EnteiExCard
	card_pointer RaikouExCard
	card_pointer MetagrossExCard
	card_pointer NinetalesExCard
	card_pointer RegisteelExCard
	card_pointer WigglytuffExCard
	card_pointer AmpharosExCard
	card_pointer DragoniteExCard
	card_pointer KingdraExCard
	card_pointer GroudonExCard
	card_pointer KyogreExCard
	card_pointer RegiceExCard
	card_pointer RegirockExCard
	card_pointer VileplumeExCard
	card_pointer TeamAquasCrawdauntLv34Card
	card_pointer TeamAquasMightyenaLv32Card
	card_pointer TeamAquasSealeoLv32Card
	card_pointer TeamAquasSharpedoLv36Card
	card_pointer TeamAquasCarvanhaLv19Card
	card_pointer TeamAquasCorphishLv18Card
	card_pointer TeamAquasMightyenaLv38Card
	card_pointer TeamAquasSealeoLv36Card
	card_pointer TeamAquasCarvanhaLv12Card
	card_pointer TeamAquasChinchouCard
	card_pointer TeamAquasCorphishLv12Card
	card_pointer TeamAquasPoochyenaLv11Card
	card_pointer TeamAquasPoochyenaLv15Card
	card_pointer TeamAquasSphealLv10Card
	card_pointer TeamAquasSphealLv16Card
	card_pointer TeamMagmasLaironLv36Card
	card_pointer TeamMagmasMightyenaLv32Card
	card_pointer TeamMagmasRhydonLv36Card
	card_pointer TeamMagmasHoundoomLv34Card
	card_pointer TeamMagmasHoundourLv17Card
	card_pointer TeamMagmasLaironLv30Card
	card_pointer TeamMagmasRhyhornLv19Card
	card_pointer TeamMagmasAronLv13Card
	card_pointer TeamMagmasAronLv15Card
	card_pointer TeamMagmasHoundourLv13Card
	card_pointer TeamMagmasPoochyenaLv11Card
	card_pointer TeamMagmasPoochyenaLv15Card
	card_pointer TeamMagmasRhyhornLv14Card
	card_pointer TeamAquasCacturneCard
	card_pointer TeamAquasCrawdauntLv40Card
	card_pointer TeamAquasSharpedoLv42Card
	card_pointer TeamAquasWalreinCard
	card_pointer TeamMagmasAggronCard
	card_pointer TeamMagmasHoundoomLv40Card
	card_pointer TeamMagmasRhydonLv44Card
	card_pointer TeamMagmasTorkoalCard
	card_pointer TeamAquasCacneaCard
	card_pointer TeamAquasLanturnCard
	card_pointer TeamMagmasClaydolLv34Card
	card_pointer TeamMagmasMightyenaLv38Card
	card_pointer TeamAquaSchemerCard
	card_pointer TeamMagmaSchemerCard
	card_pointer ArchieCard
	card_pointer TeamAquaBallCard
	card_pointer TeamAquaBeltCard
	card_pointer TeamAquaHideoutCard
	card_pointer TeamAquaTechnicalMachine01Card
	card_pointer TeamMagmaBeltCard
	card_pointer TeamMagmaHideoutCard
	card_pointer TeamMagmaTechnicalMachine01Card
	card_pointer AquaEnergyCard
	card_pointer GrumpigCard
	card_pointer CrawdauntLv35Card
	card_pointer CameruptLv31Card
	card_pointer HoundoomCard
	card_pointer NinjaskLv30Card
	card_pointer SnoruntLv12Card
	card_pointer SwellowLv32Card
	card_pointer BarboachCard
	card_pointer CorphishLv11Card
	card_pointer CorphishLv14Card
	card_pointer HoundourCard
	card_pointer MagnemiteLv11Card
	card_pointer NincadaLv11Card
	card_pointer NincadaLv14Card
	card_pointer NumelLv13Card
	card_pointer SpoinkLv14Card
	card_pointer TaillowLv14Card
	card_pointer WurmpleLv13Card
	card_pointer CharmanderCard
	card_pointer CharmeleonCard
	card_pointer BulbasaurCard
	card_pointer CuboneCard
	card_pointer PikachuLv14Card
	card_pointer PsyduckLv11Card
	card_pointer SlowpokeCard
	card_pointer AbsolLv31Card
	card_pointer JirachiLv22Card
	card_pointer HuntailCard
	card_pointer ClaydolLv33Card
	card_pointer CorsolaCard
	card_pointer SpindaCard
	card_pointer StarmieCard
	card_pointer SwalotCard
	card_pointer TentacruelCard
	card_pointer BaltoyLv11Card
	card_pointer ChikoritaCard
	card_pointer CyndaquilLv14Card
	card_pointer DoduoCard
	card_pointer GulpinCard
	card_pointer MachopCard
	card_pointer MinunLv14Card
	card_pointer PlusleLv14Card
	card_pointer RhyhornCard
	card_pointer SnoruntLv16Card
	card_pointer SurskitCard
	card_pointer TogepiCard
	card_pointer TotodileCard
	card_pointer AbsolLv35Card
	card_pointer CrawdauntLv42Card
	card_pointer RoseliaCard
	card_pointer TorkoalCard
	card_pointer GirafarigCard
	card_pointer SkarmoryCard
	card_pointer ForretressCard
	card_pointer PinecoCard
	card_pointer SpoinkLv12Card
	card_pointer CharizardCard
	card_pointer RaichuCard
	card_pointer MeowthCard
	card_pointer SquirtleCard
	card_pointer DarkCelebiCard
	card_pointer ElectrodeCard
	card_pointer HeracrossCard
	card_pointer JirachiLv28Card
	card_pointer MachampCard
	card_pointer PinsirCard
	card_pointer ChimechoCard
	card_pointer MasquerainCard
	card_pointer TropiusCard
	card_pointer GlalieCard
	card_pointer IgglybuffCard
	card_pointer LuvdiscCard
	card_pointer MachokeCard
	card_pointer StaryuCard
	card_pointer TentacoolCard
	card_pointer VoltorbCard
	card_pointer MinunLv24Card
	card_pointer PlusleLv24Card
	card_pointer ShedinjaCard
	card_pointer NinjaskLv33Card
	card_pointer WhiscashCard
	card_pointer ClaydolLv36Card
	card_pointer CastformCard
	card_pointer RainCastformCard
	card_pointer SnowCloudCastformCard
	card_pointer SunnyCastformCard
	card_pointer RelicanthCard
	card_pointer DodrioCard
	card_pointer RhydonCard
	card_pointer BalloonBerryCard
	card_pointer BufferPieceCard
	card_pointer EnergyRecycleSystemCard
	card_pointer AncientTechnicalMachineIceCard
	card_pointer AncientTechnicalMachineSteelCard
	card_pointer AncientTombCard
	card_pointer LifeHerbCard
	dwb NULL, 0
	assert_table_length NUM_CARDS + 2

TreeckoCard:
	db TYPE_PKMN_GRASS ; type
	gfx TreeckoCardGfx ; gfx
	tx TreeckoName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw TREECKO
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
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

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx RazorLeafName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIP ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx WoodGeckoName ; category
	db 1 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 8 ; length
	dw 11 * 10 ; weight
	tx TreeckoDescription ; description
	db HAS_EVOLUTION ; AI info

GrovyleCard:
	db TYPE_PKMN_GRASS ; type
	gfx GrovyleCardGfx ; gfx
	tx GrovyleName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw GROVYLE
	db 70 ; hp
	db STAGE1 ; stage
	tx TreeckoName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx PoisonBreathName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovylePoisonBreathEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POWDER_HIT_POISON ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx SwiftName ; name
	tx SonicboomDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw GrovyleSwiftEffectCommands ; effect commands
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
	db 20 ; level
	db 2, 11 ; length
	dw 48 * 10 ; weight
	tx GrovyleDescription ; description
	db HAS_EVOLUTION ; AI info

SceptileLv64Card:
	db TYPE_PKMN_GRASS ; type
	gfx SceptileLv64CardGfx ; gfx
	tx SceptileName ; name
	db STAR ; rarity
	db PROMOTIONAL | GB ; sets
	dw SCEPTILE_LV64
	db 120 ; hp
	db STAGE2 ; stage
	tx GrovyleName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx LizardPoisonName ; name
	tx LizardPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw SceptileLizardPoisonEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POWDER_HIT_POISON ; animation

	; attack 2
	energy GRASS, 2, COLORLESS, 3 ; energies
	tx SolarBeamName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 70 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	db 3 ; retreat cost
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx WoodGeckoName ; category
	db 3 ; Pokedex number (Hoenn)
	db 0
	db 64 ; level
	db 5, 7 ; length
	dw 115 * 10 ; weight
	tx SceptileLv64Description ; description
	db 0 ; AI info

SceptileLv67Card:
	db TYPE_PKMN_GRASS ; type
	gfx SceptileLv67CardGfx ; gfx
	tx SceptileName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SCEPTILE_LV67
	db 100 ; hp
	db STAGE2 ; stage
	tx GrovyleName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx EnergyTransName ; name
	tx EnergyTransDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SceptileEnergyTransEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx TailRapName ; name
	tx TailRapDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_X ; category
	dw SceptileTailRapEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 3 ; retreat cost
	db WR_FIRE ; weakness
	db WR_WATER ; resistance
	tx WoodGeckoName ; category
	db 3 ; Pokedex number (Hoenn)
	db 0
	db 67 ; level
	db 5, 7 ; length
	dw 115 * 10 ; weight
	tx SceptileLv67Description ; description
	db 0 ; AI info

WurmpleCard:
	db TYPE_PKMN_GRASS ; type
	gfx WurmpleCardGfx ; gfx
	tx WurmpleName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw WURMPLE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SignsOfEvolutionName ; name
	tx SignsOfEvolutionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw WurmpleSignsOfEvolutionEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx PoisonBarbName ; name
	tx InflictPoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WurmplePoisonBarbEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NEEDLES ; animation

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
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

SilcoonCard:
	db TYPE_PKMN_GRASS ; type
	gfx SilcoonCardGfx ; gfx
	tx SilcoonName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw SILCOON
	db 60 ; hp
	db STAGE1 ; stage
	tx WurmpleName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx HardCocoonName ; name
	tx HardCocoonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SilcoonHardCocoonEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx GooeyThreadName ; name
	tx ShadowBindDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw SilcoonGooeyThreadEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_STRING_SHOT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx CocoonName ; category
	db 15 ; Pokedex number (Hoenn)
	db 0
	db 21 ; level
	db 2, 0 ; length
	dw 22 * 10 ; weight
	tx SilcoonDescription ; description
	db HAS_EVOLUTION ; AI info

BeautiflyCard:
	db TYPE_PKMN_GRASS ; type
	gfx BeautiflyCardGfx ; gfx
	tx BeautiflyName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | JUNGLE ; sets
	dw BEAUTIFLY
	db 80 ; hp
	db STAGE2 ; stage
	tx SilcoonName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx WitheringDustName ; name
	tx WitheringDustDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw BeautiflyWitheringDustEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy GRASS, 1 ; energies
	tx StunSporeName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw BeautiflyStunSporeEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POWDER_HIT_POISON ; animation

	db 0 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx ButterflyName ; category
	db 16 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_BEAUTIFLY ; extra attacks
	db 28 ; level
	db 3, 3 ; length
	dw 63 * 10 ; weight
	tx BeautiflyDescription ; description
	db 0 ; AI info

SeedotCard:
	db TYPE_PKMN_GRASS ; type
	gfx SeedotCardGfx ; gfx
	tx SeedotName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw SEEDOT
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx SurpriseAttackName ; name
	tx TailsNoDamageDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw SeedotSurpriseAttackEffectCommands ; effect commands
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
	db 22 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 8 ; length
	dw 9 * 10 ; weight
	tx SeedotDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

NuzleafCard:
	db TYPE_PKMN_GRASS ; type
	gfx NuzleafCardGfx ; gfx
	tx NuzleafName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw NUZLEAF
	db 80 ; hp
	db STAGE1 ; stage
	tx SeedotName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx SteadyPunchName ; name
	tx SteadyPunchDescription ; description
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
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx RazorLeafName ; name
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

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WilyName ; category
	db 23 ; Pokedex number (Hoenn)
	db 0
	db 23 ; level
	db 3, 3 ; length
	dw 62 * 10 ; weight
	tx NuzleafDescription ; description
	db HAS_EVOLUTION ; AI info

ShiftryCard:
	db TYPE_PKMN_GRASS ; type
	gfx ShiftryCardGfx ; gfx
	tx ShiftryName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SHIFTRY
	db 120 ; hp
	db STAGE2 ; stage
	tx NuzleafName ; pre-evo name

	; attack 1
	energy COLORLESS, 3 ; energies
	tx FeintAttackName ; name
	tx FeintAttackDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ShiftryFeintAttackEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 3 ; energies
	tx SlashName ; name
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

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WickedName ; category
	db 24 ; Pokedex number (Hoenn)
	db 0
	db 32 ; level
	db 4, 3 ; length
	dw 131 * 10 ; weight
	tx ShiftryDescription ; description
	db 0 ; AI info

EkansCard:
	db TYPE_PKMN_GRASS ; type
	gfx EkansCardGfx ; gfx
	tx EkansName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw EKANS
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx BindName ; name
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
	tx SnakeName ; category
	db 23 ; Pokedex number
	db 0
	db 10 ; level
	db 6, 7 ; length
	dw 15 * 10 ; weight
	tx EkansDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

ArbokCard:
	db TYPE_PKMN_GRASS ; type
	gfx ArbokCardGfx ; gfx
	tx ArbokName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw ARBOK
	db 70 ; hp
	db STAGE1 ; stage
	tx EkansName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx IntimidatingFangName ; name
	tx IntimidatingFangDescription ; description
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
	tx ToxicName ; name
	tx ToxicDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw NidokingToxicEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_TOXIC ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx CobraName ; category
	db 24 ; Pokedex number
	db 0
	db 27 ; level
	db 11, 6 ; length
	dw 143 * 10 ; weight
	tx ArbokDescription ; description
	db 0 ; AI info

GloomCard:
	db TYPE_PKMN_GRASS ; type
	gfx GloomCardGfx ; gfx
	tx GloomName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw GLOOM
	db 70 ; hp
	db STAGE1 ; stage
	tx OddishName ; pre-evo name

	; attack 1
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx ClingName ; name
	tx GloomClingDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw GloomClingEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DRAIN ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx DoubleRazorLeafName ; name
	tx Flip2CoinsX40Description ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_X ; category
	dw GloomDoubleRazorLeafEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx WeedName ; category
	db 44 ; Pokedex number
	db 0
	db 22 ; level
	db 2, 7 ; length
	dw 19 * 10 ; weight
	tx GloomDescription ; description
	db HAS_EVOLUTION ; AI info

ShroomishCard:
	db TYPE_PKMN_GRASS ; type
	gfx ShroomishCardGfx ; gfx
	tx ShroomishName ; name
	db CIRCLE ; rarity
	db MYSTERY | JUNGLE ; sets
	dw SHROOMISH
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SleepPowderName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ShroomishSleepPowderEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POWDER_HIT_POISON ; animation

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
	tx MushroomName ; category
	db 34 ; Pokedex number (Hoenn)
	db 0
	db 8 ; level
	db 1, 4 ; length
	dw 10 * 10 ; weight
	tx ShroomishDescription ; description
	db HAS_EVOLUTION ; AI info

BreloomCard:
	db TYPE_PKMN_GRASS ; type
	gfx BreloomCardGfx ; gfx
	tx BreloomName ; name
	db DIAMOND ; rarity
	db MYSTERY | JUNGLE ; sets
	dw BRELOOM
	db 70 ; hp
	db STAGE1 ; stage
	tx ShroomishName ; pre-evo name

	; attack 1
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

	; attack 2
	energy GRASS, 1, COLORLESS, 2 ; energies
	tx BattleBlastName ; name
	tx BattleBlastDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw BreloomBattleBlastEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx MushroomName ; category
	db 35 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 3, 11 ; length
	dw 86 * 10 ; weight
	tx BreloomDescription ; description
	db 0 ; AI info

KoffingCard:
	db TYPE_PKMN_GRASS ; type
	gfx KoffingCardGfx ; gfx
	tx KoffingName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw KOFFING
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
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx DoubleEdgeName ; name
	tx KoffingsDoubleEdgeDescription ; description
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
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx PoisonGasName ; category
	db 109 ; Pokedex number
	db 0
	db 13 ; level
	db 2, 0 ; length
	dw 2 * 10 ; weight
	tx KoffingDescription ; description
	db HAS_EVOLUTION ; AI info

WeezingCard:
	db TYPE_PKMN_GRASS ; type
	gfx WeezingCardGfx ; gfx
	tx WeezingName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw WEEZING
	db 80 ; hp
	db STAGE1 ; stage
	tx KoffingName ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx ConfusionGasName ; name
	tx InflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw WeezingConfusionGasEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FOUL_GAS ; animation

	; attack 2
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx PoisonSmogName ; name
	tx PoisonSmogDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw WeezingPoisonSmogEffectCommands ; effect commands
	db INFLICT_POISON | DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_SMOG ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx PoisonGasName ; category
	db 110 ; Pokedex number
	db 0
	db 27 ; level
	db 3, 11 ; length
	dw 21 * 10 ; weight
	tx WeezingDescription ; description
	db 0 ; AI info

VolbeatCard:
	db TYPE_PKMN_GRASS ; type
	gfx VolbeatCardGfx ; gfx
	tx VolbeatName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw VOLBEAT
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx UpliftingGlowName ; name
	tx UpliftingGlowDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw VolbeatUpliftingGlowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx ToxicVibrationName ; name
	tx ToxicVibrationDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw VolbeatToxicVibrationEffectCommands ; effect commands
	db INFLICT_POISON | INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx FireflyName ; category
	db 86 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_VOLBEAT ; extra attacks
	db 8 ; level
	db 2, 4 ; length
	dw 39 * 10 ; weight
	tx VolbeatDescription ; description
	db 0 ; AI info

IllumiseCard:
	db TYPE_PKMN_GRASS ; type
	gfx IllumiseCardGfx ; gfx
	tx IllumiseName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | GB ; sets
	dw ILLUMISE
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx GlowingScreenName ; name
	tx GlowingScreenDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw IllumiseGlowingScreenEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx ChaoticNoiseName ; name
	tx ChaoticNoiseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw IllumiseChaoticNoiseEffectCommands ; effect commands
	db INFLICT_CONFUSION | INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx FireflyName ; category
	db 87 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_ILLUMISE ; extra attacks
	db 12 ; level
	db 2, 0 ; length
	dw 39 * 10 ; weight
	tx IllumiseDescription ; description
	db 0 ; AI info

SeviperCard:
	db TYPE_PKMN_GRASS ; type
	gfx SeviperCardGfx ; gfx
	tx SeviperName ; name
	db STAR ; rarity
	db COLOSSEUM | JUNGLE ; sets
	dw SEVIPER
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DeadlyPoisonName ; name
	tx DeadlyPoisonDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw SeviperDeadlyPoisonEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_POISON_FANG ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx ExtraPoisonName ; name
	tx ExtraPoisonDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw SeviperExtraPoisonEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx FangSnakeName ; category
	db 124 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 8, 10 ; length
	dw 116 * 10 ; weight
	tx SeviperDescription ; description
	db 0 ; AI info

TorchicCard:
	db TYPE_PKMN_FIRE ; type
	gfx TorchicCardGfx ; gfx
	tx TorchicName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw TORCHIC
	db 40 ; hp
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
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx FireworksName ; name
	tx FireworksDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw TorchicFireworksEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SMALL_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx ChickName ; category
	db 4 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 1, 4 ; length
	dw 6 * 10 ; weight
	tx TorchicDescription ; description
	db AI_INFO_UNK_05 | HAS_EVOLUTION ; AI info

CombuskenCard:
	db TYPE_PKMN_FIRE ; type
	gfx CombuskenCardGfx ; gfx
	tx CombuskenName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw COMBUSKEN
	db 70 ; hp
	db STAGE1 ; stage
	tx TorchicName ; pre-evo name

	; attack 1
	energy FIRE, 1 ; energies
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

	; attack 2
	energy COLORLESS, 3 ; energies
	tx DoubleKickName ; name
	tx CombuskensDoubleKickDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_X ; category
	dw CombuskenDoubleKickEffectCommands ; effect commands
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
	db 32 ; level
	db 2, 11 ; length
	dw 43 * 10 ; weight
	tx CombuskenDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

BlazikenCard:
	db TYPE_PKMN_FIRE ; type
	gfx BlazikenCardGfx ; gfx
	tx BlazikenName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw BLAZIKEN
	db 100 ; hp
	db STAGE2 ; stage
	tx CombuskenName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx FirestarterName ; name
	tx FirestarterDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw BlazikenFirestarterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx FireStreamName ; name
	tx FireStreamDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw BlazikenFireStreamEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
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
	db 76 ; level
	db 6, 3 ; length
	dw 115 * 10 ; weight
	tx BlazikenDescription ; description
	db 0 ; AI info

GrowlitheCard:
	db TYPE_PKMN_FIRE ; type
	gfx GrowlitheCardGfx ; gfx
	tx GrowlitheName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw GROWLITHE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx FireVeilName ; name
	tx FireVeilDescription ; description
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
	db WR_WATER ; weakness
	db NONE ; resistance
	tx PuppyName ; category
	db 58 ; Pokedex number
	db 0
	db 18 ; level
	db 2, 4 ; length
	dw 42 * 10 ; weight
	tx GrowlitheDescription ; description
	db HAS_EVOLUTION ; AI info

ArcanineLv45Card:
	db TYPE_PKMN_FIRE ; type
	gfx ArcanineLv45CardGfx ; gfx
	tx ArcanineName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw ARCANINE_LV45
	db 80 ; hp
	db STAGE1 ; stage
	tx GrowlitheName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx FireVeilName ; name
	tx FireVeilDescription ; description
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
	energy FIRE, 1, COLORLESS, 2 ; energies
	tx BurnUpName ; name
	tx BurnUpDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw ArcanineBurnUpEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_BIG_FLAME ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx LegendaryName ; category
	db 59 ; Pokedex number
	db 0
	db 45 ; level
	db 6, 3 ; length
	dw 342 * 10 ; weight
	tx ArcanineLv45Description ; description
	db 0 ; AI info

NumelCard:
	db TYPE_PKMN_FIRE ; type
	gfx NumelCardGfx ; gfx
	tx NumelName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw NUMEL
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
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx BurnOffName ; name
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
	tx NumbName ; category
	db 101 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 2, 4 ; length
	dw 53 * 10 ; weight
	tx NumelDescription ; description
	db HAS_EVOLUTION ; AI info

CameruptCard:
	db TYPE_PKMN_FIRE ; type
	gfx CameruptCardGfx ; gfx
	tx CameruptName ; name
	db DIAMOND ; rarity
	db RUINS | JUNGLE ; sets
	dw CAMERUPT
	db 90 ; hp
	db STAGE1 ; stage
	tx NumelName ; pre-evo name

	; attack 1
	energy FIRE, 1, COLORLESS, 1 ; energies
	tx LavaBurnName ; name
	tx LavaBurnDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw CameruptLavaBurnEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	; attack 2
	energy FIRE, 2, COLORLESS, 2 ; energies
	tx FireSpinName ; name
	tx CameruptsFireSpinDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw CameruptFireSpinEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_FIRE_SPIN ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx EruptionName ; category
	db 102 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 6, 3 ; length
	dw 485 * 10 ; weight
	tx CameruptDescription ; description
	db 0 ; AI info

FlareonLv28Card:
	db TYPE_PKMN_FIRE ; type
	gfx FlareonLv28CardGfx ; gfx
	tx FlareonName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw FLAREON_LV28
	db 80 ; hp
	db STAGE1 ; stage
	tx EeveeName ; pre-evo name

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
	energy FIRE, 1, COLORLESS, 3 ; energies
	tx FlamethrowerName ; name
	tx FlareonsFlamethrowerDescription ; description
	dw NONE ; description (cont)
	db 70 ; damage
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
	tx FlameName ; category
	db 136 ; Pokedex number
	db 0
	db 28 ; level
	db 2, 11 ; length
	dw 55 * 10 ; weight
	tx FlareonLv28Description ; description
	db 0 ; AI info

MudkipCard:
	db TYPE_PKMN_WATER ; type
	gfx MudkipCardGfx ; gfx
	tx MudkipName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw MUDKIP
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
	energy COLORLESS, 2 ; energies
	tx FurySwipesName ; name
	tx MudkipsFurySwipesDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw MudkipFurySwipesEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx MudFishName ; category
	db 7 ; Pokedex number (Hoenn)
	db 0
	db 8 ; level
	db 1, 4 ; length
	dw 17 * 10 ; weight
	tx MudkipDescription ; description
	db AI_INFO_UNK_05 | HAS_EVOLUTION ; AI info

MarshtompCard:
	db TYPE_PKMN_WATER ; type
	gfx MarshtompCardGfx ; gfx
	tx MarshtompName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw MARSHTOMP
	db 70 ; hp
	db STAGE1 ; stage
	tx MudkipName ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx BubbleName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw MarshtompBubbleEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BUBBLES ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx SlashName ; name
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

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx MudFishName ; category
	db 8 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 2, 4 ; length
	dw 62 * 10 ; weight
	tx MarshtompDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

SwampertCard:
	db TYPE_PKMN_WATER ; type
	gfx SwampertCardGfx ; gfx
	tx SwampertName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SWAMPERT
	db 110 ; hp
	db STAGE2 ; stage
	tx MarshtompName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx WaterCallName ; name
	tx WaterCallDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SwampertWaterCallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 2 ; energies
	tx HypnoSplashName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw SwampertHypnoSplashEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 3 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx MudFishName ; category
	db 9 ; Pokedex number (Hoenn)
	db 0
	db 52 ; level
	db 4, 11 ; length
	dw 181 * 10 ; weight
	tx SwampertDescription ; description
	db 0 ; AI info

PsyduckCard:
	db TYPE_PKMN_WATER ; type
	gfx PsyduckCardGfx ; gfx
	tx PsyduckName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw PSYDUCK
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ConfusionWaveName ; name
	tx ConfusionWaveDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw GloomFoulOdorEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db FLAG_2_BIT_7 ; flags 2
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
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DuckName ; category
	db 54 ; Pokedex number
	db 0
	db 15 ; level
	db 2, 7 ; length
	dw 43 * 10 ; weight
	tx PsyduckDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

GolduckCard:
	db TYPE_PKMN_WATER ; type
	gfx GolduckCardGfx ; gfx
	tx GolduckName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw GOLDUCK
	db 70 ; hp
	db STAGE1 ; stage
	tx PsyduckName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ChaosFlashName ; name
	tx ChaosFlashDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw GolduckChaosFlashEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	; attack 2
	energy WATER, 1, PSYCHIC, 1 ; energies
	tx SpecialBlowName ; name
	tx SpecialBlowDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw GolduckSpecialBlowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx DuckName ; category
	db 55 ; Pokedex number
	db 0
	db 27 ; level
	db 5, 7 ; length
	dw 169 * 10 ; weight
	tx GolduckDescription ; description
	db AI_INFO_UNK_03 ; AI info

LotadCard:
	db TYPE_PKMN_WATER ; type
	gfx LotadCardGfx ; gfx
	tx LotadName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw LOTAD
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
	energy COLORLESS, 2 ; energies
	tx BlotName ; name
	tx BlotDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw LotadBlotEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db HEALING_EQUALS_10_HP
	db ATK_ANIM_DRAIN ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx WaterWeedName ; category
	db 19 ; Pokedex number (Hoenn)
	db 0
	db 13 ; level
	db 1, 8 ; length
	dw 6 * 10 ; weight
	tx LotadDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

LombreCard:
	db TYPE_PKMN_WATER ; type
	gfx LombreCardGfx ; gfx
	tx LombreName ; name
	db DIAMOND ; rarity
	db LABORATORY | NONE ; sets
	dw LOMBRE
	db 70 ; hp
	db STAGE1 ; stage
	tx LotadName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SurpriseName ; name
	tx SurpriseDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw LombreSurpriseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx FurySwipesName ; name
	tx VigorothsFurySwipesDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_X ; category
	dw LombreFurySwipesEffectCommands ; effect commands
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
	db 28 ; level
	db 3, 11 ; length
	dw 72 * 10 ; weight
	tx LombreDescription ; description
	db HAS_EVOLUTION ; AI info

LudicoloCard:
	db TYPE_PKMN_WATER ; type
	gfx LudicoloCardGfx ; gfx
	tx LudicoloName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw LUDICOLO
	db 90 ; hp
	db STAGE2 ; stage
	tx LombreName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx RainDishName ; name
	tx RainDishDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw LudicoloRainDishEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx HydroPunchName ; name
	tx HydroPunchDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_PLUS ; category
	dw LudicoloHydroPunchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx CarefreeName ; category
	db 21 ; Pokedex number (Hoenn)
	db 0
	db 48 ; level
	db 4, 11 ; length
	dw 121 * 10 ; weight
	tx LudicoloDescription ; description
	db 0 ; AI info

WingullCard:
	db TYPE_PKMN_WATER ; type
	gfx WingullCardGfx ; gfx
	tx WingullName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw WINGULL
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx SurpriseAttackName ; name
	tx TailsNoDamageDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw WingullSurpriseAttackEffectCommands ; effect commands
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
	tx SeagullName ; category
	db 27 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 21 * 10 ; weight
	tx WingullDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

PelipperCard:
	db TYPE_PKMN_WATER ; type
	gfx PelipperCardGfx ; gfx
	tx PelipperName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw PELIPPER
	db 70 ; hp
	db STAGE1 ; stage
	tx WingullName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx WaterGunName ; name
	tx PelippersWaterGunDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw PelipperWaterGunEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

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

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx WaterBirdName ; category
	db 28 ; Pokedex number (Hoenn)
	db 0
	db 42 ; level
	db 3, 11 ; length
	dw 62 * 10 ; weight
	tx PelipperDescription ; description
	db 0 ; AI info

WailmerCard:
	db TYPE_PKMN_WATER ; type
	gfx WailmerCardGfx ; gfx
	tx WailmerName ; name
	db CIRCLE ; rarity
	db LABORATORY | FOSSIL ; sets
	dw WAILMER
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx RestName ; name
	tx RestDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw WailmerRestEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_RECOVER ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 1 ; energies
	tx WaterGunName ; name
	tx WailmersWaterGunDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw WailmerWaterGunEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	db 3 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BallWhaleName ; category
	db 99 ; Pokedex number (Hoenn)
	db 0
	db 19 ; level
	db 6, 7 ; length
	dw 287 * 10 ; weight
	tx WailmerDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

WailordCard:
	db TYPE_PKMN_WATER ; type
	gfx WailordCardGfx ; gfx
	tx WailordName ; name
	db DIAMOND ; rarity
	db LABORATORY | FOSSIL ; sets
	dw WAILORD
	db 120 ; hp
	db STAGE1 ; stage
	tx WailmerName ; pre-evo name

	; attack 1
	energy COLORLESS, 3 ; energies
	tx TakeDownName ; name
	tx WailordsTakeDownDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw WailordTakeDownEffectCommands ; effect commands
	db NONE ; flags 1
	db LOW_RECOIL ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_BIG_HIT ; animation

	; attack 2
	energy WATER, 3, COLORLESS, 2 ; energies
	tx SurfName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 70 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 4 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx FloatWhaleName ; category
	db 100 ; Pokedex number (Hoenn)
	db 0
	db 23 ; level
	db 47, 7 ; length
	dw 877 * 10 ; weight
	tx WailordDescription ; description
	db 0 ; AI info

GoldeenCard:
	db TYPE_PKMN_WATER ; type
	gfx GoldeenCardGfx ; gfx
	tx GoldeenName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw GOLDEEN
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FlailName ; name
	tx GoldeensFlailDescription ; description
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
	tx GoldfishName ; category
	db 118 ; Pokedex number
	db 0
	db 12 ; level
	db 2, 0 ; length
	dw 33 * 10 ; weight
	tx GoldeenDescription ; description
	db AI_INFO_UNK_05 | HAS_EVOLUTION ; AI info

SeakingCard:
	db TYPE_PKMN_WATER ; type
	gfx SeakingCardGfx ; gfx
	tx SeakingName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw SEAKING
	db 70 ; hp
	db STAGE1 ; stage
	tx GoldeenName ; pre-evo name

	; attack 1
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

	; attack 2
	energy COLORLESS, 2 ; energies
	tx FastStreamName ; name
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

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx GoldfishName ; category
	db 119 ; Pokedex number
	db 0
	db 28 ; level
	db 4, 3 ; length
	dw 86 * 10 ; weight
	tx SeakingDescription ; description
	db 0 ; AI info

VaporeonLv42Card:
	db TYPE_PKMN_WATER ; type
	gfx VaporeonLv42CardGfx ; gfx
	tx VaporeonName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw VAPOREON_LV42
	db 70 ; hp
	db STAGE1 ; stage
	tx EeveeName ; pre-evo name

	; attack 1
	energy WATER, 1, COLORLESS, 1 ; energies
	tx AuroraBeamName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BEAM ; animation

	; attack 2
	energy WATER, 1, COLORLESS, 2 ; energies
	tx AquaSonicName ; name
	tx AquaSonicDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw VaporeonAquaSonicEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx BubbleJetName ; category
	db 134 ; Pokedex number
	db 0
	db 42 ; level
	db 3, 3 ; length
	dw 64 * 10 ; weight
	tx VaporeonLv42Description ; description
	db 0 ; AI info

OmanyteCard:
	db TYPE_PKMN_WATER ; type
	gfx OmanyteCardGfx ; gfx
	tx OmanyteName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw OMANYTE
	db 70 ; hp
	db STAGE1 ; stage
	tx MysteriousFossilName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx TeamAssemblyName ; name
	tx TeamAssemblyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw TeamAssemblyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx BindName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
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
	tx SpiralName ; category
	db 138 ; Pokedex number
	db 0
	db 19 ; level
	db 1, 4 ; length
	dw 17 * 10 ; weight
	tx OmanyteDescription ; description
	db AI_INFO_BENCH_UTILITY | HAS_EVOLUTION ; AI info

OmastarCard:
	db TYPE_PKMN_WATER ; type
	gfx OmastarCardGfx ; gfx
	tx OmastarName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw OMASTAR
	db 110 ; hp
	db STAGE2 ; stage
	tx OmanyteName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PullDownName ; name
	tx PullDownDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw OmastarPullDownEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx HydrocannonName ; name
	tx HydrocannonDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw OmastarHydrocannonEffectCommands ; effect commands
	db NONE ; flags 1
	db ATTACHED_ENERGY_BOOST ; flags 2
	db NONE ; flags 3
	db MAX_ENERGY_BOOST_IS_LIMITED
	db ATK_ANIM_HYDRO_PUMP ; animation

	db 2 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx SpiralName ; category
	db 139 ; Pokedex number
	db 0
	db 32 ; level
	db 3, 3 ; length
	dw 77 * 10 ; weight
	tx OmastarDescription ; description
	db 0 ; AI info

PikachuLv12Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx PikachuLv12CardGfx ; gfx
	tx PikachuName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw PIKACHU_LV12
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
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx PikaBoltName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERBOLT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx MouseName ; category
	db 25 ; Pokedex number
	db 0
	db 12 ; level
	db 1, 4 ; length
	dw 13 * 10 ; weight
	tx PikachuLv12Description ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

ElectrikeLv13Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElectrikeLv13CardGfx ; gfx
	tx ElectrikeName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw ELECTRIKE_LV13
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SuperThunderWaveName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectrikeSuperThunderWaveEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDER_WAVE ; animation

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
	db 13 ; level
	db 2, 0 ; length
	dw 34 * 10 ; weight
	tx ElectrikeLv13Description ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

ElectrikeLv15Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElectrikeLv15CardGfx ; gfx
	tx ElectrikeName ; name
	db CIRCLE ; rarity
	db LABORATORY | GB ; sets
	dw ELECTRIKE_LV15
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx ChargeName ; name
	tx ChargeDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ElectrikeChargeEffectCommands ; effect commands
	db NONE ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 1 ; energies
	tx ThunderJoltName ; name
	tx ElectrikesThunderJoltDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectrikeThunderJoltEffectCommands ; effect commands
	db NONE ; flags 1
	db LOW_RECOIL ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERSHOCK ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightningName ; category
	db 78 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 2, 0 ; length
	dw 34 * 10 ; weight
	tx ElectrikeLv15Description ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

ManectricLv28Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ManectricLv28CardGfx ; gfx
	tx ManectricName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw MANECTRIC_LV28
	db 70 ; hp
	db STAGE1 ; stage
	tx ElectrikeName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx ThundershockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw ManectricThundershockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx GigashockName ; name
	tx ManectricsGigashockDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw ManectricGigashockEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDER_WHOLE_SCREEN ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx DischargeName ; category
	db 79 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 4, 11 ; length
	dw 89 * 10 ; weight
	tx ManectricLv28Description ; description
	db 0 ; AI info

ManectricLv35Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ManectricLv35CardGfx ; gfx
	tx ManectricName ; name
	db STAR ; rarity
	db LABORATORY | FOSSIL ; sets
	dw MANECTRIC_LV35
	db 70 ; hp
	db STAGE1 ; stage
	tx ElectrikeName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx AttractCurrentName ; name
	tx AttractCurrentDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ManectricAttractCurrentEffectCommands ; effect commands
	db NONE ; flags 1
	db ENCOURAGE_THIS_ATTACK ; flags 2
	db NONE ; flags 3
	db 1
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx ThunderJoltName ; name
	tx ManectricsThunderJoltDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw ManectricThunderJoltEffectCommands ; effect commands
	db NONE ; flags 1
	db LOW_RECOIL ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_THUNDERBOLT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx DischargeName ; category
	db 79 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 4, 11 ; length
	dw 89 * 10 ; weight
	tx ManectricLv35Description ; description
	db 0 ; AI info

ElectabuzzLv35Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElectabuzzLv35CardGfx ; gfx
	tx ElectabuzzName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw ELECTABUZZ_LV35
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx PlasmaName ; name
	tx PlasmaDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectabuzzPlasmaEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 1, COLORLESS, 2 ; energies
	tx ThunderSpearName ; name
	tx ThunderSpearDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectabuzzThunderSpearEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 3
	db ATK_ANIM_THUNDERBOLT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx ElectricName ; category
	db 125 ; Pokedex number
	db 0
	db 35 ; level
	db 3, 7 ; length
	dw 66 * 10 ; weight
	tx ElectabuzzLv35Description ; description
	db 0 ; AI info

JolteonLv29Card:
	db TYPE_PKMN_LIGHTNING ; type
	gfx JolteonLv29CardGfx ; gfx
	tx JolteonName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw JOLTEON_LV29
	db 70 ; hp
	db STAGE1 ; stage
	tx EeveeName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx DoubleKickName ; name
	tx DoubleAttackX20Description ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_X ; category
	dw JolteonDoubleKickEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx LightningStrikeName ; name
	tx LightningStrikeDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw JolteonLightningStrikeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDER ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx LightningName ; category
	db 135 ; Pokedex number
	db 0
	db 29 ; level
	db 2, 7 ; length
	dw 54 * 10 ; weight
	tx JolteonLv29Description ; description
	db 0 ; AI info

PhanpyCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx PhanpyCardGfx ; gfx
	tx PhanpyName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw PHANPY
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx StampedeName ; name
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
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx TremblerName ; name
	tx TremblerDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw PhanpyTremblerEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx LongNoseName ; category
	db 165 ; Pokedex number (Hoenn)
	db 0
	db 12 ; level
	db 1, 8 ; length
	dw 74 * 10 ; weight
	tx PhanpyDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

DonphanCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx DonphanCardGfx ; gfx
	tx DonphanName ; name
	db DIAMOND ; rarity
	db RUINS | FOSSIL ; sets
	dw DONPHAN
	db 80 ; hp
	db STAGE1 ; stage
	tx PhanpyName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx RendName ; name
	tx RendDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw DonphanRendEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 3 ; energies
	tx DoubleSpinName ; name
	tx DoubleSpinDescription ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_X ; category
	dw DonphanDoubleSpinEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx ArmorName ; category
	db 166 ; Pokedex number (Hoenn)
	db 0
	db 33 ; level
	db 3, 7 ; length
	dw 265 * 10 ; weight
	tx DonphanDescription ; description
	db 0 ; AI info

MakuhitaCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx MakuhitaCardGfx ; gfx
	tx MakuhitaName ; name
	db CIRCLE ; rarity
	db MYSTERY | JUNGLE ; sets
	dw MAKUHITA
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FlingName ; name
	tx FlingDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw MakuhitaFlingEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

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
	tx GutsName ; category
	db 47 ; Pokedex number (Hoenn)
	db 0
	db 7 ; level
	db 3, 3 ; length
	dw 191 * 10 ; weight
	tx MakuhitaDescription ; description
	db HAS_EVOLUTION ; AI info

HariyamaCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx HariyamaCardGfx ; gfx
	tx HariyamaName ; name
	db DIAMOND ; rarity
	db MYSTERY | JUNGLE ; sets
	dw HARIYAMA
	db 80 ; hp
	db STAGE1 ; stage
	tx MakuhitaName ; pre-evo name

	; attack 1
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx ShoveName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw HariyamaShoveEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx SlapDownName ; name
	tx SlapDownDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw HariyamaSlapDownEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx ArmThrustName ; category
	db 48 ; Pokedex number (Hoenn)
	db 0
	db 35 ; level
	db 7, 7 ; length
	dw 560 * 10 ; weight
	tx HariyamaDescription ; description
	db 0 ; AI info

AronCard:
	db TYPE_PKMN_METAL ; type
	gfx AronCardGfx ; gfx
	tx AronName ; name
	db CIRCLE ; rarity
	db EVOLUTION | FOSSIL ; sets
	dw ARON
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy METAL, 1 ; energies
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
	tx DoubleStabName ; name
	tx DoubleStabDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_X ; category
	dw AronDoubleStabEffectCommands ; effect commands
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
	db 16 ; level
	db 1, 4 ; length
	dw 132 * 10 ; weight
	tx AronDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

LaironCard:
	db TYPE_PKMN_METAL ; type
	gfx LaironCardGfx ; gfx
	tx LaironName ; name
	db DIAMOND ; rarity
	db EVOLUTION | FOSSIL ; sets
	dw LAIRON
	db 80 ; hp
	db STAGE1 ; stage
	tx AronName ; pre-evo name

	; attack 1
	energy METAL, 1 ; energies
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
	energy COLORLESS, 4 ; energies
	tx OneTwoStrikeName ; name
	tx OneTwoStrikeDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw LaironOneTwoStrikeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 71 ; Pokedex number (Hoenn)
	db 0
	db 29 ; level
	db 2, 11 ; length
	dw 265 * 10 ; weight
	tx LaironDescription ; description
	db HAS_EVOLUTION ; AI info

AggronCard:
	db TYPE_PKMN_METAL ; type
	gfx AggronCardGfx ; gfx
	tx AggronName ; name
	db DIAMOND ; rarity
	db EVOLUTION | FOSSIL ; sets
	dw AGGRON
	db 110 ; hp
	db STAGE2 ; stage
	tx LaironName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx RetaliateName ; name
	tx RetaliateDescription ; description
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
	energy COLORLESS, 3 ; energies
	tx MegaPunchName ; name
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

	db 4 ; retreat cost
	db WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 72 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_AGGRON ; extra attacks
	db 36 ; level
	db 6, 11 ; length
	dw 794 * 10 ; weight
	tx AggronDescription ; description
	db 0 ; AI info

OnixCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx OnixCardGfx ; gfx
	tx OnixName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw ONIX
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx BindName ; name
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
	energy FIGHTING, 1, COLORLESS, 2 ; energies
	tx RageName ; name
	tx OnixsRageDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw FlareonRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db BOOST_IF_TAKEN_DAMAGE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 3 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx RockSnakeName ; category
	db 95 ; Pokedex number
	db 0
	db 12 ; level
	db 28, 10 ; length
	dw 463 * 10 ; weight
	tx OnixDescription ; description
	db 0 ; AI info

KabutoCard:
	db TYPE_PKMN_WATER ; type
	gfx KabutoCardGfx ; gfx
	tx KabutoName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw KABUTO
	db 60 ; hp
	db STAGE1 ; stage
	tx MysteriousFossilName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx ExoskeletonName ; name
	tx ExoskeletonDescription ; description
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
	tx TeamAssemblyName ; name
	tx TeamAssemblyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw TeamAssemblyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	db 2 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx ShellfishName ; category
	db 140 ; Pokedex number
	db EXTRA_ATTACKS_KABUTO ; extra attacks
	db 9 ; level
	db 1, 8 ; length
	dw 25 * 10 ; weight
	tx KabutoDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

KabutopsExCard:
	db TYPE_PKMN_WATER ; type
	gfx KabutopsExCardGfx ; gfx
	tx KabutopsExName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw KABUTOPS_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx KabutoName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx HydrocutterName ; name
	tx HydrocutterDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_X ; category
	dw KabutopsExHydrocutterEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_JETS ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 2 ; energies
	tx SpiralDrainName ; name
	tx KabutopsExSpiralDrainDescription ; description
	dw NONE ; description (cont)
	db 70 ; damage
	db DAMAGE_NORMAL ; category
	dw SpiralDrainEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 2
	db ATK_ANIM_DRAIN ; animation

	db 2 ; retreat cost
	db WR_GRASS | WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx ShellfishName ; category
	db 141 ; Pokedex number
	db 0
	db 75 ; level
	db 4, 3 ; length
	dw 89 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

AerodactylExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx AerodactylExCardGfx ; gfx
	tx AerodactylExName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw AERODACTYL_EX
	db 100 ; hp
	db STAGE1 ; stage
	tx MysteriousFossilName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PrimalLockName ; name
	tx PrimalLockDescription ; description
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
	tx SupersonicName ; name
	tx InflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw WeezingConfusionGasEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SUPERSONIC ; animation

	db 1 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx FossilName ; category
	db 142 ; Pokedex number
	db EXTRA_ATTACKS_AERODACTYL_EX ; extra attacks
	db 50 ; level
	db 5, 11 ; length
	dw 130 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db AI_INFO_BENCH_UTILITY ; AI info

RaltsCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx RaltsCardGfx ; gfx
	tx RaltsName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw RALTS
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
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx HypnoblastName ; name
	tx InflictSleepDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw RaltsHypnoblastEffectCommands ; effect commands
	db INFLICT_SLEEP ; flags 1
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
	db 10 ; level
	db 1, 4 ; length
	dw 15 * 10 ; weight
	tx RaltsDescription ; description
	db HAS_EVOLUTION ; AI info

KirliaCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx KirliaCardGfx ; gfx
	tx KirliaName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw KIRLIA
	db 70 ; hp
	db STAGE1 ; stage
	tx RaltsName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx DazzleDanceName ; name
	tx MayInflictConfusionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw KirliaDazzleDanceEffectCommands ; effect commands
	db INFLICT_CONFUSION ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_CONFUSE_RAY ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
	tx LifeDrainName ; name
	tx LifeDrainDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw KirliaLifeDrainEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DRAIN ; animation

	db 1 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx EmotionName ; category
	db 30 ; Pokedex number (Hoenn)
	db 0
	db 38 ; level
	db 2, 7 ; length
	dw 45 * 10 ; weight
	tx KirliaDescription ; description
	db HAS_EVOLUTION ; AI info

GardevoirCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx GardevoirCardGfx ; gfx
	tx GardevoirName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw GARDEVOIR
	db 100 ; hp
	db STAGE2 ; stage
	tx KirliaName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PsyShadowName ; name
	tx PsyShadowDescription ; description
	tx PsyShadowDescriptionCont ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw GardevoirPsyShadowEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
	tx EnergyBurstName ; name
	tx EnergyBurstDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw GardevoirEnergyBurstEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx EmbraceName ; category
	db 31 ; Pokedex number (Hoenn)
	db 0
	db 42 ; level
	db 5, 3 ; length
	dw 107 * 10 ; weight
	tx GardevoirDescription ; description
	db 0 ; AI info

DuskullLv9Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx DuskullLv9CardGfx ; gfx
	tx DuskullName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw DUSKULL_LV9
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx HauntName ; name
	tx HauntDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw DuskullHauntEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx DarkMindName ; name
	tx DarkMindDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw DuskullDarkMindEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 10
	db ATK_ANIM_DARK_MIND ; animation

	db 1 ; retreat cost
	db WR_DARKNESS ; weakness
	db WR_FIGHTING ; resistance
	tx RequiemName ; category
	db 148 ; Pokedex number (Hoenn)
	db 0
	db 9 ; level
	db 2, 7 ; length
	dw 33 * 10 ; weight
	tx DuskullLv9Description ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

DuskullLv18Card:
	db TYPE_PKMN_PSYCHIC ; type
	gfx DuskullLv18CardGfx ; gfx
	tx DuskullName ; name
	db CIRCLE ; rarity
	db LABORATORY | FOSSIL ; sets
	dw DUSKULL_LV18
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SurpriseName ; name
	tx SurpriseDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw DuskullSurpriseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	; attack 2
	energy PSYCHIC, 1 ; energies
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

	db 1 ; retreat cost
	db WR_DARKNESS ; weakness
	db WR_FIGHTING ; resistance
	tx RequiemName ; category
	db 148 ; Pokedex number (Hoenn)
	db 0
	db 18 ; level
	db 2, 7 ; length
	dw 33 * 10 ; weight
	tx DuskullLv18Description ; description
	db HAS_EVOLUTION ; AI info

DusclopsCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx DusclopsCardGfx ; gfx
	tx DusclopsName ; name
	db DIAMOND ; rarity
	db LABORATORY | FOSSIL ; sets
	dw DUSCLOPS
	db 70 ; hp
	db STAGE1 ; stage
	tx DuskullName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx JudgementName ; name
	tx JudgementDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw DusclopsJudgementEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_DARK_MIND ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 2 ; energies
	tx RandomCurseName ; name
	tx RandomCurseDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw DusclopsRandomCurseEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_NIGHTMARE ; animation

	db 1 ; retreat cost
	db WR_DARKNESS ; weakness
	db WR_FIGHTING ; resistance
	tx BeckonName ; category
	db 149 ; Pokedex number (Hoenn)
	db 0
	db 26 ; level
	db 5, 3 ; length
	dw 68 * 10 ; weight
	tx DusclopsDescription ; description
	db AI_INFO_BENCH_UTILITY ; AI info

SlakothCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SlakothCardGfx ; gfx
	tx SlakothName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw SLAKOTH
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx ClawName ; name
	tx TailsNoDamageDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_NORMAL ; category
	dw SlakothClawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx SlackOffName ; name
	tx SlackOffDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SlakothSlackOffEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db HEALING_EQUALS_10_HP
	db ATK_ANIM_RECOVER ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx SlackerName ; category
	db 36 ; Pokedex number (Hoenn)
	db 0
	db 8 ; level
	db 2, 7 ; length
	dw 53 * 10 ; weight
	tx SlakothDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

VigorothCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx VigorothCardGfx ; gfx
	tx VigorothName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw VIGOROTH
	db 70 ; hp
	db STAGE1 ; stage
	tx SlakothName ; pre-evo name

	; attack 1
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

	; attack 2
	energy COLORLESS, 3 ; energies
	tx RageName ; name
	tx VigorothsRageDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_PLUS ; category
	dw VigorothRageEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx WildMonkeyName ; category
	db 37 ; Pokedex number (Hoenn)
	db 0
	db 36 ; level
	db 4, 7 ; length
	dw 103 * 10 ; weight
	tx VigorothDescription ; description
	db HAS_EVOLUTION ; AI info

NosepassCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx NosepassCardGfx ; gfx
	tx NosepassName ; name
	db STAR ; rarity
	db RUINS | GB ; sets
	dw NOSEPASS
	db 60 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx InvisibleHandName ; name
	tx InvisibleHandDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw NosepassInvisibleHandEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx RepulsionName ; name
	tx RepulsionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw NosepassRepulsionEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WHIRLWIND ; animation

	db 1 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx CompassName ; category
	db 60 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 3, 3 ; length
	dw 214 * 10 ; weight
	tx NosepassDescription ; description
	db 0 ; AI info

SlakingCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SlakingCardGfx ; gfx
	tx SlakingName ; name
	db STAR ; rarity
	db EVOLUTION | JUNGLE ; sets
	dw SLAKING
	db 120 ; hp
	db STAGE2 ; stage
	tx VigorothName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx LazyName ; name
	tx LazyDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SlakingLazyEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db POKE_BODY
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 4 ; energies
	tx CriticalMoveName ; name
	tx CriticalMoveDescription ; description
	dw NONE ; description (cont)
	db 100 ; damage
	db DAMAGE_NORMAL ; category
	dw SlakingCriticalMoveEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_HIT ; animation

	db 3 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx LazyName ; category
	db 38 ; Pokedex number (Hoenn)
	db 0
	db 40 ; level
	db 6, 7 ; length
	dw 288 * 10 ; weight
	tx SlakingDescription ; description
	db 0 ; AI info

PoochyenaCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx PoochyenaCardGfx ; gfx
	tx PoochyenaName ; name
	db CIRCLE ; rarity
	db LABORATORY | JUNGLE ; sets
	dw POOCHYENA
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy DARKNESS, 1 ; energies
	tx ShadowBindName ; name
	tx ShadowBindDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw PoochyenaShadowBindEffectCommands ; effect commands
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
	db 13 ; level
	db 1, 8 ; length
	dw 30 * 10 ; weight
	tx PoochyenaDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

MightyenaCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx MightyenaCardGfx ; gfx
	tx MightyenaName ; name
	db DIAMOND ; rarity
	db LABORATORY | JUNGLE ; sets
	dw MIGHTYENA
	db 70 ; hp
	db STAGE1 ; stage
	tx PoochyenaName ; pre-evo name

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
	energy DARKNESS, 1, COLORLESS, 2 ; energies
	tx AmbushName ; name
	tx AmbushDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_PLUS ; category
	dw MightyenaAmbushEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx BiteName ; category
	db 11 ; Pokedex number (Hoenn)
	db 0
	db 27 ; level
	db 3, 3 ; length
	dw 82 * 10 ; weight
	tx MightyenaDescription ; description
	db 0 ; AI info

ZigzagoonCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx ZigzagoonCardGfx ; gfx
	tx ZigzagoonName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw ZIGZAGOON
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FurySwipesName ; name
	tx MudkipsFurySwipesDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw ZigzagoonFurySwipesEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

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
	tx TinyRaccoonName ; category
	db 12 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 1, 4 ; length
	dw 39 * 10 ; weight
	tx ZigzagoonDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

LinooneCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx LinooneCardGfx ; gfx
	tx LinooneName ; name
	db STAR ; rarity
	db LABORATORY | JUNGLE ; sets
	dw LINOONE
	db 70 ; hp
	db STAGE1 ; stage
	tx ZigzagoonName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SeekOutName ; name
	tx SeekOutDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw LinooneSeekOutEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx ContinuousHeadbuttName ; name
	tx ContinuousHeadbuttDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_X ; category
	dw LinooneContinuousHeadbuttEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx RushingName ; category
	db 13 ; Pokedex number (Hoenn)
	db 0
	db 34 ; level
	db 1, 8 ; length
	dw 72 * 10 ; weight
	tx LinooneDescription ; description
	db 0 ; AI info

SkittyLv14Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SkittyLv14CardGfx ; gfx
	tx SkittyName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | GB ; sets
	dw SKITTY_LV14
	db 40 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx MinorErrandRunningName ; name
	tx MinorErrandDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw SkittyMinorErrandEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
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

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx KittenName ; category
	db 61 ; Pokedex number (Hoenn)
	db 0
	db 14 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx SkittyLv14Description ; description
	db HAS_EVOLUTION ; AI info

SkittyLv15Card:
	db TYPE_PKMN_COLORLESS ; type
	gfx SkittyLv15CardGfx ; gfx
	tx SkittyName ; name
	db CIRCLE ; rarity
	db MYSTERY | JUNGLE ; sets
	dw SKITTY_LV15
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
	energy COLORLESS, 2 ; energies
	tx LungeName ; name
	tx TailsNoDamageDescription ; description
	dw NONE ; description (cont)
	db 30 ; damage
	db DAMAGE_NORMAL ; category
	dw SkittyLungeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx KittenName ; category
	db 61 ; Pokedex number (Hoenn)
	db 0
	db 15 ; level
	db 2, 0 ; length
	dw 24 * 10 ; weight
	tx SkittyLv15Description ; description
	db HAS_EVOLUTION ; AI info

DelcattyCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DelcattyCardGfx ; gfx
	tx DelcattyName ; name
	db DIAMOND ; rarity
	db MYSTERY | JUNGLE ; sets
	dw DELCATTY
	db 70 ; hp
	db STAGE1 ; stage
	tx SkittyName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx EnergyDrawName ; name
	tx EnergyDrawDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw DelcattyEnergyDrawEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
	tx MaxEnergySourceName ; name
	tx MaxEnergySourceDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw DelcattyMaxEnergySourceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_HIT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx PrimName ; category
	db 62 ; Pokedex number (Hoenn)
	db 0
	db 25 ; level
	db 3, 7 ; length
	dw 72 * 10 ; weight
	tx DelcattyDescription ; description
	db 0 ; AI info

TaillowCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx TaillowCardGfx ; gfx
	tx TaillowName ; name
	db CIRCLE ; rarity
	db SKY_PILLAR | NONE ; sets
	dw TAILLOW
	db 40 ; hp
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
	energy COLORLESS, 2 ; energies
	tx WingAttackName ; name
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
	db WR_FIGHTING ; resistance
	tx TinySwallowName ; category
	db 25 ; Pokedex number (Hoenn)
	db 0
	db 10 ; level
	db 1, 0 ; length
	dw 5 * 10 ; weight
	tx TaillowDescription ; description
	db AI_INFO_UNK_03 | HAS_EVOLUTION ; AI info

SwellowCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx SwellowCardGfx ; gfx
	tx SwellowName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | JUNGLE ; sets
	dw SWELLOW
	db 70 ; hp
	db STAGE1 ; stage
	tx TaillowName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx DriveOffName ; name
	tx DriveOffDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db POKEMON_POWER ; category
	dw SwellowDriveOffEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PKMN_POWER_1 ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx WingAttackName ; name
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

	db 0 ; retreat cost
	db WR_LIGHTNING ; weakness
	db WR_FIGHTING ; resistance
	tx SwallowName ; category
	db 26 ; Pokedex number (Hoenn)
	db 0
	db 28 ; level
	db 2, 4 ; length
	dw 44 * 10 ; weight
	tx SwellowDescription ; description
	db AI_INFO_BENCH_UTILITY ; AI info

ZangooseCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx ZangooseCardGfx ; gfx
	tx ZangooseName ; name
	db DIAMOND ; rarity
	db MYSTERY | JUNGLE ; sets
	dw ZANGOOSE
	db 70 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PoisonResistanceName ; name
	tx PoisonResistanceDescription ; description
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
	tx TargetSlashName ; name
	tx TargetSlashDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw ZangooseTargetSlashEffectCommands ; effect commands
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
	db EXTRA_ATTACKS_ZANGOOSE ; extra attacks
	db 32 ; level
	db 4, 3 ; length
	dw 89 * 10 ; weight
	tx ZangooseDescription ; description
	db 0 ; AI info

EeveeCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx EeveeCardGfx ; gfx
	tx EeveeName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw EEVEE
	db 50 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx SignsofEvolutionName ; name
	tx EeveesSignsOfEvolutionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw EeveeSignsOfEvolutionEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 1 ; energies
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

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx EvolutionName ; category
	db 133 ; Pokedex number
	db 0
	db 12 ; level
	db 1, 0 ; length
	dw 14 * 10 ; weight
	tx EeveeDescription ; description
	db AI_INFO_BENCH_UTILITY | HAS_EVOLUTION ; AI info

DratiniCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx DratiniCardGfx ; gfx
	tx DratiniName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw DRATINI
	db 40 ; hp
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
	db NONE ; weakness
	db WR_PSYCHIC ; resistance
	tx DragonName ; category
	db 147 ; Pokedex number
	db 0
	db 10 ; level
	db 5, 11 ; length
	dw 7 * 10 ; weight
	tx DratiniDescription ; description
	db AI_INFO_ENCOURAGE_EVO | HAS_EVOLUTION ; AI info

GrassEnergyCard:
	db TYPE_ENERGY_GRASS ; type
	gfx GrassEnergyCardGfx ; gfx
	tx GrassEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw GRASS_ENERGY
	dw GrassEnergyEffectCommands ; effect commands
	tx GrassEnergyDescription ; description
	dw NONE ; description (cont)

FireEnergyCard:
	db TYPE_ENERGY_FIRE ; type
	gfx FireEnergyCardGfx ; gfx
	tx FireEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw FIRE_ENERGY
	dw FireEnergyEffectCommands ; effect commands
	tx FireEnergyDescription ; description
	dw NONE ; description (cont)

WaterEnergyCard:
	db TYPE_ENERGY_WATER ; type
	gfx WaterEnergyCardGfx ; gfx
	tx WaterEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw WATER_ENERGY
	dw WaterEnergyEffectCommands ; effect commands
	tx WaterEnergyDescription ; description
	dw NONE ; description (cont)

LightningEnergyCard:
	db TYPE_ENERGY_LIGHTNING ; type
	gfx LightningEnergyCardGfx ; gfx
	tx LightningEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw LIGHTNING_ENERGY
	dw LightningEnergyEffectCommands ; effect commands
	tx LightningEnergyDescription ; description
	dw NONE ; description (cont)

FightingEnergyCard:
	db TYPE_ENERGY_FIGHTING ; type
	gfx FightingEnergyCardGfx ; gfx
	tx FightingEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw FIGHTING_ENERGY
	dw FightingEnergyEffectCommands ; effect commands
	tx FightingEnergyDescription ; description
	dw NONE ; description (cont)

PsychicEnergyCard:
	db TYPE_ENERGY_PSYCHIC ; type
	gfx PsychicEnergyCardGfx ; gfx
	tx PsychicEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw PSYCHIC_ENERGY
	dw PsychicEnergyEffectCommands ; effect commands
	tx PsychicEnergyDescription ; description
	dw NONE ; description (cont)

StevensAdviceCard:
	db TYPE_TRAINER ; type
	gfx StevensAdviceCardGfx ; gfx
	tx StevensAdviceName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw STEVENS_ADVICE
	dw StevensAdviceEffectCommands ; effect commands
	tx StevensAdviceDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

CopycatCard:
	db TYPE_TRAINER ; type
	gfx CopycatCardGfx ; gfx
	tx CopycatName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw COPYCAT
	dw CopycatEffectCommands ; effect commands
	tx CopycatDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

TvReporterCard:
	db TYPE_TRAINER ; type
	gfx TvReporterCardGfx ; gfx
	tx TvReporterName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw TV_REPORTER
	dw TvReporterEffectCommands ; effect commands
	tx TvReporterDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

MrBrineysCompassionCard:
	db TYPE_TRAINER ; type
	gfx MrBrineysCompassionCardGfx ; gfx
	tx MrBrineysCompassionName ; name
	db DIAMOND ; rarity
	db MYSTERY | FOSSIL ; sets
	dw MR_BRINEYS_COMPASSION
	dw MrBrineysCompassionEffectCommands ; effect commands
	tx MrBrineysCompassionDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

DesertShamanCard:
	db TYPE_TRAINER ; type
	gfx DesertShamanCardGfx ; gfx
	tx DesertShamanName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw DESERT_SHAMAN
	dw DesertShamanEffectCommands ; effect commands
	tx DesertShamanDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

MagneticStormCard:
	db TYPE_TRAINER ; type
	gfx MagneticStormCardGfx ; gfx
	tx MagneticStormName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw MAGNETIC_STORM
	dw MagneticStormEffectCommands ; effect commands
	tx MagneticStormDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

ElmsTrainingMethodCard:
	db TYPE_TRAINER ; type
	gfx ElmsTrainingMethodCardGfx ; gfx
	tx ElmsTrainingMethodName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw ELMS_TRAINING_METHOD
	dw ElmsTrainingMethodEffectCommands ; effect commands
	tx ElmsTrainingMethodDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

RareCandyCard:
	db TYPE_TRAINER ; type
	gfx RareCandyCardGfx ; gfx
	tx RareCandyName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw RARE_CANDY
	dw RareCandyEffectCommands ; effect commands
	tx RareCandyDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

ClawFossilCard:
	db TYPE_TRAINER ; type
	gfx ClawFossilCardGfx ; gfx
	tx ClawFossilName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw CLAW_FOSSIL
	dw FossilEffectCommands ; effect commands
	tx ClawFossilDescription ; description
	tx ClawFossilDescriptionCont ; description (cont)
	db TRAINER_ITEM ; Trainer kind

MysteriousFossilCard:
	db TYPE_TRAINER ; type
	gfx MysteriousFossilCardGfx ; gfx
	tx MysteriousFossilName ; name
	db CIRCLE ; rarity
	db RUINS | FOSSIL ; sets
	dw MYSTERIOUS_FOSSIL
	dw FossilEffectCommands ; effect commands
	tx MysteriousFossilDescription ; description
	tx MysteriousFossilDescriptionCont ; description (cont)
	db TRAINER_ITEM ; Trainer kind

EnergyRestoreCard:
	db TYPE_TRAINER ; type
	gfx EnergyRestoreCardGfx ; gfx
	tx EnergyRestoreName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw ENERGY_RESTORE
	dw EnergyRestoreEffectCommands ; effect commands
	tx EnergyRestoreDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

LadyOutingCard:
	db TYPE_TRAINER ; type
	gfx LadyOutingCardGfx ; gfx
	tx LadyOutingName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw LADY_OUTING
	dw LadyOutingEffectCommands ; effect commands
	tx LadyOutingDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

EnergySearchCard:
	db TYPE_TRAINER ; type
	gfx EnergySearchCardGfx ; gfx
	tx EnergySearchName ; name
	db CIRCLE ; rarity
	db EVOLUTION | FOSSIL ; sets
	dw ENERGY_SEARCH
	dw EnergySearchEffectCommands ; effect commands
	tx EnergySearchDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

EnergyRemoval2Card:
	db TYPE_TRAINER ; type
	gfx EnergyRemoval2CardGfx ; gfx
	tx EnergyRemoval2Name ; name
	db CIRCLE ; rarity
	db MYSTERY | NONE ; sets
	dw ENERGY_REMOVAL_2
	dw EnergyRemoval2EffectCommands ; effect commands
	tx EnergyRemoval2Description ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

WarpPointCard:
	db TYPE_TRAINER ; type
	gfx WarpPointCardGfx ; gfx
	tx WarpPointName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw WARP_POINT
	dw WarpPointEffectCommands ; effect commands
	tx WarpPointDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

SwitchCard:
	db TYPE_TRAINER ; type
	gfx SwitchCardGfx ; gfx
	tx SwitchName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw SWITCH
	dw SwitchEffectCommands ; effect commands
	tx SwitchDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

PokemonNurseCard:
	db TYPE_TRAINER ; type
	gfx PokemonNurseCardGfx ; gfx
	tx PokemonNurseName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw POKEMON_NURSE
	dw PokemonNurseEffectCommands ; effect commands
	tx PokemonNurseDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

PokeBallCard:
	db TYPE_TRAINER ; type
	gfx PokeBallCardGfx ; gfx
	tx PokeBallName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | JUNGLE ; sets
	dw POKE_BALL
	dw PokeBallEffectCommands ; effect commands
	tx PokeBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

SuperScoopUpCard:
	db TYPE_TRAINER ; type
	gfx SuperScoopUpCardGfx ; gfx
	tx SuperScoopUpName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw SUPER_SCOOP_UP
	dw SuperScoopUpEffectCommands ; effect commands
	tx SuperScoopUpDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

OracleCard:
	db TYPE_TRAINER ; type
	gfx OracleCardGfx ; gfx
	tx OracleName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw ORACLE
	dw OracleEffectCommands ; effect commands
	tx OracleDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

PokenavCard:
	db TYPE_TRAINER ; type
	gfx PokenavCardGfx ; gfx
	tx PokenavName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw POKENAV
	dw PokenavEffectCommands ; effect commands
	tx PokenavDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

StrengthCharmCard:
	db TYPE_TRAINER ; type
	gfx StrengthCharmCardGfx ; gfx
	tx StrengthCharmName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw STRENGTH_CHARM
	dw StrengthCharmEffectCommands ; effect commands
	tx StrengthCharmDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

LumBerryCard:
	db TYPE_TRAINER ; type
	gfx LumBerryCardGfx ; gfx
	tx LumBerryName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw LUM_BERRY
	dw LumBerryEffectCommands ; effect commands
	tx LumBerryDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

DualBallCard:
	db TYPE_TRAINER ; type
	gfx DualBallCardGfx ; gfx
	tx DualBallName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw DUAL_BALL
	dw DualBallEffectCommands ; effect commands
	tx DualBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

PokemonReversalCard:
	db TYPE_TRAINER ; type
	gfx PokemonReversalCardGfx ; gfx
	tx PokemonReversalName ; name
	db CIRCLE ; rarity
	db EVOLUTION | NONE ; sets
	dw POKEMON_REVERSAL
	dw PokemonReversalEffectCommands ; effect commands
	tx PokemonReversalDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

WallysTrainingCard:
	db TYPE_TRAINER ; type
	gfx WallysTrainingCardGfx ; gfx
	tx WallysTrainingName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw WALLYS_TRAINING
	dw WallysTrainingEffectCommands ; effect commands
	tx WallysTrainingDescription ; description
	tx DevolutionSprayDescriptionCont ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

PotionCard:
	db TYPE_TRAINER ; type
	gfx PotionCardGfx ; gfx
	tx PotionName ; name
	db CIRCLE ; rarity
	db COLOSSEUM | NONE ; sets
	dw POTION
	dw PotionEffectCommands ; effect commands
	tx PotionDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

EnergySwitchCard:
	db TYPE_TRAINER ; type
	gfx EnergySwitchCardGfx ; gfx
	tx EnergySwitchName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw ENERGY_SWITCH
	dw EnergySwitchEffectCommands ; effect commands
	tx EnergySwitchDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

DoubleFullHealCard:
	db TYPE_TRAINER ; type
	gfx DoubleFullHealCardGfx ; gfx
	tx DoubleFullHealName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw DOUBLE_FULL_HEAL
	dw DoubleFullHealEffectCommands ; effect commands
	tx DoubleFullHealDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

CrystalShardCard:
	db TYPE_TRAINER ; type
	gfx CrystalShardCardGfx ; gfx
	tx CrystalShardName ; name
	db DIAMOND ; rarity
	db COLOSSEUM | NONE ; sets
	dw CRYSTAL_SHARD
	dw CrystalShardEffectCommands ; effect commands
	tx CrystalShardDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

UndergroundExpeditionCard:
	db TYPE_TRAINER ; type
	gfx UndergroundExpeditionCardGfx ; gfx
	tx UndergroundExpeditionName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw UNDERGROUND_EXPEDITION
	dw UndergroundExpeditionEffectCommands ; effect commands
	tx UndergroundExpeditionDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

FriendBallCard:
	db TYPE_TRAINER ; type
	gfx FriendBallCardGfx ; gfx
	tx FriendBallName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw FRIEND_BALL
	dw FriendBallEffectCommands ; effect commands
	tx FriendBallDescription ; description
	dw NONE ; description (cont)
	db TRAINER_ITEM ; Trainer kind

LanettesNetSearchCard:
	db TYPE_TRAINER ; type
	gfx LanettesNetSearchCardGfx ; gfx
	tx LanettesNetSearchName ; name
	db CIRCLE ; rarity
	db LABORATORY | FOSSIL ; sets
	dw LANETTES_NET_SEARCH
	dw LanettesNetSearchEffectCommands ; effect commands
	tx LanettesNetSearchDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

TownVolunteersCard:
	db TYPE_TRAINER ; type
	gfx TownVolunteersCardGfx ; gfx
	tx TownVolunteersName ; name
	db CIRCLE ; rarity
	db LABORATORY | FOSSIL ; sets
	dw TOWN_VOLUNTEERS
	dw TownVolunteersEffectCommands ; effect commands
	tx TownVolunteersDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

; ---- cards added by this hack ----

; reuses Scyther's existing artwork; point gfx at a new image to give it its own
OranBerryCard:
	db TYPE_TRAINER ; type
	gfx OranBerryCardGfx ; gfx
	tx OranBerryName ; name
	db DIAMOND ; rarity
	db EVOLUTION | NONE ; sets
	dw ORAN_BERRY
	dw OranBerryEffectCommands ; effect commands
	tx OranBerryDescription ; description
	dw NONE ; description (cont)
	db TRAINER_TOOL ; Trainer kind

ProfessorBirchCard:
	db TYPE_TRAINER ; type
	gfx ProfessorBirchCardGfx ; gfx
	tx ProfessorBirchName ; name
	db DIAMOND ; rarity
	db MYSTERY | NONE ; sets
	dw PROFESSOR_BIRCH
	dw ProfessorBirchEffectCommands ; effect commands
	tx ProfessorBirchDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

DesertRuinsCard:
	db TYPE_TRAINER ; type
	gfx DesertRuinsCardGfx ; gfx
	tx DesertRuinsName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw DESERT_RUINS
	dw DesertRuinsEffectCommands ; effect commands
	tx DesertRuinsDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

ProfessorOaksResearchCard:
	db TYPE_TRAINER ; type
	gfx ProfessorOaksResearchCardGfx ; gfx
	tx ProfessorOaksResearchName ; name
	db CIRCLE ; rarity
	db LABORATORY | NONE ; sets
	dw PROFESSOR_OAKS_RESEARCH
	dw ProfessorOaksResearchEffectCommands ; effect commands
	tx ProfessorOaksResearchDescription ; description
	dw NONE ; description (cont)
	db TRAINER_SUPPORTER ; Trainer kind

MetalEnergyCard:
	db TYPE_ENERGY_METAL ; type
	gfx MetalEnergyCardGfx ; gfx
	tx MetalEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw METAL_ENERGY
	dw MetalEnergyEffectCommands ; effect commands
	tx MetalEnergyDescription ; description
	dw NONE ; description (cont)

DarknessEnergyCard:
	db TYPE_ENERGY_DARKNESS ; type
	gfx DarknessEnergyCardGfx ; gfx
	tx DarknessEnergyName ; name
	db CIRCLE ; rarity
	db ENERGY | NONE ; sets
	dw DARKNESS_ENERGY
	dw DarknessEnergyEffectCommands ; effect commands
	tx DarknessEnergyDescription ; description
	dw NONE ; description (cont)

ChanseyExCard:
	db TYPE_PKMN_COLORLESS ; type
	gfx ChanseyExCardGfx ; gfx
	tx ChanseyExName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw CHANSEY_EX
	db 120 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
	tx HealingEggName ; name
	tx HealingEggDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw ChanseyExHealingEggEffectCommands ; effect commands
	db NONE ; flags 1
	db HEAL_USER ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 3 ; energies
	tx DoubleEdgeName ; name
	tx ChanseyExDoubleEdgeDescription ; description
	dw NONE ; description (cont)
	db 80 ; damage
	db DAMAGE_NORMAL ; category
	dw ChanseyExDoubleEdgeEffectCommands ; effect commands
	db HIGH_RECOIL ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 60
	db ATK_ANIM_HIT_RECOIL ; animation

	db 3 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx EggName ; category
	db 113 ; Pokedex number
	db 0
	db 60 ; level
	db 3, 7 ; length
	dw 76 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

ElectabuzzExCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx ElectabuzzExCardGfx ; gfx
	tx ElectabuzzExName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw ELECTABUZZ_EX
	db 90 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
	tx ThundershockName ; name
	tx MayInflictParalysisDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw ElectabuzzThundershockEffectCommands ; effect commands
	db INFLICT_PARALYSIS ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_THUNDERSHOCK ; animation

	; attack 2
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx QuickAttackName ; name
	tx ElectabuzzExQuickAttackDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_PLUS ; category
	dw ElectabuzzExQuickAttackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	db 2 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_METAL ; resistance
	tx ElectricName ; category
	db 125 ; Pokedex number
	db 0
	db 45 ; level
	db 3, 7 ; length
	dw 66 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

HitmonchanExCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx HitmonchanExCardGfx ; gfx
	tx HitmonchanExName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw HITMONCHAN_EX
	db 90 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
	tx SteadyPunchName ; name
	tx HitmonchanExSteadyPunchDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw HitmonchanExSteadyPunchEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PUNCH ; animation

	; attack 2
	energy FIGHTING, 2, COLORLESS, 1 ; energies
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

	db 2 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx PunchingName ; category
	db 107 ; Pokedex number
	db 0
	db 45 ; level
	db 4, 7 ; length
	dw 111 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

LaprasExCard:
	db TYPE_PKMN_WATER ; type
	gfx LaprasExCardGfx ; gfx
	tx LaprasExName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw LAPRAS_EX
	db 110 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy WATER, 1 ; energies
	tx EnergyBallName ; name
	tx EnergyBallDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_PLUS ; category
	dw LaprasExEnergyBallEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_WATER_GUN ; animation

	; attack 2
	energy WATER, 2, COLORLESS, 1 ; energies
	tx ConfuseRayName ; name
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

	db 3 ; retreat cost
	db WR_LIGHTNING ; weakness
	db NONE ; resistance
	tx TransportName ; category
	db 131 ; Pokedex number
	db 0
	db 55 ; level
	db 8, 2 ; length
	dw 485 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

MewtwoExCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx MewtwoExCardGfx ; gfx
	tx MewtwoExName ; name
	db STAR ; rarity
	db MYSTERY | NONE ; sets
	dw MEWTWO_EX
	db 100 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy PSYCHIC, 1 ; energies
	tx EnergyAbsorptionName ; name
	tx MewtwoExEnergyAbsorptionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw MewtwoEnergyAbsorptionEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy PSYCHIC, 2, COLORLESS, 1 ; energies
	tx PsyburnName ; name
	dw NONE ; description
	dw NONE ; description (cont)
	db 60 ; damage
	db DAMAGE_NORMAL ; category
	dw NONE ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 3 ; retreat cost
	db WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx GeneticName ; category
	db 150 ; Pokedex number
	db 0
	db 50 ; level
	db 6, 7 ; length
	dw 269 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

ScytherExCard:
	db TYPE_PKMN_GRASS ; type
	gfx ScytherExCardGfx ; gfx
	tx ScytherExName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw SCYTHER_EX
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy GRASS, 1 ; energies
	tx AgilityName ; name
	tx ScytherExAgilityDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_NORMAL ; category
	dw RaichuAgilityEffectCommands ; effect commands
	db NONE ; flags 1
	db NULLIFY_OR_WEAKEN_ATTACK ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_QUICK_ATTACK ; animation

	; attack 2
	energy GRASS, 2, COLORLESS, 1 ; energies
	tx SlashName ; name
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

	db 1 ; retreat cost
	db WR_FIRE ; weakness
	db WR_FIGHTING ; resistance
	tx MantisName ; category
	db 123 ; Pokedex number
	db 0
	db 40 ; level
	db 4, 11 ; length
	dw 123 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

SneaselExCard:
	db TYPE_PKMN_DARKNESS ; type
	gfx SneaselExCardGfx ; gfx
	tx SneaselExName ; name
	db STAR ; rarity
	db PROMOTIONAL | NONE ; sets
	dw SNEASEL_EX
	db 80 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

	; attack 1
	energy DARKNESS, 1 ; energies
	tx DoubleScratchName ; name
	tx DoubleScratchDescription ; description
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
	energy DARKNESS, 2, COLORLESS, 1 ; energies
	tx BeatUpName ; name
	tx BeatUpDescription ; description
	dw NONE ; description (cont)
	db 20 ; damage
	db DAMAGE_X ; category
	dw SneaselExBeatUpEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db WR_PSYCHIC ; resistance
	tx SharpClawName ; category
	db 215 ; Pokedex number (National)
	db 0
	db 40 ; level
	db 2, 11 ; length
	dw 617 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

AggronExCard:
	db TYPE_PKMN_METAL ; type
	gfx AggronExCardGfx ; gfx
	tx AggronExName ; name
	db STAR ; rarity
	db EVOLUTION | NONE ; sets
	dw AGGRON_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx LaironName ; pre-evo name

	; attack 1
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

	; attack 2
	energy METAL, 2, COLORLESS, 3 ; energies
	tx MetalSurgeName ; name
	tx MetalSurgeDescription ; description
	dw NONE ; description (cont)
	db 50 ; damage
	db DAMAGE_NORMAL ; category
	dw AggronExMetalSurgeEffectCommands ; effect commands
	db DAMAGE_TO_OPPONENT_BENCH ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 20
	db ATK_ANIM_HIT ; animation

	db 4 ; retreat cost
	db WR_FIGHTING | WR_FIRE ; weakness
	db WR_GRASS ; resistance
	tx IronArmorName ; category
	db 72 ; Pokedex number (Hoenn)
	db 0
	db 75 ; level
	db 6, 11 ; length
	dw 794 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

GardevoirExCard:
	db TYPE_PKMN_PSYCHIC ; type
	gfx GardevoirExCardGfx ; gfx
	tx GardevoirExName ; name
	db STAR ; rarity
	db PROMOTIONAL | NONE ; sets
	dw GARDEVOIR_EX
	db 150 ; hp
	db STAGE2 ; stage
	tx KirliaName ; pre-evo name

	; attack 1
	energy PSYCHIC, 1, COLORLESS, 1 ; energies
	tx FeedbackName ; name
	tx FeedbackDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_X ; category
	dw GardevoirExFeedbackEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	; attack 2
	energy PSYCHIC, 1, COLORLESS, 3 ; energies
	tx PsystormName ; name
	tx PsystormDescription ; description
	dw NONE ; description (cont)
	db 10 ; damage
	db DAMAGE_X ; category
	dw GardevoirExPsystormEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_PSYCHIC_HIT ; animation

	db 2 ; retreat cost
	db WR_GRASS | WR_PSYCHIC ; weakness
	db NONE ; resistance
	tx EmbraceName ; category
	db 31 ; Pokedex number (Hoenn)
	db 0
	db 75 ; level
	db 5, 3 ; length
	dw 107 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

RaichuExCard:
	db TYPE_PKMN_LIGHTNING ; type
	gfx RaichuExCardGfx ; gfx
	tx RaichuExName ; name
	db STAR ; rarity
	db LABORATORY | NONE ; sets
	dw RAICHU_EX
	db 100 ; hp
	db STAGE1 ; stage
	tx PikachuName ; pre-evo name

	; attack 1
	energy LIGHTNING, 1 ; energies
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
	energy LIGHTNING, 2, COLORLESS, 1 ; energies
	tx MegaThunderboltName ; name
	tx MegaThunderboltDescription ; description
	dw NONE ; description (cont)
	db 120 ; damage
	db DAMAGE_NORMAL ; category
	dw ZapdosThunderboltEffectCommands ; effect commands
	db NONE ; flags 1
	db DISCARD_ENERGY ; flags 2
	db NONE ; flags 3
	db 9
	db ATK_ANIM_THUNDERBOLT ; animation

	db 1 ; retreat cost
	db WR_FIGHTING ; weakness
	db NONE ; resistance
	tx MouseName ; category
	db 26 ; Pokedex number
	db 0
	db 50 ; level
	db 2, 7 ; length
	dw 66 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

MagmarExCard:
	db TYPE_PKMN_FIRE ; type
	gfx MagmarExCardGfx ; gfx
	tx MagmarExName ; name
	db STAR ; rarity
	db COLOSSEUM | NONE ; sets
	dw MAGMAR_EX
	db 90 ; hp
	db BASIC ; stage
	dw NONE ; pre-evo name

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
	energy FIRE, 2, COLORLESS, 1 ; energies
	tx SuperSingeName ; name
	tx InflictBurnDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_NORMAL ; category
	dw MagmarExSuperSingeEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_BIG_FLAME ; animation

	db 2 ; retreat cost
	db WR_WATER ; weakness
	db NONE ; resistance
	tx SpitfireName ; category
	db 126 ; Pokedex number
	db 0
	db 45 ; level
	db 4, 3 ; length
	dw 98 * 10 ; weight
	tx PokemonExRuleDescription ; description
	db 0 ; AI info

RainbowEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx RainbowEnergyCardGfx ; gfx
	tx RainbowEnergyName ; name
	db STAR ; rarity
	db ENERGY | NONE ; sets
	dw RAINBOW_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx RainbowEnergyDescription ; description
	dw NONE ; description (cont)

MultiEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx MultiEnergyCardGfx ; gfx
	tx MultiEnergyName ; name
	db STAR ; rarity
	db ENERGY | NONE ; sets
	dw MULTI_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx MultiEnergyDescription ; description
	dw NONE ; description (cont)

BoostEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx BoostEnergyCardGfx ; gfx
	tx BoostEnergyName ; name
	db DIAMOND ; rarity
	db ENERGY | NONE ; sets
	dw BOOST_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx BoostEnergyDescription ; description
	dw NONE ; description (cont)

WarpEnergyCard:
	db TYPE_ENERGY_DOUBLE_COLORLESS ; type (what it provides is in SpecialEnergyTable)
	gfx WarpEnergyCardGfx ; gfx
	tx WarpEnergyName ; name
	db DIAMOND ; rarity
	db ENERGY | NONE ; sets
	dw WARP_ENERGY
	dw DoubleColorlessEnergyEffectCommands ; effect commands
	tx WarpEnergyDescription ; description
	dw NONE ; description (cont)

HighPressureSystemCard:
	db TYPE_TRAINER ; type
	gfx HighPressureSystemCardGfx ; gfx
	tx HighPressureSystemName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw HIGH_PRESSURE_SYSTEM
	dw DesertRuinsEffectCommands ; effect commands
	tx HighPressureSystemDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

LowPressureSystemCard:
	db TYPE_TRAINER ; type
	gfx LowPressureSystemCardGfx ; gfx
	tx LowPressureSystemName ; name
	db DIAMOND ; rarity
	db SKY_PILLAR | NONE ; sets
	dw LOW_PRESSURE_SYSTEM
	dw DesertRuinsEffectCommands ; effect commands
	tx LowPressureSystemDescription ; description
	dw NONE ; description (cont)
	db TRAINER_STADIUM ; Trainer kind

RootFossilCard:
	db TYPE_TRAINER ; type
	gfx RootFossilCardGfx ; gfx
	tx RootFossilName ; name
	db CIRCLE ; rarity
	db RUINS | NONE ; sets
	dw ROOT_FOSSIL
	dw FossilEffectCommands ; effect commands
	tx RootFossilDescription ; description
	tx RootFossilDescriptionCont ; description (cont)
	db TRAINER_ITEM ; Trainer kind

AnorithLv24Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx AnorithLv24CardGfx ; gfx
	tx AnorithName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANORITH_LV24
	db 80 ; hp
	db STAGE1 ; stage
	tx ClawFossilName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx FastEvolutionName ; name
	tx FastEvolutionDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw AnorithFastEvolutionEffectCommands ; effect commands
	db DRAW_CARD ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy FIGHTING, 1, COLORLESS, 1 ; energies
	tx PierceName ; name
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
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx OldShrimpName ; category
	db 127 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 2, 4 ; length
	dw 28 * 10 ; weight
	tx AnorithDescription ; description
	db HAS_EVOLUTION ; AI info

AnorithLv26Card:
	db TYPE_PKMN_FIGHTING ; type
	gfx AnorithLv26CardGfx ; gfx
	tx AnorithName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw ANORITH_LV26
	db 80 ; hp
	db STAGE1 ; stage
	tx ClawFossilName ; pre-evo name

	; attack 1
	energy FIGHTING, 1 ; energies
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
	energy COLORLESS, 3 ; energies
	tx DoubleScratchName ; name
	tx CombuskensDoubleKickDescription ; description
	dw NONE ; description (cont)
	db 40 ; damage
	db DAMAGE_X ; category
	dw CombuskenDoubleKickEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_MULTIPLE_SLASH ; animation

	db 2 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx OldShrimpName ; category
	db 127 ; Pokedex number (Hoenn)
	db 0
	db 26 ; level
	db 2, 4 ; length
	dw 28 * 10 ; weight
	tx AnorithDescription ; description
	db HAS_EVOLUTION ; AI info

ArmaldoCard:
	db TYPE_PKMN_FIGHTING ; type
	gfx ArmaldoCardGfx ; gfx
	tx ArmaldoName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw ARMALDO
	db 120 ; hp
	db STAGE2 ; stage
	tx AnorithName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx PrimalVeilName ; name
	tx PrimalVeilDescription ; description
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
	tx BladeArmsName ; name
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

	db 3 ; retreat cost
	db WR_GRASS ; weakness
	db NONE ; resistance
	tx PlateName ; category
	db 128 ; Pokedex number (Hoenn)
	db 0
	db 52 ; level
	db 4, 11 ; length
	dw 150 * 10 ; weight
	tx ArmaldoDescription ; description
	db 0 ; AI info

LileepLv22Card:
	db TYPE_PKMN_GRASS ; type
	gfx LileepLv22CardGfx ; gfx
	tx LileepName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw LILEEP_LV22
	db 80 ; hp
	db STAGE1 ; stage
	tx RootFossilName ; pre-evo name

	; attack 1
	energy COLORLESS, 1 ; energies
	tx InfluenceName ; name
	tx InfluenceDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db RESIDUAL ; category
	dw LileepInfluenceEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_GLOW_EFFECT ; animation

	; attack 2
	energy COLORLESS, 2 ; energies
	tx TimeSpiralName ; name
	tx TimeSpiralDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw LileepTimeSpiralEffectCommands ; effect commands
	db NONE ; flags 1
	db NONE ; flags 2
	db SPECIAL_AI_HANDLING ; flags 3
	db 0
	db ATK_ANIM_NONE ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx SeaLilyName ; category
	db 125 ; Pokedex number (Hoenn)
	db 0
	db 22 ; level
	db 3, 3 ; length
	dw 53 * 10 ; weight
	tx LileepDescription ; description
	db HAS_EVOLUTION ; AI info

LileepLv24Card:
	db TYPE_PKMN_GRASS ; type
	gfx LileepLv24CardGfx ; gfx
	tx LileepName ; name
	db DIAMOND ; rarity
	db RUINS | NONE ; sets
	dw LILEEP_LV24
	db 80 ; hp
	db STAGE1 ; stage
	tx RootFossilName ; pre-evo name

	; attack 1
	energy COLORLESS, 2 ; energies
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
	energy GRASS, 1, COLORLESS, 1 ; energies
	tx HeadbuttName ; name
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

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx SeaLilyName ; category
	db 125 ; Pokedex number (Hoenn)
	db 0
	db 24 ; level
	db 3, 3 ; length
	dw 53 * 10 ; weight
	tx LileepDescription ; description
	db HAS_EVOLUTION ; AI info

CradilyCard:
	db TYPE_PKMN_GRASS ; type
	gfx CradilyCardGfx ; gfx
	tx CradilyName ; name
	db STAR ; rarity
	db RUINS | NONE ; sets
	dw CRADILY
	db 100 ; hp
	db STAGE2 ; stage
	tx LileepName ; pre-evo name

	; attack 1
	energy 0 ; energies
	tx SuperSuctionCupsName ; name
	tx SuperSuctionCupsDescription ; description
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
	tx LurePoisonName ; name
	tx LurePoisonDescription ; description
	dw NONE ; description (cont)
	db 0 ; damage
	db DAMAGE_NORMAL ; category
	dw CradilyLurePoisonEffectCommands ; effect commands
	db INFLICT_POISON ; flags 1
	db SWITCH_OPPONENT_POKEMON ; flags 2
	db NONE ; flags 3
	db 0
	db ATK_ANIM_LURE ; animation

	db 2 ; retreat cost
	db WR_FIRE ; weakness
	db NONE ; resistance
	tx BarnacleName ; category
	db 126 ; Pokedex number (Hoenn)
	db EXTRA_ATTACKS_CRADILY ; extra attacks
	db 48 ; level
	db 4, 11 ; length
	dw 133 * 10 ; weight
	tx CradilyDescription ; description
	db 0 ; AI info
