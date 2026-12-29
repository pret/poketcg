INCLUDE "macros.asm"
INCLUDE "constants.asm"

SECTION "Gfx 1", ROMX

Fonts::

FullWidthFonts::
INCBIN "gfx/fonts/full_width/0_0_katakana.1bpp"
INCBIN "gfx/fonts/full_width/0_1_hiragana.1bpp"
INCBIN "gfx/fonts/full_width/0_2_digits_kanji1.1bpp"
INCBIN "gfx/fonts/full_width/1_kanji2.1bpp"
INCBIN "gfx/fonts/full_width/2_kanji3.1bpp"
INCBIN "gfx/fonts/full_width/3.1bpp"
INCBIN "gfx/fonts/full_width/4.1bpp"

HalfWidthFont::
INCBIN "gfx/fonts/half_width.1bpp"

SymbolsFont::
INCBIN "gfx/fonts/symbols.2bpp"

DuelGraphics::

DuelCardHeaderGraphics::
INCBIN "gfx/duel/card_headers.2bpp"

DuelDmgSgbSymbolGraphics::
INCBIN "gfx/duel/dmg_sgb_symbols.2bpp"

DuelCgbSymbolGraphics::
INCBIN "gfx/duel/cgb_symbols.2bpp", $0, $808

SECTION "Gfx 2", ROMX

INCBIN "gfx/duel/cgb_symbols.2bpp", $808, $8

DuelOtherGraphics::
INCBIN "gfx/duel/other.2bpp"

DuelBoxMessages::
INCBIN "gfx/duel/box_messages.2bpp"

PoisonedSymbolGraphics::
INCBIN "gfx/duel/poisoned_symbol.2bpp"
AsleepSymbolGraphics:: ; right after PoisonedSymbolGraphics
INCBIN "gfx/duel/asleep_symbol.2bpp"
BurnedSymbolGraphics:: ; right after AsleepSymbolGraphics
INCBIN "gfx/duel/burned_symbol.2bpp"
RainbowSymbolGraphics:: ; right after BurnedSymbolGraphics
INCBIN "gfx/duel/rainbow_symbol.2bpp"

CgbDarknessIconGraphics::
INCBIN "gfx/duel/cgb_darkness_icon.2bpp"

DmgSgbEnergyIconGraphics::
INCBIN "gfx/duel/dmg_sgb_energy_icon.2bpp"

CgbEnergyIconGraphics::
INCBIN "gfx/duel/cgb_energy_icon.2bpp"

SECTION "Gfx 3", ROMX

WaterClubTilemap::
	INCBIN "data/maps/tiles/dimensions/water_club.dimensions"
	dw WaterClubPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/water_club.bin.lz"
WaterClubPermissions:
	INCBIN "data/maps/permissions/water_club.bin.lz"

WaterClubCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/water_club.dimensions"
	dw WaterClubCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/water_club.bgmap.lz"
WaterClubCGBPermissions:
	INCBIN "data/maps/permissions/water_club.bin.lz"

LightningClubTilemap::
	INCBIN "data/maps/tiles/dimensions/lightning_club.dimensions"
	dw LightningClubPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/lightning_club.bin.lz"
LightningClubPermissions:
	INCBIN "data/maps/permissions/lightning_club.bin.lz"

LightningClubCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/lightning_club.dimensions"
	dw LightningClubCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/lightning_club.bgmap.lz"
LightningClubCGBPermissions:
	INCBIN "data/maps/permissions/lightning_club.bin.lz"

GrassClubTilemap::
	INCBIN "data/maps/tiles/dimensions/grass_club.dimensions"
	dw GrassClubPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/grass_club.bin.lz"
GrassClubPermissions:
	INCBIN "data/maps/permissions/grass_club.bin.lz"

GrassClubCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/grass_club.dimensions"
	dw GrassClubCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/grass_club.bgmap.lz"
GrassClubCGBPermissions:
	INCBIN "data/maps/permissions/grass_club.bin.lz"

PsychicClubTilemap::
	INCBIN "data/maps/tiles/dimensions/psychic_club.dimensions"
	dw PsychicClubPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/psychic_club.bin.lz"
PsychicClubPermissions:
	INCBIN "data/maps/permissions/psychic_club.bin.lz"

PsychicClubCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/psychic_club.dimensions"
	dw PsychicClubCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/psychic_club.bgmap.lz"
PsychicClubCGBPermissions:
	INCBIN "data/maps/permissions/psychic_club.bin.lz"

ScienceClubTilemap::
	INCBIN "data/maps/tiles/dimensions/science_club.dimensions"
	dw ScienceClubPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/science_club.bin.lz"
ScienceClubPermissions:
	INCBIN "data/maps/permissions/science_club.bin.lz"

ScienceClubCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/science_club.dimensions"
	dw ScienceClubCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/science_club.bgmap.lz"
ScienceClubCGBPermissions:
	INCBIN "data/maps/permissions/science_club.bin.lz"

FireClubTilemap::
	INCBIN "data/maps/tiles/dimensions/fire_club.dimensions"
	dw FireClubPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/fire_club.bin.lz"
FireClubPermissions:
	INCBIN "data/maps/permissions/fire_club.bin.lz"

FireClubCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/fire_club.dimensions"
	dw FireClubCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/fire_club.bgmap.lz"
FireClubCGBPermissions:
	INCBIN "data/maps/permissions/fire_club.bin.lz"

ChallengeHallTilemap::
	INCBIN "data/maps/tiles/dimensions/challenge_hall.dimensions"
	dw ChallengeHallPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/challenge_hall.bin.lz"
ChallengeHallPermissions:
	INCBIN "data/maps/permissions/challenge_hall.bin.lz"

ChallengeHallCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/challenge_hall.dimensions"
	dw ChallengeHallCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/challenge_hall.bgmap.lz"
ChallengeHallCGBPermissions:
	INCBIN "data/maps/permissions/challenge_hall.bin.lz"

PokemonDomeEntranceTilemap::
	INCBIN "data/maps/tiles/dimensions/pokemon_dome_entrance.dimensions"
	dw PokemonDomeEntrancePermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/pokemon_dome_entrance.bin.lz"
PokemonDomeEntrancePermissions:
	INCBIN "data/maps/permissions/pokemon_dome_entrance.bin.lz"

PokemonDomeEntranceCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/pokemon_dome_entrance.dimensions"
	dw PokemonDomeEntranceCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/pokemon_dome_entrance.bgmap.lz"
PokemonDomeEntranceCGBPermissions:
	INCBIN "data/maps/permissions/pokemon_dome_entrance.bin.lz"

PokemonDomeTilemap::
	INCBIN "data/maps/tiles/dimensions/pokemon_dome.dimensions"
	dw PokemonDomePermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/pokemon_dome.bin.lz"
PokemonDomePermissions:
	INCBIN "data/maps/permissions/pokemon_dome.bin.lz"

PokemonDomeCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/pokemon_dome.dimensions"
	dw PokemonDomeCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/pokemon_dome.bgmap.lz"
PokemonDomeCGBPermissions:
	INCBIN "data/maps/permissions/pokemon_dome.bin.lz"

HallOfHonorTilemap::
	INCBIN "data/maps/tiles/dimensions/hall_of_honor.dimensions"
	dw HallOfHonorPermissions
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/hall_of_honor.bin.lz"
HallOfHonorPermissions:
	INCBIN "data/maps/permissions/hall_of_honor.bin.lz"

HallOfHonorCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/hall_of_honor.dimensions"
	dw HallOfHonorCGBPermissions
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/hall_of_honor.bgmap.lz"
HallOfHonorCGBPermissions:
	INCBIN "data/maps/permissions/hall_of_honor.bin.lz"

CardPopCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/card_pop.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/card_pop.bgmap.lz"

CardPopTilemap::
	INCBIN "data/maps/tiles/dimensions/card_pop.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/gb/card_pop.bgmap.lz"

ScienceMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/science_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/science_medal.bgmap.lz"

FireMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/fire_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/fire_medal.bgmap.lz"

WaterMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/water_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/water_medal.bgmap.lz"

LightningMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/lightning_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/lightning_medal.bgmap.lz"

FightingMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/fighting_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/fighting_medal.bgmap.lz"

RockMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/rock_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/rock_medal.bgmap.lz"

PsychicMedalTilemap::
	INCBIN "data/maps/tiles/dimensions/psychic_medal.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/psychic_medal.bgmap.lz"

GameBoyLinkCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/gameboy_link.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/gameboy_link.bgmap.lz"

GameBoyLinkTilemap::
	INCBIN "data/maps/tiles/dimensions/gameboy_link.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/gameboy_link.bin.lz"

GameBoyLinkConnectingCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/gameboy_link_connecting.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/gameboy_link_connecting.bgmap.lz"

GameBoyLinkConnectingTilemap::
	INCBIN "data/maps/tiles/dimensions/gameboy_link_connecting.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/gameboy_link_connecting.bin.lz"

GameBoyPrinterCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/gameboy_printer.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/gameboy_printer.bgmap.lz"

GameBoyPrinterTilemap::
	INCBIN "data/maps/tiles/dimensions/gameboy_printer.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/gameboy_printer.bin.lz"

ColosseumTilemap::
	INCBIN "data/maps/tiles/dimensions/colosseum.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/colosseum.bin.lz"

ColosseumCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/colosseum.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/colosseum.bgmap.lz"

EvolutionTilemap::
	INCBIN "data/maps/tiles/dimensions/evolution.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/evolution.bin.lz"

EvolutionCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/evolution.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/evolution.bgmap.lz"

MysteryTilemap::
	INCBIN "data/maps/tiles/dimensions/mystery.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/mystery.bin.lz"

MysteryCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/mystery.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/mystery.bgmap.lz"

LaboratoryTilemap::
	INCBIN "data/maps/tiles/dimensions/laboratory.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/laboratory.bin.lz"

LaboratoryCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/laboratory.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/laboratory.bgmap.lz"

CharizardIntroTilemap::
	INCBIN "data/maps/tiles/dimensions/charizard_intro.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/charizard_intro.bin.lz"

CharizardIntroCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/charizard_intro.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/charizard_intro.bgmap.lz"

ScytherIntroTilemap::
	INCBIN "data/maps/tiles/dimensions/scyther_intro.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/scyther_intro.bin.lz"

ScytherIntroCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/scyther_intro.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/scyther_intro.bgmap.lz"

AerodactylIntroTilemap::
	INCBIN "data/maps/tiles/dimensions/aerodactyl_intro.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/aerodactyl_intro.bin.lz"

AerodactylIntroCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/aerodactyl_intro.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/aerodactyl_intro.bgmap.lz"

JapaneseTitleScreenTilemap::
	INCBIN "data/maps/tiles/dimensions/japanese_title_screen.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/japanese_title_screen.bin.lz"

JapaneseTitleScreenCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/japanese_title_screen.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/japanese_title_screen.bgmap.lz"

SolidTiles1Tilemap::
	INCBIN "data/maps/tiles/dimensions/solid_tiles_1.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/solid_tiles_1.bgmap.lz"

SolidTiles2Tilemap::
	INCBIN "data/maps/tiles/dimensions/solid_tiles_2.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/solid_tiles_2.bgmap.lz"

SolidTiles3Tilemap::
	INCBIN "data/maps/tiles/dimensions/solid_tiles_3.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/solid_tiles_3.bgmap.lz"

JapaneseTitleScreen2Tilemap::
	INCBIN "data/maps/tiles/dimensions/japanese_title_screen_2.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/japanese_title_screen_2.bin.lz"

JapaneseTitleScreen2CGBTilemap::
	INCBIN "data/maps/tiles/dimensions/japanese_title_screen_2.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/japanese_title_screen_2.bgmap.lz"

SolidTiles4Tilemap::
	INCBIN "data/maps/tiles/dimensions/solid_tiles_4.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/solid_tiles_4.bgmap.lz"

PlayerTilemap::
	INCBIN "data/maps/tiles/dimensions/player.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/player.bin.lz"

OpponentTilemap::
	INCBIN "data/maps/tiles/dimensions/opponent.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/opponent.bin.lz"

TitleScreenTilemap::
	INCBIN "data/maps/tiles/dimensions/title_screen.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/title_screen.bin.lz"

TitleScreenCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/title_screen.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/title_screen.bgmap.lz"

CopyrightTilemap::
	INCBIN "data/maps/tiles/dimensions/copyright.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/copyright.bin.lz"

CopyrightCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/copyright.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/copyright.bgmap.lz"

NintendoTilemap::
	INCBIN "data/maps/tiles/dimensions/nintendo.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/nintendo.bin.lz"

CompaniesTilemap::
	INCBIN "data/maps/tiles/dimensions/companies.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/companies.bin.lz"

IshiharaTilesetGfx::
	dw 77
	INCBIN "gfx/tilesets/ishihara.2bpp"

SolidTiles1::
	dw 4
	INCBIN "gfx/solid_tiles.2bpp"

SolidTiles2::
	dw 4
	INCBIN "gfx/solid_tiles.2bpp"

PlayerGfx::
	dw 36
	INCBIN "gfx/duelists/player.2bpp"

DuelStarGfx::
	dw $2
	INCBIN "gfx/duel/anims/star.2bpp"

DuelPowderGfx::
	dw $1
	INCBIN "gfx/duel/anims/powder.2bpp"

AnimData12::
	frame_table AnimFrameTable3
	frame_data 2, 8, 0, 0
	frame_data 0, 0, 0, 0

SECTION "Gfx 4", ROMX

OverworldMapTiles::
	dw 193
	INCBIN "gfx/overworld_map.2bpp"

MasonLaboratoryTilesetGfx::
	dw 151
	INCBIN "gfx/tilesets/masonlaboratory.2bpp"

ClubEntranceTilesetGfx::
	dw 129
	INCBIN "gfx/tilesets/clubentrance.2bpp"

ClubLobbyTilesetGfx::
	dw 120
	INCBIN "gfx/tilesets/clublobby.2bpp"

FightingClubTilesetGfx::
	dw 99
	INCBIN "gfx/tilesets/fightingclub.2bpp"

RockClubTilesetGfx::
	dw 60
	INCBIN "gfx/tilesets/rockclub.2bpp"

WaterClubTilesetGfx::
	dw 161
	INCBIN "gfx/tilesets/waterclub.2bpp"

GrassClubTilesetGfx::
	dw 87
	INCBIN "gfx/tilesets/grassclub.2bpp"

OWPlayerGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/player.2bpp"

DuelPetalGfx::
	dw $1
	INCBIN "gfx/duel/anims/petal.2bpp"

AnimData2::
	frame_table AnimFrameTable0
	frame_data 5, 16, 0, 0
	frame_data 6, 16, 0, 0
	frame_data 7, 16, 0, 0
	frame_data 6, 16, 0, 0
	frame_data 0, 0, 0, 0

JapaneseTitleScreenDmgPal::
	db 1, %11100100
	db 0

SECTION "Gfx 5", ROMX

LightningClubTilesetGfx::
	dw 131
	INCBIN "gfx/tilesets/lightningclub.2bpp"

PsychicClubTilesetGfx::
	dw 58
	INCBIN "gfx/tilesets/psychicclub.2bpp"

ScienceClubTilesetGfx::
	dw 82
	INCBIN "gfx/tilesets/scienceclub.2bpp"

FireClubTilesetGfx::
	dw 87
	INCBIN "gfx/tilesets/fireclub.2bpp"

ChallengeHallTilesetGfx::
	dw 157
	INCBIN "gfx/tilesets/challengehall.2bpp"

PokemonDomeEntranceTilesetGfx::
	dw 78
	INCBIN "gfx/tilesets/pokemondomeentrance.2bpp"

PokemonDomeTilesetGfx::
	dw 207
	INCBIN "gfx/tilesets/pokemondome.2bpp"

HallOfHonorTilesetGfx::
	dw 121
	INCBIN "gfx/tilesets/hallofhonor.2bpp"

MedalGfx::
	dw 72
	INCBIN "gfx/medals.2bpp",   $0, $c0
	INCBIN "gfx/medals.2bpp", $240, $30
	INCBIN "gfx/medals.2bpp", $340, $10
	INCBIN "gfx/medals.2bpp",  $c0, $c0
	INCBIN "gfx/medals.2bpp", $300, $30
	INCBIN "gfx/medals.2bpp", $350, $10
	INCBIN "gfx/medals.2bpp", $180, $c0
	INCBIN "gfx/medals.2bpp", $3c0, $30
	INCBIN "gfx/medals.2bpp", $410, $10
	INCBIN "gfx/medals.2bpp", $2d0, $30
	INCBIN "gfx/medals.2bpp", $2a0, $30
	INCBIN "gfx/medals.2bpp", $270, $30
	INCBIN "gfx/medals.2bpp", $390, $30
	INCBIN "gfx/medals.2bpp", $360, $30
	INCBIN "gfx/medals.2bpp", $330, $10
	INCBIN "gfx/medals.2bpp", $450, $30
	INCBIN "gfx/medals.2bpp", $420, $30
	INCBIN "gfx/medals.2bpp", $3f0, $20

NintendoGfx::
	dw 24
	INCBIN "gfx/nintendo.2bpp"

DuelPoisonGfx::
	dw $4
	INCBIN "gfx/duel/anims/poison.2bpp"

AnimData3::
	frame_table AnimFrameTable0
	frame_data 8, 16, 0, 0
	frame_data 9, 16, 0, 0
	frame_data 0, 0, 0, 0

AnimData11::
	frame_table AnimFrameTable3
	frame_data 1, 8, 0, 0
	frame_data 0, 0, 0, 0

SECTION "Gfx 6", ROMX

CardPopGfx::
	dw 189
	INCBIN "gfx/link/card_pop_scene.2bpp"

GameBoyLinkGfx::
	dw 109
	INCBIN "gfx/link/link_scene.2bpp"

GameBoyPrinterGfx::
	dw 93
	INCBIN "gfx/link/printer_scene.2bpp"

Colosseum1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/colosseum1.2bpp"

Colosseum2Gfx::
	dw 86
	INCBIN "gfx/booster_packs/colosseum2.2bpp"

Evolution1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/evolution1.2bpp"

Evolution2Gfx::
	dw 86
	INCBIN "gfx/booster_packs/evolution2.2bpp"

Mystery1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/mystery1.2bpp"

Mystery2Gfx::
	dw 86
	INCBIN "gfx/booster_packs/mystery2.2bpp"

RonaldGfx::
	dw 36
	INCBIN "gfx/duelists/ronald.2bpp"

CopyrightGfx::
	dw 36
	INCBIN "gfx/copyright.2bpp"

OWClerkGfx::
	dw $8
	INCBIN "gfx/overworld_sprites/clerk.2bpp"

DuelSparkGfx::
	dw $3
	INCBIN "gfx/duel/anims/spark.2bpp"

DuelHealGfx::
	dw $2
	INCBIN "gfx/duel/anims/heal.2bpp"

SECTION "Gfx 7", ROMX

Laboratory1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/laboratory1.2bpp"

Laboratory2Gfx::
	dw 86
	INCBIN "gfx/booster_packs/laboratory2.2bpp"

CharizardIntro1Gfx::
	dw 96
	INCBIN "gfx/titlescreen/booster_packs/charizardintro1.2bpp"

CharizardIntro2Gfx::
	dw 96
	INCBIN "gfx/titlescreen/booster_packs/charizardintro2.2bpp"

ScytherIntro1Gfx::
	dw 96
	INCBIN "gfx/titlescreen/booster_packs/scytherintro1.2bpp"

ScytherIntro2Gfx::
	dw 96
	INCBIN "gfx/titlescreen/booster_packs/scytherintro2.2bpp"

AerodactylIntro1Gfx::
	dw 96
	INCBIN "gfx/titlescreen/booster_packs/aerodactylintro1.2bpp"

AerodactylIntro2Gfx::
	dw 96
	INCBIN "gfx/titlescreen/booster_packs/aerodactylintro2.2bpp"

JapaneseTitleScreenGfx::
	dw 97
	INCBIN "gfx/titlescreen/japanese_title_screen.2bpp"

JapaneseTitleScreenCGBGfx::
	dw 97
	INCBIN "gfx/titlescreen/japanese_title_screen_cgb.2bpp"

CompaniesGfx::
	dw 49
	INCBIN "gfx/companies.2bpp"

OWRonaldGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/ronald.2bpp"

AnimData5::
	frame_table AnimFrameTable1
	frame_data 3, 16, 0, 0
	frame_data 4, 16, 0, 0
	frame_data 0, 0, 0, 0

SECTION "Gfx 8", ROMX

JapaneseTitleScreen2Gfx::
	dw 244
	INCBIN "gfx/titlescreen/japanese_title_screen_2.2bpp"

JapaneseTitleScreen2CGBGfx::
	dw 315
	INCBIN "gfx/titlescreen/japanese_title_screen_2_cgb.2bpp"

TitleScreenGfx::
	dw 220
	INCBIN "gfx/titlescreen/title_screen.2bpp"

TitleScreenCGBGfx::
	dw 212
	INCBIN "gfx/titlescreen/title_screen_cgb.2bpp"

OWDrMasonGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/doctormason.2bpp"

OverworldMapOAMGfx::
	dw $8
	INCBIN "gfx/overworld_map_oam.2bpp"

DuelWaterDropGfx::
	dw $3
	INCBIN "gfx/duel/anims/water_drop.2bpp"

DuelSnowGfx::
	dw $1
	INCBIN "gfx/duel/anims/snow.2bpp"

SECTION "Gfx 9", ROMX

SamGfx::
	dw 36
	INCBIN "gfx/duelists/sam.2bpp"

ImakuniGfx::
	dw 36
	INCBIN "gfx/duelists/imakuni.2bpp"

NikkiGfx::
	dw 36
	INCBIN "gfx/duelists/nikki.2bpp"

RickGfx::
	dw 36
	INCBIN "gfx/duelists/rick.2bpp"

KenGfx::
	dw 36
	INCBIN "gfx/duelists/ken.2bpp"

AmyGfx::
	dw 36
	INCBIN "gfx/duelists/amy.2bpp"

IsaacGfx::
	dw 36
	INCBIN "gfx/duelists/isaac.2bpp"

MitchGfx::
	dw 36
	INCBIN "gfx/duelists/mitch.2bpp"

GeneGfx::
	dw 36
	INCBIN "gfx/duelists/gene.2bpp"

MurrayGfx::
	dw 36
	INCBIN "gfx/duelists/murray.2bpp"

CourtneyGfx::
	dw 36
	INCBIN "gfx/duelists/courtney.2bpp"

SteveGfx::
	dw 36
	INCBIN "gfx/duelists/steve.2bpp"

JackGfx::
	dw 36
	INCBIN "gfx/duelists/jack.2bpp"

RodGfx::
	dw 36
	INCBIN "gfx/duelists/rod.2bpp"

JosephGfx::
	dw 36
	INCBIN "gfx/duelists/joseph.2bpp"

DavidGfx::
	dw 36
	INCBIN "gfx/duelists/david.2bpp"

ErikGfx::
	dw 36
	INCBIN "gfx/duelists/erik.2bpp"

JohnGfx::
	dw 36
	INCBIN "gfx/duelists/john.2bpp"

AdamGfx::
	dw 36
	INCBIN "gfx/duelists/adam.2bpp"

JonathanGfx::
	dw 36
	INCBIN "gfx/duelists/jonathan.2bpp"

JoshuaGfx::
	dw 36
	INCBIN "gfx/duelists/joshua.2bpp"

NicholasGfx::
	dw 36
	INCBIN "gfx/duelists/nicholas.2bpp"

BrandonGfx::
	dw 36
	INCBIN "gfx/duelists/brandon.2bpp"

MatthewGfx::
	dw 36
	INCBIN "gfx/duelists/matthew.2bpp"

RyanGfx::
	dw 36
	INCBIN "gfx/duelists/ryan.2bpp"

AndrewGfx::
	dw 36
	INCBIN "gfx/duelists/andrew.2bpp"

ChrisGfx::
	dw 36
	INCBIN "gfx/duelists/chris.2bpp"

MichaelGfx::
	dw 36
	INCBIN "gfx/duelists/michael.2bpp"

OWLegendaryCardGfx::
	dw $a
	INCBIN "gfx/overworld_sprites/legendary_card.2bpp"

DuelDrainGfx::
	dw $2
	INCBIN "gfx/duel/anims/drain.2bpp"

SECTION "Gfx 10", ROMX

DanielGfx::
	dw 36
	INCBIN "gfx/duelists/daniel.2bpp"

RobertGfx::
	dw 36
	INCBIN "gfx/duelists/robert.2bpp"

BrittanyGfx::
	dw 36
	INCBIN "gfx/duelists/brittany.2bpp"

KristinGfx::
	dw 36
	INCBIN "gfx/duelists/kristin.2bpp"

HeatherGfx::
	dw 36
	INCBIN "gfx/duelists/heather.2bpp"

SaraGfx::
	dw 36
	INCBIN "gfx/duelists/sara.2bpp"

AmandaGfx::
	dw 36
	INCBIN "gfx/duelists/amanda.2bpp"

JenniferGfx::
	dw 36
	INCBIN "gfx/duelists/jennifer.2bpp"

JessicaGfx::
	dw 36
	INCBIN "gfx/duelists/jessica.2bpp"

StephanieGfx::
	dw 36
	INCBIN "gfx/duelists/stephanie.2bpp"

AaronGfx::
	dw 36
	INCBIN "gfx/duelists/aaron.2bpp"

OWIshiharaGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/ishihara.2bpp"

OWImakuniGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/imakuni.2bpp"

OWNikkiGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/nikki.2bpp"

OWRickGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/rick.2bpp"

OWKenGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/ken.2bpp"

OWAmyGfx::
	dw $1b
	INCBIN "gfx/overworld_sprites/amy.2bpp"

OWIsaacGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/isaac.2bpp"

OWMitchGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/mitch.2bpp"

OWGeneGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/gene.2bpp"

OWMurrayGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/murray.2bpp"

OWCourtneyGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/courtney.2bpp"

OWSteveGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/steve.2bpp"

OWJackGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/jack.2bpp"

OWRodGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/rod.2bpp"

OWBoyGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/youngster.2bpp"

OWLadGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/lad.2bpp"

OWSpecsGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/specs.2bpp"

OWButchGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/butch.2bpp"

OWManiaGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/mania.2bpp"

OWJoshuaGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/joshua.2bpp"

OWHoodGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/hood.2bpp"

OWTechGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/tech.2bpp"

OWChapGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/chap.2bpp"

OWManGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/man.2bpp"

OWPappyGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/pappy.2bpp"

OWGirlGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/girl.2bpp"

OWLass1Gfx::
	dw $14
	INCBIN "gfx/overworld_sprites/lass1.2bpp"

OWLass2Gfx::
	dw $14
	INCBIN "gfx/overworld_sprites/lass2.2bpp"

OWLass3Gfx::
	dw $14
	INCBIN "gfx/overworld_sprites/lass3.2bpp"

OWSwimmerGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/swimmer.2bpp"

DuelGlowGfx::
	dw $b
	INCBIN "gfx/duel/anims/glow.2bpp"

DuelSmallStarGfx::
	dw $4
	INCBIN "gfx/duel/anims/small_star.2bpp"

BoosterOAMPal::
	db 0
	db 1

	rgb 27, 27, 24
	rgb 31, 31,  0
	rgb 31,  0,  0
	rgb  0,  8, 19

SECTION "Gfx 11", ROMX

OWGalGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/gal.2bpp"

OWWomanGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/woman.2bpp"

OWGrannyGfx::
	dw $14
	INCBIN "gfx/overworld_sprites/granny.2bpp"

OWTorchGfx::
	dw $16
	INCBIN "gfx/overworld_sprites/torch.2bpp"

DuelParalysisGfx::
	dw $06
	INCBIN "gfx/duel/anims/paralysis.2bpp"

DuelSleepGfx::
	dw $08
	INCBIN "gfx/duel/anims/sleep.2bpp"

DuelHitGfx::
	dw $09
	INCBIN "gfx/duel/anims/hit.2bpp"

DuelDamageGfx::
	dw $12
	INCBIN "gfx/duel/anims/damage.2bpp"

DuelThunderGfx::
	dw $09
	INCBIN "gfx/duel/anims/thunder.2bpp"

DuelLightningGfx::
	dw $11
	INCBIN "gfx/duel/anims/lightning.2bpp"

DuelBigLightningGfx::
	dw $2d
	INCBIN "gfx/duel/anims/big_lightning.2bpp"

DuelFlameGfx::
	dw $0d
	INCBIN "gfx/duel/anims/flame.2bpp"

DuelFireSpinGfx::
	dw $1c
	INCBIN "gfx/duel/anims/fire_spin.2bpp"

DuelFireBirdGfx::
	dw $4c
	INCBIN "gfx/duel/anims/fire_bird.2bpp"

DuelWaterGunGfx::
	dw $1b
	INCBIN "gfx/duel/anims/water_gun.2bpp"

DuelWhirlpoolGfx::
	dw $07
	INCBIN "gfx/duel/anims/whirlpool.2bpp"

DuelHydroPumpGfx::
	dw $0c
	INCBIN "gfx/duel/anims/hydro_pump.2bpp"

DuelPsychicGfx::
	dw $22
	INCBIN "gfx/duel/anims/psychic.2bpp"

DuelLeerGfx::
	dw $20
	INCBIN "gfx/duel/anims/leer.2bpp"

DuelBeamGfx::
	dw $0a
	INCBIN "gfx/duel/anims/beam.2bpp"

DuelHyperBeamGfx::
	dw $25
	INCBIN "gfx/duel/anims/hyper_beam.2bpp"

DuelRockThrowGfx::
	dw $18
	INCBIN "gfx/duel/anims/rock_throw.2bpp"

DuelPunchGfx::
	dw $1b
	INCBIN "gfx/duel/anims/punch.2bpp"

DuelStretchKickGfx::
	dw $08
	INCBIN "gfx/duel/anims/stretch_kick.2bpp"

DuelSlashGfx::
	dw $0d
	INCBIN "gfx/duel/anims/slash.2bpp"

DuelWhipGfx::
	dw $22
	INCBIN "gfx/duel/anims/whip.2bpp"

DuelSonicboomGfx::
	dw $0c
	INCBIN "gfx/duel/anims/sonicboom.2bpp"

DuelDrillGfx::
	dw $25
	INCBIN "gfx/duel/anims/drill.2bpp"

DuelPotGfx::
	dw $22
	INCBIN "gfx/duel/anims/pot.2bpp"

DuelBoneGfx::
	dw $0c
	INCBIN "gfx/duel/anims/bone.2bpp"

DuelPlanetGfx::
	dw $4c
	INCBIN "gfx/duel/anims/planet.2bpp"

DuelNeedlesGfx::
	dw $08
	INCBIN "gfx/duel/anims/needles.2bpp"

DuelGasGfx::
	dw $07
	INCBIN "gfx/duel/anims/gas.2bpp"

DuelGooGfx::
	dw $1a
	INCBIN "gfx/duel/anims/goo.2bpp"

DuelBubbleGfx::
	dw $0a
	INCBIN "gfx/duel/anims/bubble.2bpp"

DuelStringGfx::
	dw $2e
	INCBIN "gfx/duel/anims/string.2bpp"

DuelHeartGfx::
	dw $08
	INCBIN "gfx/duel/anims/heart.2bpp"

DuelLureGfx::
	dw $07
	INCBIN "gfx/duel/anims/lure.2bpp"

DuelSkullGfx::
	dw $1c
	INCBIN "gfx/duel/anims/skull.2bpp"

DuelNoteGfx::
	dw $08
	INCBIN "gfx/duel/anims/note.2bpp"

DuelSoundGfx::
	dw $0b
	INCBIN "gfx/duel/anims/sound.2bpp"

DuelProtectGfx::
	dw $1c
	INCBIN "gfx/duel/anims/protect.2bpp"

DuelBarrierGfx::
	dw $16
	INCBIN "gfx/duel/anims/barrier.2bpp"

DuelSpeedGfx::
	dw $10
	INCBIN "gfx/duel/anims/speed.2bpp"

DuelWhirlwindGfx::
	dw $0f
	INCBIN "gfx/duel/anims/whirlwind.2bpp"

DuelCryGfx::
	dw $07
	INCBIN "gfx/duel/anims/cry.2bpp"

DuelQuestionMarkGfx::
	dw $0a
	INCBIN "gfx/duel/anims/question_mark.2bpp"

DuelExplosionGfx::
	dw $09
	INCBIN "gfx/duel/anims/explosion.2bpp"

DuelSmallGlowGfx::
	dw $03
	INCBIN "gfx/duel/anims/small_glow.2bpp"

AnimData6::
	frame_table AnimFrameTable1
	frame_data 5, 16, 0, 0
	frame_data 6, 16, 0, 0
	frame_data 7, 16, 0, 0
	frame_data 6, 16, 0, 0
	frame_data 0, 0, 0, 0

SECTION "Gfx 12", ROMX

DuelBallGfx::
	dw $08
	INCBIN "gfx/duel/anims/ball.2bpp"

DuelCatPawGfx::
	dw $0f
	INCBIN "gfx/duel/anims/cat_paw.2bpp"

DuelWaveGfx::
	dw $03
	INCBIN "gfx/duel/anims/wave.2bpp"

DuelCardGfx::
	dw $05
	INCBIN "gfx/duel/anims/card.2bpp"

DuelCoinGfx::
	dw $17
	INCBIN "gfx/duel/anims/coin.2bpp"

DuelResultGfx::
	dw $36
	INCBIN "gfx/duel/anims/result.2bpp"

LinkOAMGfx::
	dw $0b
	INCBIN "gfx/link/link_oam.2bpp"

PrinterOAMGfx::
	dw $06
	INCBIN "gfx/link/printer_oam.2bpp"

CardPopOAMGfx::
	dw $16
	INCBIN "gfx/link/card_pop_oam.2bpp"

BoosterPackOAMGfx::
	dw $20
	INCBIN "gfx/booster_packs/oam.2bpp"

PressStartGfx::
	dw $14
	INCBIN "gfx/titlescreen/press_start.2bpp"

GrassGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/grass.2bpp"

FireGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/fire.2bpp"

WaterGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/water.2bpp"

ColorlessGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/colorless.2bpp"

LightningGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/lightning.2bpp"

PsychicGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/psychic.2bpp"

FightingGfx::
	dw $04
	INCBIN "gfx/titlescreen/energies/fighting.2bpp"

SECTION "Anims 1", ROMX
	INCLUDE "data/duel/animations/anims1.asm"

SECTION "Anims 2", ROMX
	INCLUDE "data/duel/animations/anims2.asm"

SECTION "Anims 3", ROMX
	INCLUDE "data/duel/animations/anims3.asm"

GlowPal::
	db 1, %11010010
	db 1

	rgb  0,  0,  0
	rgb 31, 31,  7
	rgb 31, 24,  6
	rgb 11,  3,  0

PlayerPicPal::
	db 0
	db 1

	rgb 28, 28, 24
	rgb 28, 16, 12
	rgb 28,  4,  8
	rgb  0,  0,  8

SECTION "Anims 4", ROMX
	INCLUDE "data/duel/animations/anims4.asm"

SECTION "Palettes1", ROMX
	INCLUDE "data/palettes1.asm"

SECTION "Palettes2", ROMX
	INCLUDE "data/palettes2.asm"

SECTION "Gfx 13", ROMX

SkyPillarTilemap::
	INCBIN "data/maps/tiles/dimensions/sky_pillar.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/sky_pillar.bin.lz"

SkyPillarCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/sky_pillar.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/sky_pillar.bgmap.lz"

SkyPillar1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/sky_pillar1.2bpp"

SkyPillar2Gfx::
	dw 80
	INCBIN "gfx/booster_packs/sky_pillar2.2bpp", 0, 80 * TILE_SIZE

DesertRuinsTilemap::
	INCBIN "data/maps/tiles/dimensions/desert_ruins.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/desert_ruins.bin.lz"

DesertRuinsCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/desert_ruins.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/desert_ruins.bgmap.lz"

DesertRuins1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/desert_ruins1.2bpp"

DesertRuins2Gfx::
	dw 86
	INCBIN "gfx/booster_packs/desert_ruins2.2bpp", 0, 86 * TILE_SIZE

MagmaAquaTilemap::
	INCBIN "data/maps/tiles/dimensions/magma_aqua.dimensions"
	dw NULL
	db FALSE ; cgb mode
	INCBIN "data/maps/tiles/gb/magma_aqua.bin.lz"

MagmaAquaCGBTilemap::
	INCBIN "data/maps/tiles/dimensions/magma_aqua.dimensions"
	dw NULL
	db TRUE ; cgb mode
	INCBIN "data/maps/tiles/cgb/magma_aqua.bgmap.lz"

MagmaAqua1Gfx::
	dw 96
	INCBIN "gfx/booster_packs/magma_aqua1.2bpp"

MagmaAqua2Gfx::
	dw 91
	INCBIN "gfx/booster_packs/magma_aqua2.2bpp", 0, 91 * TILE_SIZE

SECTION "Card Gfx 1", ROMX

CardGraphics::

GrassEnergyCardGfx::
	INCBIN "gfx/cards/grassenergy.2bpp"
	INCBIN "gfx/cards/grassenergy.pal"

FireEnergyCardGfx::
	INCBIN "gfx/cards/fireenergy.2bpp"
	INCBIN "gfx/cards/fireenergy.pal"

WaterEnergyCardGfx::
	INCBIN "gfx/cards/waterenergy.2bpp"
	INCBIN "gfx/cards/waterenergy.pal"

LightningEnergyCardGfx::
	INCBIN "gfx/cards/lightningenergy.2bpp"
	INCBIN "gfx/cards/lightningenergy.pal"

FightingEnergyCardGfx::
	INCBIN "gfx/cards/fightingenergy.2bpp"
	INCBIN "gfx/cards/fightingenergy.pal"

PsychicEnergyCardGfx::
	INCBIN "gfx/cards/psychicenergy.2bpp"
	INCBIN "gfx/cards/psychicenergy.pal"

TreeckoCardGfx::
	INCBIN "gfx/cards/treecko.2bpp"
	INCBIN "gfx/cards/treecko.pal"

GrovyleCardGfx::
	INCBIN "gfx/cards/grovyle.2bpp"
	INCBIN "gfx/cards/grovyle.pal"

SceptileLv64CardGfx::
	INCBIN "gfx/cards/sceptile1.2bpp"
	INCBIN "gfx/cards/sceptile1.pal"

SceptileLv67CardGfx::
	INCBIN "gfx/cards/sceptile2.2bpp"
	INCBIN "gfx/cards/sceptile2.pal"

WurmpleCardGfx::
	INCBIN "gfx/cards/wurmple.2bpp"
	INCBIN "gfx/cards/wurmple.pal"

SilcoonCardGfx::
	INCBIN "gfx/cards/silcoon.2bpp"
	INCBIN "gfx/cards/silcoon.pal"

BeautiflyCardGfx::
	INCBIN "gfx/cards/beautifly.2bpp"
	INCBIN "gfx/cards/beautifly.pal"

SeedotCardGfx::
	INCBIN "gfx/cards/seedot.2bpp"
	INCBIN "gfx/cards/seedot.pal"

NuzleafCardGfx::
	INCBIN "gfx/cards/nuzleaf.2bpp"
	INCBIN "gfx/cards/nuzleaf.pal"

ShiftryCardGfx::
	INCBIN "gfx/cards/shiftry.2bpp"
	INCBIN "gfx/cards/shiftry.pal"

EkansCardGfx::
	INCBIN "gfx/cards/ekans.2bpp"
	INCBIN "gfx/cards/ekans.pal"

ArbokCardGfx::
	INCBIN "gfx/cards/arbok.2bpp"
	INCBIN "gfx/cards/arbok.pal"

	ds $58

TeamAquasCacturneCardGfx::
	INCBIN "gfx/cards/teamaquascacturne.2bpp"
	INCBIN "gfx/cards/teamaquascacturne.pal"

TeamAquasCrawdauntLv40CardGfx::
	INCBIN "gfx/cards/teamaquascrawdauntlv40.2bpp"
	INCBIN "gfx/cards/teamaquascrawdauntlv40.pal"

SECTION "Card Gfx 2", ROMX

GloomCardGfx::
	INCBIN "gfx/cards/gloom.2bpp"
	INCBIN "gfx/cards/gloom.pal"

ShroomishCardGfx::
	INCBIN "gfx/cards/shroomish.2bpp"
	INCBIN "gfx/cards/shroomish.pal"

BreloomCardGfx::
	INCBIN "gfx/cards/breloom.2bpp"
	INCBIN "gfx/cards/breloom.pal"

KoffingCardGfx::
	INCBIN "gfx/cards/koffing.2bpp"
	INCBIN "gfx/cards/koffing.pal"

	ds $58

TeamAquasSharpedoLv42CardGfx::
	INCBIN "gfx/cards/teamaquassharpedolv42.2bpp"
	INCBIN "gfx/cards/teamaquassharpedolv42.pal"

TeamAquasWalreinCardGfx::
	INCBIN "gfx/cards/teamaquaswalrein.2bpp"
	INCBIN "gfx/cards/teamaquaswalrein.pal"

TeamMagmasAggronCardGfx::
	INCBIN "gfx/cards/teammagmasaggron.2bpp"
	INCBIN "gfx/cards/teammagmasaggron.pal"

TeamMagmasHoundoomLv40CardGfx::
	INCBIN "gfx/cards/teammagmashoundoomlv40.2bpp"
	INCBIN "gfx/cards/teammagmashoundoomlv40.pal"

TeamMagmasRhydonLv44CardGfx::
	INCBIN "gfx/cards/teammagmasrhydonlv44.2bpp"
	INCBIN "gfx/cards/teammagmasrhydonlv44.pal"

TeamMagmasTorkoalCardGfx::
	INCBIN "gfx/cards/teammagmastorkoal.2bpp"
	INCBIN "gfx/cards/teammagmastorkoal.pal"

TeamAquasCacneaCardGfx::
	INCBIN "gfx/cards/teamaquascacnea.2bpp"
	INCBIN "gfx/cards/teamaquascacnea.pal"

TeamAquasLanturnCardGfx::
	INCBIN "gfx/cards/teamaquaslanturn.2bpp"
	INCBIN "gfx/cards/teamaquaslanturn.pal"

TeamMagmasClaydolLv34CardGfx::
	INCBIN "gfx/cards/teammagmasclaydollv34.2bpp"
	INCBIN "gfx/cards/teammagmasclaydollv34.pal"

TeamMagmasMightyenaLv38CardGfx::
	INCBIN "gfx/cards/teammagmasmightyenalv38.2bpp"
	INCBIN "gfx/cards/teammagmasmightyenalv38.pal"

TeamAquaSchemerCardGfx::
	INCBIN "gfx/cards/teamaquaschemer.2bpp"
	INCBIN "gfx/cards/teamaquaschemer.pal"

TeamMagmaSchemerCardGfx::
	INCBIN "gfx/cards/teammagmaschemer.2bpp"
	INCBIN "gfx/cards/teammagmaschemer.pal"

ArchieCardGfx::
	INCBIN "gfx/cards/archie.2bpp"
	INCBIN "gfx/cards/archie.pal"

TeamAquaBallCardGfx::
	INCBIN "gfx/cards/teamaquaball.2bpp"
	INCBIN "gfx/cards/teamaquaball.pal"

TeamAquaBeltCardGfx::
	INCBIN "gfx/cards/teamaquabelt.2bpp"
	INCBIN "gfx/cards/teamaquabelt.pal"

TeamAquaHideoutCardGfx::
	INCBIN "gfx/cards/teamaquahideout.2bpp"
	INCBIN "gfx/cards/teamaquahideout.pal"

SECTION "Card Gfx 3", ROMX

WeezingCardGfx::
	INCBIN "gfx/cards/weezing.2bpp"
	INCBIN "gfx/cards/weezing.pal"

VolbeatCardGfx::
	INCBIN "gfx/cards/volbeat.2bpp"
	INCBIN "gfx/cards/volbeat.pal"

IllumiseCardGfx::
	INCBIN "gfx/cards/illumise.2bpp"
	INCBIN "gfx/cards/illumise.pal"

SeviperCardGfx::
	INCBIN "gfx/cards/seviper.2bpp"
	INCBIN "gfx/cards/seviper.pal"

TorchicCardGfx::
	INCBIN "gfx/cards/torchic.2bpp"
	INCBIN "gfx/cards/torchic.pal"

CombuskenCardGfx::
	INCBIN "gfx/cards/combusken.2bpp"
	INCBIN "gfx/cards/combusken.pal"

BlazikenCardGfx::
	INCBIN "gfx/cards/blaziken.2bpp"
	INCBIN "gfx/cards/blaziken.pal"

GrowlitheCardGfx::
	INCBIN "gfx/cards/growlithe.2bpp"
	INCBIN "gfx/cards/growlithe.pal"

ArcanineLv45CardGfx::
	INCBIN "gfx/cards/arcanine2.2bpp"
	INCBIN "gfx/cards/arcanine2.pal"

NumelCardGfx::
	INCBIN "gfx/cards/numel.2bpp"
	INCBIN "gfx/cards/numel.pal"

CameruptCardGfx::
	INCBIN "gfx/cards/camerupt.2bpp"
	INCBIN "gfx/cards/camerupt.pal"

FlareonLv28CardGfx::
	INCBIN "gfx/cards/flareon2.2bpp"
	INCBIN "gfx/cards/flareon2.pal"

	ds $58

TeamAquaTechnicalMachine01CardGfx::
	INCBIN "gfx/cards/teamaquatechnicalmachine01.2bpp"
	INCBIN "gfx/cards/teamaquatechnicalmachine01.pal"

TeamMagmaBeltCardGfx::
	INCBIN "gfx/cards/teammagmabelt.2bpp"
	INCBIN "gfx/cards/teammagmabelt.pal"

TeamMagmaHideoutCardGfx::
	INCBIN "gfx/cards/teammagmahideout.2bpp"
	INCBIN "gfx/cards/teammagmahideout.pal"

TeamMagmaTechnicalMachine01CardGfx::
	INCBIN "gfx/cards/teammagmatechnicalmachine01.2bpp"
	INCBIN "gfx/cards/teammagmatechnicalmachine01.pal"

AquaEnergyCardGfx::
	INCBIN "gfx/cards/aquaenergy.2bpp"
	INCBIN "gfx/cards/aquaenergy.pal"

GrumpigCardGfx::
	INCBIN "gfx/cards/grumpig.2bpp"
	INCBIN "gfx/cards/grumpig.pal"

CrawdauntLv35CardGfx::
	INCBIN "gfx/cards/crawdauntlv35.2bpp"
	INCBIN "gfx/cards/crawdauntlv35.pal"

CameruptLv31CardGfx::
	INCBIN "gfx/cards/cameruptlv31.2bpp"
	INCBIN "gfx/cards/cameruptlv31.pal"

SECTION "Card Gfx 4", ROMX

MudkipCardGfx::
	INCBIN "gfx/cards/mudkip.2bpp"
	INCBIN "gfx/cards/mudkip.pal"

MarshtompCardGfx::
	INCBIN "gfx/cards/marshtomp.2bpp"
	INCBIN "gfx/cards/marshtomp.pal"

SwampertCardGfx::
	INCBIN "gfx/cards/swampert.2bpp"
	INCBIN "gfx/cards/swampert.pal"

PsyduckCardGfx::
	INCBIN "gfx/cards/psyduck.2bpp"
	INCBIN "gfx/cards/psyduck.pal"

GolduckCardGfx::
	INCBIN "gfx/cards/golduck.2bpp"
	INCBIN "gfx/cards/golduck.pal"

LotadCardGfx::
	INCBIN "gfx/cards/lotad.2bpp"
	INCBIN "gfx/cards/lotad.pal"

LombreCardGfx::
	INCBIN "gfx/cards/lombre.2bpp"
	INCBIN "gfx/cards/lombre.pal"

LudicoloCardGfx::
	INCBIN "gfx/cards/ludicolo.2bpp"
	INCBIN "gfx/cards/ludicolo.pal"

WingullCardGfx::
	INCBIN "gfx/cards/wingull.2bpp"
	INCBIN "gfx/cards/wingull.pal"

PelipperCardGfx::
	INCBIN "gfx/cards/pelipper.2bpp"
	INCBIN "gfx/cards/pelipper.pal"

WailmerCardGfx::
	INCBIN "gfx/cards/wailmer.2bpp"
	INCBIN "gfx/cards/wailmer.pal"

WailordCardGfx::
	INCBIN "gfx/cards/wailord.2bpp"
	INCBIN "gfx/cards/wailord.pal"

GoldeenCardGfx::
	INCBIN "gfx/cards/goldeen.2bpp"
	INCBIN "gfx/cards/goldeen.pal"

SeakingCardGfx::
	INCBIN "gfx/cards/seaking.2bpp"
	INCBIN "gfx/cards/seaking.pal"

	ds $58

HoundoomCardGfx::
	INCBIN "gfx/cards/houndoom.2bpp"
	INCBIN "gfx/cards/houndoom.pal"

NinjaskLv30CardGfx::
	INCBIN "gfx/cards/ninjasklv30.2bpp"
	INCBIN "gfx/cards/ninjasklv30.pal"

SnoruntLv12CardGfx::
	INCBIN "gfx/cards/snoruntlv12.2bpp"
	INCBIN "gfx/cards/snoruntlv12.pal"

SwellowLv32CardGfx::
	INCBIN "gfx/cards/swellowlv32.2bpp"
	INCBIN "gfx/cards/swellowlv32.pal"

BarboachCardGfx::
	INCBIN "gfx/cards/barboach.2bpp"
	INCBIN "gfx/cards/barboach.pal"

CorphishLv11CardGfx::
	INCBIN "gfx/cards/corphishlv11.2bpp"
	INCBIN "gfx/cards/corphishlv11.pal"

SECTION "Card Gfx 5", ROMX

VaporeonLv42CardGfx::
	INCBIN "gfx/cards/vaporeon2.2bpp"
	INCBIN "gfx/cards/vaporeon2.pal"

OmanyteCardGfx::
	INCBIN "gfx/cards/omanyte.2bpp"
	INCBIN "gfx/cards/omanyte.pal"

OmastarCardGfx::
	INCBIN "gfx/cards/omastar.2bpp"
	INCBIN "gfx/cards/omastar.pal"

PikachuLv12CardGfx::
	INCBIN "gfx/cards/pikachu1.2bpp"
	INCBIN "gfx/cards/pikachu1.pal"

ElectrikeLv13CardGfx::
	INCBIN "gfx/cards/electrike1.2bpp"
	INCBIN "gfx/cards/electrike1.pal"

	ds $58

CorphishLv14CardGfx::
	INCBIN "gfx/cards/corphishlv14.2bpp"
	INCBIN "gfx/cards/corphishlv14.pal"

HoundourCardGfx::
	INCBIN "gfx/cards/houndour.2bpp"
	INCBIN "gfx/cards/houndour.pal"

MagnemiteLv11CardGfx::
	INCBIN "gfx/cards/magnemitelv11.2bpp"
	INCBIN "gfx/cards/magnemitelv11.pal"

NincadaLv11CardGfx::
	INCBIN "gfx/cards/nincadalv11.2bpp"
	INCBIN "gfx/cards/nincadalv11.pal"

NincadaLv14CardGfx::
	INCBIN "gfx/cards/nincadalv14.2bpp"
	INCBIN "gfx/cards/nincadalv14.pal"

NumelLv13CardGfx::
	INCBIN "gfx/cards/numellv13.2bpp"
	INCBIN "gfx/cards/numellv13.pal"

SpoinkLv14CardGfx::
	INCBIN "gfx/cards/spoinklv14.2bpp"
	INCBIN "gfx/cards/spoinklv14.pal"

TaillowLv14CardGfx::
	INCBIN "gfx/cards/taillowlv14.2bpp"
	INCBIN "gfx/cards/taillowlv14.pal"

WurmpleLv13CardGfx::
	INCBIN "gfx/cards/wurmplelv13.2bpp"
	INCBIN "gfx/cards/wurmplelv13.pal"

CharmanderCardGfx::
	INCBIN "gfx/cards/charmander.2bpp"
	INCBIN "gfx/cards/charmander.pal"

CharmeleonCardGfx::
	INCBIN "gfx/cards/charmeleon.2bpp"
	INCBIN "gfx/cards/charmeleon.pal"

BulbasaurCardGfx::
	INCBIN "gfx/cards/bulbasaur.2bpp"
	INCBIN "gfx/cards/bulbasaur.pal"

CuboneCardGfx::
	INCBIN "gfx/cards/cubone.2bpp"
	INCBIN "gfx/cards/cubone.pal"

PikachuLv14CardGfx::
	INCBIN "gfx/cards/pikachulv14.2bpp"
	INCBIN "gfx/cards/pikachulv14.pal"

PsyduckLv11CardGfx::
	INCBIN "gfx/cards/psyducklv11.2bpp"
	INCBIN "gfx/cards/psyducklv11.pal"

SECTION "Card Gfx 6", ROMX

ElectrikeLv15CardGfx::
	INCBIN "gfx/cards/electrike2.2bpp"
	INCBIN "gfx/cards/electrike2.pal"

ManectricLv28CardGfx::
	INCBIN "gfx/cards/manectric1.2bpp"
	INCBIN "gfx/cards/manectric1.pal"

ManectricLv35CardGfx::
	INCBIN "gfx/cards/manectric2.2bpp"
	INCBIN "gfx/cards/manectric2.pal"

ElectabuzzLv35CardGfx::
	INCBIN "gfx/cards/electabuzz2.2bpp"
	INCBIN "gfx/cards/electabuzz2.pal"

JolteonLv29CardGfx::
	INCBIN "gfx/cards/jolteon2.2bpp"
	INCBIN "gfx/cards/jolteon2.pal"

PhanpyCardGfx::
	INCBIN "gfx/cards/phanpy.2bpp"
	INCBIN "gfx/cards/phanpy.pal"

DonphanCardGfx::
	INCBIN "gfx/cards/donphan.2bpp"
	INCBIN "gfx/cards/donphan.pal"

MakuhitaCardGfx::
	INCBIN "gfx/cards/makuhita.2bpp"
	INCBIN "gfx/cards/makuhita.pal"

HariyamaCardGfx::
	INCBIN "gfx/cards/hariyama.2bpp"
	INCBIN "gfx/cards/hariyama.pal"

	ds $58

SlowpokeCardGfx::
	INCBIN "gfx/cards/slowpoke.2bpp"
	INCBIN "gfx/cards/slowpoke.pal"

AbsolLv31CardGfx::
	INCBIN "gfx/cards/absollv31.2bpp"
	INCBIN "gfx/cards/absollv31.pal"

JirachiLv22CardGfx::
	INCBIN "gfx/cards/jirachilv22.2bpp"
	INCBIN "gfx/cards/jirachilv22.pal"

HuntailCardGfx::
	INCBIN "gfx/cards/huntail.2bpp"
	INCBIN "gfx/cards/huntail.pal"

ClaydolLv33CardGfx::
	INCBIN "gfx/cards/claydollv33.2bpp"
	INCBIN "gfx/cards/claydollv33.pal"

CorsolaCardGfx::
	INCBIN "gfx/cards/corsola.2bpp"
	INCBIN "gfx/cards/corsola.pal"

SpindaCardGfx::
	INCBIN "gfx/cards/spinda.2bpp"
	INCBIN "gfx/cards/spinda.pal"

StarmieCardGfx::
	INCBIN "gfx/cards/starmie.2bpp"
	INCBIN "gfx/cards/starmie.pal"

SwalotCardGfx::
	INCBIN "gfx/cards/swalot.2bpp"
	INCBIN "gfx/cards/swalot.pal"

TentacruelCardGfx::
	INCBIN "gfx/cards/tentacruel.2bpp"
	INCBIN "gfx/cards/tentacruel.pal"

BaltoyLv11CardGfx::
	INCBIN "gfx/cards/baltoylv11.2bpp"
	INCBIN "gfx/cards/baltoylv11.pal"

SECTION "Card Gfx 7", ROMX

AronCardGfx::
	INCBIN "gfx/cards/aron.2bpp"
	INCBIN "gfx/cards/aron.pal"

LaironCardGfx::
	INCBIN "gfx/cards/lairon.2bpp"
	INCBIN "gfx/cards/lairon.pal"

AggronCardGfx::
	INCBIN "gfx/cards/aggron.2bpp"
	INCBIN "gfx/cards/aggron.pal"

OnixCardGfx::
	INCBIN "gfx/cards/onix.2bpp"
	INCBIN "gfx/cards/onix.pal"

KabutoCardGfx::
	INCBIN "gfx/cards/kabuto.2bpp"
	INCBIN "gfx/cards/kabuto.pal"

KabutopsExCardGfx::
	INCBIN "gfx/cards/kabutopsex.2bpp"
	INCBIN "gfx/cards/kabutopsex.pal"

AerodactylExCardGfx::
	INCBIN "gfx/cards/aerodactylex.2bpp"
	INCBIN "gfx/cards/aerodactylex.pal"

RaltsCardGfx::
	INCBIN "gfx/cards/ralts.2bpp"
	INCBIN "gfx/cards/ralts.pal"

KirliaCardGfx::
	INCBIN "gfx/cards/kirlia.2bpp"
	INCBIN "gfx/cards/kirlia.pal"

GardevoirCardGfx::
	INCBIN "gfx/cards/gardevoir.2bpp"
	INCBIN "gfx/cards/gardevoir.pal"

DuskullLv9CardGfx::
	INCBIN "gfx/cards/duskull1.2bpp"
	INCBIN "gfx/cards/duskull1.pal"

DuskullLv18CardGfx::
	INCBIN "gfx/cards/duskull2.2bpp"
	INCBIN "gfx/cards/duskull2.pal"

DusclopsCardGfx::
	INCBIN "gfx/cards/dusclops.2bpp"
	INCBIN "gfx/cards/dusclops.pal"

	ds $58

ChikoritaCardGfx::
	INCBIN "gfx/cards/chikorita.2bpp"
	INCBIN "gfx/cards/chikorita.pal"

CyndaquilLv14CardGfx::
	INCBIN "gfx/cards/cyndaquillv14.2bpp"
	INCBIN "gfx/cards/cyndaquillv14.pal"

DoduoCardGfx::
	INCBIN "gfx/cards/doduo.2bpp"
	INCBIN "gfx/cards/doduo.pal"

GulpinCardGfx::
	INCBIN "gfx/cards/gulpin.2bpp"
	INCBIN "gfx/cards/gulpin.pal"

MachopCardGfx::
	INCBIN "gfx/cards/machop.2bpp"
	INCBIN "gfx/cards/machop.pal"

MinunLv14CardGfx::
	INCBIN "gfx/cards/minunlv14.2bpp"
	INCBIN "gfx/cards/minunlv14.pal"

PlusleLv14CardGfx::
	INCBIN "gfx/cards/pluslelv14.2bpp"
	INCBIN "gfx/cards/pluslelv14.pal"

SECTION "Card Gfx 8", ROMX

JynxCardGfx::
	INCBIN "gfx/cards/jynx.2bpp"
	vc_patch Lighten_Jynx_purple_color
IF DEF(_VC)
	INCBIN "gfx/cards/jynx.pal", 0, 6
	rgb 19, 10, 18
ELSE
	INCBIN "gfx/cards/jynx.pal"
ENDC
	vc_patch_end

SlakothCardGfx::
	INCBIN "gfx/cards/slakoth.2bpp"
	INCBIN "gfx/cards/slakoth.pal"

VigorothCardGfx::
	INCBIN "gfx/cards/vigoroth.2bpp"
	INCBIN "gfx/cards/vigoroth.pal"

NosepassCardGfx::
	INCBIN "gfx/cards/nosepass.2bpp"
	INCBIN "gfx/cards/nosepass.pal"

SlakingCardGfx::
	INCBIN "gfx/cards/slaking.2bpp"
	INCBIN "gfx/cards/slaking.pal"

	ds $58

RhyhornCardGfx::
	INCBIN "gfx/cards/rhyhorn.2bpp"
	INCBIN "gfx/cards/rhyhorn.pal"

SnoruntLv16CardGfx::
	INCBIN "gfx/cards/snoruntlv16.2bpp"
	INCBIN "gfx/cards/snoruntlv16.pal"

SurskitCardGfx::
	INCBIN "gfx/cards/surskit.2bpp"
	INCBIN "gfx/cards/surskit.pal"

TogepiCardGfx::
	INCBIN "gfx/cards/togepi.2bpp"
	INCBIN "gfx/cards/togepi.pal"

TotodileCardGfx::
	INCBIN "gfx/cards/totodile.2bpp"
	INCBIN "gfx/cards/totodile.pal"

AbsolLv35CardGfx::
	INCBIN "gfx/cards/absollv35.2bpp"
	INCBIN "gfx/cards/absollv35.pal"

CrawdauntLv42CardGfx::
	INCBIN "gfx/cards/crawdauntlv42.2bpp"
	INCBIN "gfx/cards/crawdauntlv42.pal"

RoseliaCardGfx::
	INCBIN "gfx/cards/roselia.2bpp"
	INCBIN "gfx/cards/roselia.pal"

TorkoalCardGfx::
	INCBIN "gfx/cards/torkoal.2bpp"
	INCBIN "gfx/cards/torkoal.pal"

GirafarigCardGfx::
	INCBIN "gfx/cards/girafarig.2bpp"
	INCBIN "gfx/cards/girafarig.pal"

SkarmoryCardGfx::
	INCBIN "gfx/cards/skarmory.2bpp"
	INCBIN "gfx/cards/skarmory.pal"

ForretressCardGfx::
	INCBIN "gfx/cards/forretress.2bpp"
	INCBIN "gfx/cards/forretress.pal"

PinecoCardGfx::
	INCBIN "gfx/cards/pineco.2bpp"
	INCBIN "gfx/cards/pineco.pal"

SpoinkLv12CardGfx::
	INCBIN "gfx/cards/spoinklv12.2bpp"
	INCBIN "gfx/cards/spoinklv12.pal"

CharizardCardGfx::
	INCBIN "gfx/cards/charizard.2bpp"
	INCBIN "gfx/cards/charizard.pal"

SECTION "Card Gfx 9", ROMX

PoochyenaCardGfx::
	INCBIN "gfx/cards/poochyena.2bpp"
	INCBIN "gfx/cards/poochyena.pal"

MightyenaCardGfx::
	INCBIN "gfx/cards/mightyena.2bpp"
	INCBIN "gfx/cards/mightyena.pal"

ZigzagoonCardGfx::
	INCBIN "gfx/cards/zigzagoon.2bpp"
	INCBIN "gfx/cards/zigzagoon.pal"

LinooneCardGfx::
	INCBIN "gfx/cards/linoone.2bpp"
	INCBIN "gfx/cards/linoone.pal"

SkittyLv14CardGfx::
	INCBIN "gfx/cards/skitty1.2bpp"
	INCBIN "gfx/cards/skitty1.pal"

SkittyLv15CardGfx::
	INCBIN "gfx/cards/skitty2.2bpp"
	INCBIN "gfx/cards/skitty2.pal"

DelcattyCardGfx::
	INCBIN "gfx/cards/delcatty.2bpp"
	INCBIN "gfx/cards/delcatty.pal"

TaillowCardGfx::
	INCBIN "gfx/cards/taillow.2bpp"
	INCBIN "gfx/cards/taillow.pal"

SwellowCardGfx::
	INCBIN "gfx/cards/swellow.2bpp"
	INCBIN "gfx/cards/swellow.pal"

ZangooseCardGfx::
	INCBIN "gfx/cards/zangoose.2bpp"
	INCBIN "gfx/cards/zangoose.pal"

EeveeCardGfx::
	INCBIN "gfx/cards/eevee.2bpp"
	INCBIN "gfx/cards/eevee.pal"

	ds $58

RaichuCardGfx::
	INCBIN "gfx/cards/raichu.2bpp"
	INCBIN "gfx/cards/raichu.pal"

MeowthCardGfx::
	INCBIN "gfx/cards/meowth.2bpp"
	INCBIN "gfx/cards/meowth.pal"

SquirtleCardGfx::
	INCBIN "gfx/cards/squirtle.2bpp"
	INCBIN "gfx/cards/squirtle.pal"

DarkCelebiCardGfx::
	INCBIN "gfx/cards/darkcelebi.2bpp"
	INCBIN "gfx/cards/darkcelebi.pal"

ElectrodeCardGfx::
	INCBIN "gfx/cards/electrode.2bpp"
	INCBIN "gfx/cards/electrode.pal"

HeracrossCardGfx::
	INCBIN "gfx/cards/heracross.2bpp"
	INCBIN "gfx/cards/heracross.pal"

JirachiLv28CardGfx::
	INCBIN "gfx/cards/jirachilv28.2bpp"
	INCBIN "gfx/cards/jirachilv28.pal"

MachampCardGfx::
	INCBIN "gfx/cards/machamp.2bpp"
	INCBIN "gfx/cards/machamp.pal"

PinsirCardGfx::
	INCBIN "gfx/cards/pinsir.2bpp"
	INCBIN "gfx/cards/pinsir.pal"

SECTION "Card Gfx 10", ROMX

DratiniCardGfx::
	INCBIN "gfx/cards/dratini.2bpp"
	INCBIN "gfx/cards/dratini.pal"

StevensAdviceCardGfx::
	INCBIN "gfx/cards/stevensadvice.2bpp"
	INCBIN "gfx/cards/stevensadvice.pal"

CopycatCardGfx::
	INCBIN "gfx/cards/copycat.2bpp"
	INCBIN "gfx/cards/copycat.pal"

TvReporterCardGfx::
	INCBIN "gfx/cards/tvreporter.2bpp"
	INCBIN "gfx/cards/tvreporter.pal"

MrBrineysCompassionCardGfx::
	INCBIN "gfx/cards/mrbriney.2bpp"
	INCBIN "gfx/cards/mrbriney.pal"

DesertShamanCardGfx::
	INCBIN "gfx/cards/desertshaman.2bpp"
	INCBIN "gfx/cards/desertshaman.pal"

MagneticStormCardGfx::
	INCBIN "gfx/cards/magneticstorm.2bpp"
	INCBIN "gfx/cards/magneticstorm.pal"

ElmsTrainingMethodCardGfx::
	INCBIN "gfx/cards/elmstraining.2bpp"
	INCBIN "gfx/cards/elmstraining.pal"

RareCandyCardGfx::
	INCBIN "gfx/cards/rarecandy.2bpp"
	INCBIN "gfx/cards/rarecandy.pal"

ClawFossilCardGfx::
	INCBIN "gfx/cards/clawfossil.2bpp"
	INCBIN "gfx/cards/clawfossil.pal"

MysteriousFossilCardGfx::
	INCBIN "gfx/cards/mysteriousfossil.2bpp"
	INCBIN "gfx/cards/mysteriousfossil.pal"

EnergyRestoreCardGfx::
	INCBIN "gfx/cards/energyrestore.2bpp"
	INCBIN "gfx/cards/energyrestore.pal"

LadyOutingCardGfx::
	INCBIN "gfx/cards/ladyouting.2bpp"
	INCBIN "gfx/cards/ladyouting.pal"

EnergySearchCardGfx::
	INCBIN "gfx/cards/energysearch.2bpp"
	INCBIN "gfx/cards/energysearch.pal"

EnergyRemoval2CardGfx::
	INCBIN "gfx/cards/energyremoval2.2bpp"
	INCBIN "gfx/cards/energyremoval2.pal"

WarpPointCardGfx::
	INCBIN "gfx/cards/warppoint.2bpp"
	INCBIN "gfx/cards/warppoint.pal"

SwitchCardGfx::
	INCBIN "gfx/cards/switch.2bpp"
	INCBIN "gfx/cards/switch.pal"

	ds $58

ChimechoCardGfx::
	INCBIN "gfx/cards/chimecho.2bpp"
	INCBIN "gfx/cards/chimecho.pal"

MasquerainCardGfx::
	INCBIN "gfx/cards/masquerain.2bpp"
	INCBIN "gfx/cards/masquerain.pal"

TropiusCardGfx::
	INCBIN "gfx/cards/tropius.2bpp"
	INCBIN "gfx/cards/tropius.pal"

SECTION "Card Gfx 11", ROMX

PokemonNurseCardGfx::
	INCBIN "gfx/cards/pokemonnurse.2bpp"
	INCBIN "gfx/cards/pokemonnurse.pal"

PokeBallCardGfx::
	INCBIN "gfx/cards/pokeball.2bpp"
	INCBIN "gfx/cards/pokeball.pal"

SuperScoopUpCardGfx::
	INCBIN "gfx/cards/superscoopup.2bpp"
	INCBIN "gfx/cards/superscoopup.pal"

OracleCardGfx::
	INCBIN "gfx/cards/oracle.2bpp"
	INCBIN "gfx/cards/oracle.pal"

PokenavCardGfx::
	INCBIN "gfx/cards/pokenav.2bpp"
	INCBIN "gfx/cards/pokenav.pal"

StrengthCharmCardGfx::
	INCBIN "gfx/cards/strengthcharm.2bpp"
	INCBIN "gfx/cards/strengthcharm.pal"

LumBerryCardGfx::
	INCBIN "gfx/cards/lumberry.2bpp"
	INCBIN "gfx/cards/lumberry.pal"

DualBallCardGfx::
	INCBIN "gfx/cards/dualball.2bpp"
	INCBIN "gfx/cards/dualball.pal"

PokemonReversalCardGfx::
	INCBIN "gfx/cards/pokemonreversal.2bpp"
	INCBIN "gfx/cards/pokemonreversal.pal"

WallysTrainingCardGfx::
	INCBIN "gfx/cards/wallystraining.2bpp"
	INCBIN "gfx/cards/wallystraining.pal"

PotionCardGfx::
	INCBIN "gfx/cards/potion.2bpp"
	INCBIN "gfx/cards/potion.pal"

EnergySwitchCardGfx::
	INCBIN "gfx/cards/energyswitch.2bpp"
	INCBIN "gfx/cards/energyswitch.pal"

DoubleFullHealCardGfx::
	INCBIN "gfx/cards/doublefullheal.2bpp"
	INCBIN "gfx/cards/doublefullheal.pal"

CrystalShardCardGfx::
	INCBIN "gfx/cards/crystalshard.2bpp"
	INCBIN "gfx/cards/crystalshard.pal"

UndergroundExpeditionCardGfx::
	INCBIN "gfx/cards/undergroundexp.2bpp"
	INCBIN "gfx/cards/undergroundexp.pal"

FriendBallCardGfx::
	INCBIN "gfx/cards/friendball.2bpp"
	INCBIN "gfx/cards/friendball.pal"

LanettesNetSearchCardGfx::
	INCBIN "gfx/cards/lanettesnet.2bpp"
	INCBIN "gfx/cards/lanettesnet.pal"

TownVolunteersCardGfx::
	INCBIN "gfx/cards/townvolunteers.2bpp"
	INCBIN "gfx/cards/townvolunteers.pal"

; cards added by this hack

GlalieCardGfx::
	INCBIN "gfx/cards/glalie.2bpp"
	INCBIN "gfx/cards/glalie.pal"

IgglybuffCardGfx::
	INCBIN "gfx/cards/igglybuff.2bpp"
	INCBIN "gfx/cards/igglybuff.pal"

SECTION "Card Gfx 12", ROMX

OranBerryCardGfx::
	INCBIN "gfx/cards/fieldmedic.2bpp"
	INCBIN "gfx/cards/fieldmedic.pal"

ProfessorBirchCardGfx::
	INCBIN "gfx/cards/carepackage.2bpp"
	INCBIN "gfx/cards/carepackage.pal"

DesertRuinsCardGfx::
	INCBIN "gfx/cards/luckycoins.2bpp"
	INCBIN "gfx/cards/luckycoins.pal"

ProfessorOaksResearchCardGfx::
	INCBIN "gfx/cards/freshstart.2bpp"
	INCBIN "gfx/cards/freshstart.pal"

MetalEnergyCardGfx::
	INCBIN "gfx/cards/metalenergy.2bpp"
	INCBIN "gfx/cards/metalenergy.pal"

DarknessEnergyCardGfx::
	INCBIN "gfx/cards/darknessenergy.2bpp"
	INCBIN "gfx/cards/darknessenergy.pal"

SneaselExCardGfx::
	INCBIN "gfx/cards/sneaselex.2bpp"
	INCBIN "gfx/cards/sneaselex.pal"

ChanseyExCardGfx::
	INCBIN "gfx/cards/chanseyex.2bpp"
	INCBIN "gfx/cards/chanseyex.pal"

ElectabuzzExCardGfx::
	INCBIN "gfx/cards/electabuzzex.2bpp"
	INCBIN "gfx/cards/electabuzzex.pal"

HitmonchanExCardGfx::
	INCBIN "gfx/cards/hitmonchanex.2bpp"
	INCBIN "gfx/cards/hitmonchanex.pal"

LaprasExCardGfx::
	INCBIN "gfx/cards/laprasex.2bpp"
	INCBIN "gfx/cards/laprasex.pal"

MewtwoExCardGfx::
	INCBIN "gfx/cards/mewtwoex.2bpp"
	INCBIN "gfx/cards/mewtwoex.pal"

ScytherExCardGfx::
	INCBIN "gfx/cards/scytherex.2bpp"
	INCBIN "gfx/cards/scytherex.pal"

AggronExCardGfx::
	INCBIN "gfx/cards/aggronex.2bpp"
	INCBIN "gfx/cards/aggronex.pal"

GardevoirExCardGfx::
	INCBIN "gfx/cards/gardevoirex.2bpp"
	INCBIN "gfx/cards/gardevoirex.pal"

RaichuExCardGfx::
	INCBIN "gfx/cards/raichuex.2bpp"
	INCBIN "gfx/cards/raichuex.pal"

MagmarExCardGfx::
	INCBIN "gfx/cards/magmarex.2bpp"
	INCBIN "gfx/cards/magmarex.pal"

RainbowEnergyCardGfx::
	INCBIN "gfx/cards/rainbowenergy.2bpp"
	INCBIN "gfx/cards/rainbowenergy.pal"

; pictures can go in banks $31 to $50

LuvdiscCardGfx::
	INCBIN "gfx/cards/luvdisc.2bpp"
	INCBIN "gfx/cards/luvdisc.pal"

MachokeCardGfx::
	INCBIN "gfx/cards/machoke.2bpp"
	INCBIN "gfx/cards/machoke.pal"

SECTION "Card Gfx 13", ROMX

HighPressureSystemCardGfx::
	INCBIN "gfx/cards/highpressure.2bpp"
	INCBIN "gfx/cards/highpressure.pal"

LowPressureSystemCardGfx::
	INCBIN "gfx/cards/lowpressure.2bpp"
	INCBIN "gfx/cards/lowpressure.pal"

MultiEnergyCardGfx::
	INCBIN "gfx/cards/multienergy.2bpp"
	INCBIN "gfx/cards/multienergy.pal"

BoostEnergyCardGfx::
	INCBIN "gfx/cards/boostenergy.2bpp"
	INCBIN "gfx/cards/boostenergy.pal"

WarpEnergyCardGfx::
	INCBIN "gfx/cards/warpenergy.2bpp"
	INCBIN "gfx/cards/warpenergy.pal"

RootFossilCardGfx::
	INCBIN "gfx/cards/rootfossil.2bpp"
	INCBIN "gfx/cards/rootfossil.pal"

AnorithLv24CardGfx::
	INCBIN "gfx/cards/anorith24.2bpp"
	INCBIN "gfx/cards/anorith24.pal"

AnorithLv26CardGfx::
	INCBIN "gfx/cards/anorith26.2bpp"
	INCBIN "gfx/cards/anorith26.pal"

ArmaldoCardGfx::
	INCBIN "gfx/cards/armaldo.2bpp"
	INCBIN "gfx/cards/armaldo.pal"

LileepLv22CardGfx::
	INCBIN "gfx/cards/lileep22.2bpp"
	INCBIN "gfx/cards/lileep22.pal"

LileepLv24CardGfx::
	INCBIN "gfx/cards/lileep24.2bpp"
	INCBIN "gfx/cards/lileep24.pal"

CradilyCardGfx::
	INCBIN "gfx/cards/cradily.2bpp"
	INCBIN "gfx/cards/cradily.pal"

DustoxCardGfx::
	INCBIN "gfx/cards/dustox.2bpp"
	INCBIN "gfx/cards/dustox.pal"

HariyamaLv36CardGfx::
	INCBIN "gfx/cards/hariyamalv36.2bpp"
	INCBIN "gfx/cards/hariyamalv36.pal"

MightyenaLv32CardGfx::
	INCBIN "gfx/cards/mightyenalv32.2bpp"
	INCBIN "gfx/cards/mightyenalv32.pal"

BlazikenLv50CardGfx::
	INCBIN "gfx/cards/blazikenlv50.2bpp"
	INCBIN "gfx/cards/blazikenlv50.pal"

PelipperLv30CardGfx::
	INCBIN "gfx/cards/pelipperlv30.2bpp"
	INCBIN "gfx/cards/pelipperlv30.pal"

SharpedoCardGfx::
	INCBIN "gfx/cards/sharpedo.2bpp"
	INCBIN "gfx/cards/sharpedo.pal"

SwampertLv46CardGfx::
	INCBIN "gfx/cards/swampertlv46.2bpp"
	INCBIN "gfx/cards/swampertlv46.pal"

CascoonCardGfx::
	INCBIN "gfx/cards/cascoon.2bpp"
	INCBIN "gfx/cards/cascoon.pal"

CombuskenLv29CardGfx::
	INCBIN "gfx/cards/combuskenlv29.2bpp"
	INCBIN "gfx/cards/combuskenlv29.pal"

SECTION "Card Gfx 14", ROMX

DelcattyLv31CardGfx::
	INCBIN "gfx/cards/delcattylv31.2bpp"
	INCBIN "gfx/cards/delcattylv31.pal"

GrovyleLv27CardGfx::
	INCBIN "gfx/cards/grovylelv27.2bpp"
	INCBIN "gfx/cards/grovylelv27.pal"

KirliaLv26CardGfx::
	INCBIN "gfx/cards/kirlialv26.2bpp"
	INCBIN "gfx/cards/kirlialv26.pal"

LaironLv34CardGfx::
	INCBIN "gfx/cards/laironlv34.2bpp"
	INCBIN "gfx/cards/laironlv34.pal"

MarshtompLv28CardGfx::
	INCBIN "gfx/cards/marshtomplv28.2bpp"
	INCBIN "gfx/cards/marshtomplv28.pal"

AronLv13CardGfx::
	INCBIN "gfx/cards/aronlv13.2bpp"
	INCBIN "gfx/cards/aronlv13.pal"

AronLv16CardGfx::
	INCBIN "gfx/cards/aronlv16.2bpp"
	INCBIN "gfx/cards/aronlv16.pal"

CarvanhaCardGfx::
	INCBIN "gfx/cards/carvanha.2bpp"
	INCBIN "gfx/cards/carvanha.pal"

ElectrikeLv12CardGfx::
	INCBIN "gfx/cards/electrikelv12.2bpp"
	INCBIN "gfx/cards/electrikelv12.pal"

MakuhitaLv14CardGfx::
	INCBIN "gfx/cards/makuhitalv14.2bpp"
	INCBIN "gfx/cards/makuhitalv14.pal"

MakuhitaLv16CardGfx::
	INCBIN "gfx/cards/makuhitalv16.2bpp"
	INCBIN "gfx/cards/makuhitalv16.pal"

MudkipLv12CardGfx::
	INCBIN "gfx/cards/mudkiplv12.2bpp"
	INCBIN "gfx/cards/mudkiplv12.pal"

PoochyenaLv10CardGfx::
	INCBIN "gfx/cards/poochyenalv10.2bpp"
	INCBIN "gfx/cards/poochyenalv10.pal"

PoochyenaLv14CardGfx::
	INCBIN "gfx/cards/poochyenalv14.2bpp"
	INCBIN "gfx/cards/poochyenalv14.pal"

RaltsLv11CardGfx::
	INCBIN "gfx/cards/raltslv11.2bpp"
	INCBIN "gfx/cards/raltslv11.pal"

RaltsLv14CardGfx::
	INCBIN "gfx/cards/raltslv14.2bpp"
	INCBIN "gfx/cards/raltslv14.pal"

SkittyLv12CardGfx::
	INCBIN "gfx/cards/skittylv12.2bpp"
	INCBIN "gfx/cards/skittylv12.pal"

TorchicLv12CardGfx::
	INCBIN "gfx/cards/torchiclv12.2bpp"
	INCBIN "gfx/cards/torchiclv12.pal"

TreeckoLv11CardGfx::
	INCBIN "gfx/cards/treeckolv11.2bpp"
	INCBIN "gfx/cards/treeckolv11.pal"

CacneaLv12CardGfx::
	INCBIN "gfx/cards/cacnealv12.2bpp"
	INCBIN "gfx/cards/cacnealv12.pal"

CacneaLv14CardGfx::
	INCBIN "gfx/cards/cacnealv14.2bpp"
	INCBIN "gfx/cards/cacnealv14.pal"

SECTION "Card Gfx 15", ROMX

CacturneCardGfx::
	INCBIN "gfx/cards/cacturne.2bpp"
	INCBIN "gfx/cards/cacturne.pal"

CyndaquilCardGfx::
	INCBIN "gfx/cards/cyndaquil.2bpp"
	INCBIN "gfx/cards/cyndaquil.pal"

QuilavaCardGfx::
	INCBIN "gfx/cards/quilava.2bpp"
	INCBIN "gfx/cards/quilava.pal"

TyphlosionExCardGfx::
	INCBIN "gfx/cards/typhlosionex.2bpp"
	INCBIN "gfx/cards/typhlosionex.pal"

BaltoyCardGfx::
	INCBIN "gfx/cards/baltoy.2bpp"
	INCBIN "gfx/cards/baltoy.pal"

BreloomLv30CardGfx::
	INCBIN "gfx/cards/breloomlv30.2bpp"
	INCBIN "gfx/cards/breloomlv30.pal"

ShroomishLv12CardGfx::
	INCBIN "gfx/cards/shroomishlv12.2bpp"
	INCBIN "gfx/cards/shroomishlv12.pal"

SeedotLv10CardGfx::
	INCBIN "gfx/cards/seedotlv10.2bpp"
	INCBIN "gfx/cards/seedotlv10.pal"

NuzleafLv26CardGfx::
	INCBIN "gfx/cards/nuzleaflv26.2bpp"
	INCBIN "gfx/cards/nuzleaflv26.pal"

ShiftryLv45CardGfx::
	INCBIN "gfx/cards/shiftrylv45.2bpp"
	INCBIN "gfx/cards/shiftrylv45.pal"

LotadLv11CardGfx::
	INCBIN "gfx/cards/lotadlv11.2bpp"
	INCBIN "gfx/cards/lotadlv11.pal"

LombreLv24CardGfx::
	INCBIN "gfx/cards/lombrelv24.2bpp"
	INCBIN "gfx/cards/lombrelv24.pal"

NatuCardGfx::
	INCBIN "gfx/cards/natu.2bpp"
	INCBIN "gfx/cards/natu.pal"

XatuCardGfx::
	INCBIN "gfx/cards/xatu.2bpp"
	INCBIN "gfx/cards/xatu.pal"

SandshrewCardGfx::
	INCBIN "gfx/cards/sandshrew.2bpp"
	INCBIN "gfx/cards/sandshrew.pal"

SandslashCardGfx::
	INCBIN "gfx/cards/sandslash.2bpp"
	INCBIN "gfx/cards/sandslash.pal"

SpearowCardGfx::
	INCBIN "gfx/cards/spearow.2bpp"
	INCBIN "gfx/cards/spearow.pal"

FearowCardGfx::
	INCBIN "gfx/cards/fearow.2bpp"
	INCBIN "gfx/cards/fearow.pal"

TrapinchCardGfx::
	INCBIN "gfx/cards/trapinch.2bpp"
	INCBIN "gfx/cards/trapinch.pal"

WingullLv10CardGfx::
	INCBIN "gfx/cards/wingulllv10.2bpp"
	INCBIN "gfx/cards/wingulllv10.pal"

EspeonCardGfx::
	INCBIN "gfx/cards/espeon.2bpp"
	INCBIN "gfx/cards/espeon.pal"

SECTION "Card Gfx 16", ROMX

UmbreonCardGfx::
	INCBIN "gfx/cards/umbreon.2bpp"
	INCBIN "gfx/cards/umbreon.pal"

SteelixCardGfx::
	INCBIN "gfx/cards/steelix.2bpp"
	INCBIN "gfx/cards/steelix.pal"

DelcattyLv34CardGfx::
	INCBIN "gfx/cards/delcattylv34.2bpp"
	INCBIN "gfx/cards/delcattylv34.pal"

KirliaLv30CardGfx::
	INCBIN "gfx/cards/kirlialv30.2bpp"
	INCBIN "gfx/cards/kirlialv30.pal"

LaironLv32CardGfx::
	INCBIN "gfx/cards/laironlv32.2bpp"
	INCBIN "gfx/cards/laironlv32.pal"

LinooneLv26CardGfx::
	INCBIN "gfx/cards/linoonelv26.2bpp"
	INCBIN "gfx/cards/linoonelv26.pal"

MurkrowCardGfx::
	INCBIN "gfx/cards/murkrow.2bpp"
	INCBIN "gfx/cards/murkrow.pal"

VigorothLv30CardGfx::
	INCBIN "gfx/cards/vigorothlv30.2bpp"
	INCBIN "gfx/cards/vigorothlv30.pal"

AronLv12CardGfx::
	INCBIN "gfx/cards/aronlv12.2bpp"
	INCBIN "gfx/cards/aronlv12.pal"

DunsparceCardGfx::
	INCBIN "gfx/cards/dunsparce.2bpp"
	INCBIN "gfx/cards/dunsparce.pal"

MarillCardGfx::
	INCBIN "gfx/cards/marill.2bpp"
	INCBIN "gfx/cards/marill.pal"

AzumarillCardGfx::
	INCBIN "gfx/cards/azumarill.2bpp"
	INCBIN "gfx/cards/azumarill.pal"

RaltsLv12CardGfx::
	INCBIN "gfx/cards/raltslv12.2bpp"
	INCBIN "gfx/cards/raltslv12.pal"

SkittyLv16CardGfx::
	INCBIN "gfx/cards/skittylv16.2bpp"
	INCBIN "gfx/cards/skittylv16.pal"

SlakothLv12CardGfx::
	INCBIN "gfx/cards/slakothlv12.2bpp"
	INCBIN "gfx/cards/slakothlv12.pal"

WailmerLv22CardGfx::
	INCBIN "gfx/cards/wailmerlv22.2bpp"
	INCBIN "gfx/cards/wailmerlv22.pal"

ZigzagoonLv11CardGfx::
	INCBIN "gfx/cards/zigzagoonlv11.2bpp"
	INCBIN "gfx/cards/zigzagoonlv11.pal"

WailordExCardGfx::
	INCBIN "gfx/cards/wailordex.2bpp"
	INCBIN "gfx/cards/wailordex.pal"

LunatoneCardGfx::
	INCBIN "gfx/cards/lunatone.2bpp"
	INCBIN "gfx/cards/lunatone.pal"

SolrockCardGfx::
	INCBIN "gfx/cards/solrock.2bpp"
	INCBIN "gfx/cards/solrock.pal"

MawileCardGfx::
	INCBIN "gfx/cards/mawile.2bpp"
	INCBIN "gfx/cards/mawile.pal"

SECTION "Card Gfx 17", ROMX

SableyeCardGfx::
	INCBIN "gfx/cards/sableye.2bpp"
	INCBIN "gfx/cards/sableye.pal"

KecleonCardGfx::
	INCBIN "gfx/cards/kecleon.2bpp"
	INCBIN "gfx/cards/kecleon.pal"

WobbuffetCardGfx::
	INCBIN "gfx/cards/wobbuffet.2bpp"
	INCBIN "gfx/cards/wobbuffet.pal"

PichuCardGfx::
	INCBIN "gfx/cards/pichu.2bpp"
	INCBIN "gfx/cards/pichu.pal"

AzurillCardGfx::
	INCBIN "gfx/cards/azurill.2bpp"
	INCBIN "gfx/cards/azurill.pal"

ElekidCardGfx::
	INCBIN "gfx/cards/elekid.2bpp"
	INCBIN "gfx/cards/elekid.pal"

WynautCardGfx::
	INCBIN "gfx/cards/wynaut.2bpp"
	INCBIN "gfx/cards/wynaut.pal"

BlazikenExCardGfx::
	INCBIN "gfx/cards/blazikenex.2bpp"
	INCBIN "gfx/cards/blazikenex.pal"

SwampertExCardGfx::
	INCBIN "gfx/cards/swampertex.2bpp"
	INCBIN "gfx/cards/swampertex.pal"

SceptileExCardGfx::
	INCBIN "gfx/cards/sceptileex.2bpp"
	INCBIN "gfx/cards/sceptileex.pal"

SuicuneExCardGfx::
	INCBIN "gfx/cards/suicuneex.2bpp"
	INCBIN "gfx/cards/suicuneex.pal"

RayquazaExCardGfx::
	INCBIN "gfx/cards/rayquazaex.2bpp"
	INCBIN "gfx/cards/rayquazaex.pal"

MagnemiteCardGfx::
	INCBIN "gfx/cards/magnemite.2bpp"
	INCBIN "gfx/cards/magnemite.pal"

MagnetonCardGfx::
	INCBIN "gfx/cards/magneton.2bpp"
	INCBIN "gfx/cards/magneton.pal"

OddishLv12CardGfx::
	INCBIN "gfx/cards/oddishlv12.2bpp"
	INCBIN "gfx/cards/oddishlv12.pal"

BellossomCardGfx::
	INCBIN "gfx/cards/bellossom.2bpp"
	INCBIN "gfx/cards/bellossom.pal"

TeamAquasElectrikeCardGfx::
	INCBIN "gfx/cards/teamaquaselectrike.2bpp"
	INCBIN "gfx/cards/teamaquaselectrike.pal"

TeamAquasManectricCardGfx::
	INCBIN "gfx/cards/teamaquasmanectric.2bpp"
	INCBIN "gfx/cards/teamaquasmanectric.pal"

TeamMagmasGroudonCardGfx::
	INCBIN "gfx/cards/teammagmasgroudon.2bpp"
	INCBIN "gfx/cards/teammagmasgroudon.pal"

TeamMagmasZangooseCardGfx::
	INCBIN "gfx/cards/teammagmaszangoose.2bpp"
	INCBIN "gfx/cards/teammagmaszangoose.pal"

TeamMagmasBaltoyCardGfx::
	INCBIN "gfx/cards/teammagmasbaltoy.2bpp"
	INCBIN "gfx/cards/teammagmasbaltoy.pal"

SECTION "Card Gfx 18", ROMX

TeamMagmasClaydolCardGfx::
	INCBIN "gfx/cards/teammagmasclaydol.2bpp"
	INCBIN "gfx/cards/teammagmasclaydol.pal"

TeamMagmasNumelCardGfx::
	INCBIN "gfx/cards/teammagmasnumel.2bpp"
	INCBIN "gfx/cards/teammagmasnumel.pal"

TeamMagmasCameruptCardGfx::
	INCBIN "gfx/cards/teammagmascamerupt.2bpp"
	INCBIN "gfx/cards/teammagmascamerupt.pal"

MaxieCardGfx::
	INCBIN "gfx/cards/maxie.2bpp"
	INCBIN "gfx/cards/maxie.pal"

TeamMagmaBallCardGfx::
	INCBIN "gfx/cards/teammagmaball.2bpp"
	INCBIN "gfx/cards/teammagmaball.pal"

TeamMagmaConspiratorCardGfx::
	INCBIN "gfx/cards/teammagmaconspirator.2bpp"
	INCBIN "gfx/cards/teammagmaconspirator.pal"

MagmaEnergyCardGfx::
	INCBIN "gfx/cards/magmaenergy.2bpp"
	INCBIN "gfx/cards/magmaenergy.pal"

MagnetonLv32CardGfx::
	INCBIN "gfx/cards/magnetonlv32.2bpp"
	INCBIN "gfx/cards/magnetonlv32.pal"

GrimerCardGfx::
	INCBIN "gfx/cards/grimer.2bpp"
	INCBIN "gfx/cards/grimer.pal"

MukExCardGfx::
	INCBIN "gfx/cards/mukex.2bpp"
	INCBIN "gfx/cards/mukex.pal"

ShuppetLv15CardGfx::
	INCBIN "gfx/cards/shuppetlv15.2bpp"
	INCBIN "gfx/cards/shuppetlv15.pal"

ShuppetLv12CardGfx::
	INCBIN "gfx/cards/shuppetlv12.2bpp"
	INCBIN "gfx/cards/shuppetlv12.pal"

BanetteCardGfx::
	INCBIN "gfx/cards/banette.2bpp"
	INCBIN "gfx/cards/banette.pal"

ZubatCardGfx::
	INCBIN "gfx/cards/zubat.2bpp"
	INCBIN "gfx/cards/zubat.pal"

GolbatCardGfx::
	INCBIN "gfx/cards/golbat.2bpp"
	INCBIN "gfx/cards/golbat.pal"

CrobatCardGfx::
	INCBIN "gfx/cards/crobat.2bpp"
	INCBIN "gfx/cards/crobat.pal"

WhismurCardGfx::
	INCBIN "gfx/cards/whismur.2bpp"
	INCBIN "gfx/cards/whismur.pal"

LoudredCardGfx::
	INCBIN "gfx/cards/loudred.2bpp"
	INCBIN "gfx/cards/loudred.pal"

ExploudCardGfx::
	INCBIN "gfx/cards/exploud.2bpp"
	INCBIN "gfx/cards/exploud.pal"

MedititeLv11CardGfx::
	INCBIN "gfx/cards/medititelv11.2bpp"
	INCBIN "gfx/cards/medititelv11.pal"

MedititeLv13CardGfx::
	INCBIN "gfx/cards/medititelv13.2bpp"
	INCBIN "gfx/cards/medititelv13.pal"

SECTION "Card Gfx 19", ROMX

MedichamLv32CardGfx::
	INCBIN "gfx/cards/medichamlv32.2bpp"
	INCBIN "gfx/cards/medichamlv32.pal"

MedichamLv38CardGfx::
	INCBIN "gfx/cards/medichamlv38.2bpp"
	INCBIN "gfx/cards/medichamlv38.pal"

ChinchouLv12CardGfx::
	INCBIN "gfx/cards/chinchoulv12.2bpp"
	INCBIN "gfx/cards/chinchoulv12.pal"

ChinchouLv14CardGfx::
	INCBIN "gfx/cards/chinchoulv14.2bpp"
	INCBIN "gfx/cards/chinchoulv14.pal"

LanturnCardGfx::
	INCBIN "gfx/cards/lanturn.2bpp"
	INCBIN "gfx/cards/lanturn.pal"

BeldumLv14CardGfx::
	INCBIN "gfx/cards/beldumlv14.2bpp"
	INCBIN "gfx/cards/beldumlv14.pal"

BeldumLv11CardGfx::
	INCBIN "gfx/cards/beldumlv11.2bpp"
	INCBIN "gfx/cards/beldumlv11.pal"

MetangLv30CardGfx::
	INCBIN "gfx/cards/metanglv30.2bpp"
	INCBIN "gfx/cards/metanglv30.pal"

MetangLv27CardGfx::
	INCBIN "gfx/cards/metanglv27.2bpp"
	INCBIN "gfx/cards/metanglv27.pal"

MetagrossCardGfx::
	INCBIN "gfx/cards/metagross.2bpp"
	INCBIN "gfx/cards/metagross.pal"

ClamperlCardGfx::
	INCBIN "gfx/cards/clamperl.2bpp"
	INCBIN "gfx/cards/clamperl.pal"

GorebyssCardGfx::
	INCBIN "gfx/cards/gorebyss.2bpp"
	INCBIN "gfx/cards/gorebyss.pal"

FeebasCardGfx::
	INCBIN "gfx/cards/feebas.2bpp"
	INCBIN "gfx/cards/feebas.pal"

MiloticCardGfx::
	INCBIN "gfx/cards/milotic.2bpp"
	INCBIN "gfx/cards/milotic.pal"

SphealCardGfx::
	INCBIN "gfx/cards/spheal.2bpp"
	INCBIN "gfx/cards/spheal.pal"

SealeoCardGfx::
	INCBIN "gfx/cards/sealeo.2bpp"
	INCBIN "gfx/cards/sealeo.pal"

WalreinCardGfx::
	INCBIN "gfx/cards/walrein.2bpp"
	INCBIN "gfx/cards/walrein.pal"

VileplumeCardGfx::
	INCBIN "gfx/cards/vileplume.2bpp"
	INCBIN "gfx/cards/vileplume.pal"

TeamAquasKyogreCardGfx::
	INCBIN "gfx/cards/teamaquaskyogre.2bpp"
	INCBIN "gfx/cards/teamaquaskyogre.pal"

TeamAquasSeviperCardGfx::
	INCBIN "gfx/cards/teamaquasseviper.2bpp"
	INCBIN "gfx/cards/teamaquasseviper.pal"

TeamAquasElectrikeLv12CardGfx::
	INCBIN "gfx/cards/teamaquaselectrikelv12.2bpp"
	INCBIN "gfx/cards/teamaquaselectrikelv12.pal"

SECTION "Card Gfx 20", ROMX

TeamAquasManectricLv32CardGfx::
	INCBIN "gfx/cards/teamaquasmanectriclv32.2bpp"
	INCBIN "gfx/cards/teamaquasmanectriclv32.pal"

SentretCardGfx::
	INCBIN "gfx/cards/sentret.2bpp"
	INCBIN "gfx/cards/sentret.pal"

FurretCardGfx::
	INCBIN "gfx/cards/furret.2bpp"
	INCBIN "gfx/cards/furret.pal"

DittoCardGfx::
	INCBIN "gfx/cards/ditto.2bpp"
	INCBIN "gfx/cards/ditto.pal"

TeamAquaConspiratorCardGfx::
	INCBIN "gfx/cards/teamaquaconspirator.2bpp"
	INCBIN "gfx/cards/teamaquaconspirator.pal"

DoubleRainbowEnergyCardGfx::
	INCBIN "gfx/cards/doublerainbowenergy.2bpp"
	INCBIN "gfx/cards/doublerainbowenergy.pal"

IslandCaveCardGfx::
	INCBIN "gfx/cards/islandcave.2bpp"
	INCBIN "gfx/cards/islandcave.pal"

JugglerCardGfx::
	INCBIN "gfx/cards/juggler.2bpp"
	INCBIN "gfx/cards/juggler.pal"

MasterBallCardGfx::
	INCBIN "gfx/cards/masterball.2bpp"
	INCBIN "gfx/cards/masterball.pal"

FastBallCardGfx::
	INCBIN "gfx/cards/fastball.2bpp"
	INCBIN "gfx/cards/fastball.pal"

RelicHunterCardGfx::
	INCBIN "gfx/cards/relichunter.2bpp"
	INCBIN "gfx/cards/relichunter.pal"

ApricornMakerCardGfx::
	INCBIN "gfx/cards/apricornmaker.2bpp"
	INCBIN "gfx/cards/apricornmaker.pal"

TravelingSalesmanCardGfx::
	INCBIN "gfx/cards/travelingsalesman.2bpp"
	INCBIN "gfx/cards/travelingsalesman.pal"

MysteryZoneCardGfx::
	INCBIN "gfx/cards/mysteryzone.2bpp"
	INCBIN "gfx/cards/mysteryzone.pal"

AncientRuinsCardGfx::
	INCBIN "gfx/cards/ancientruins.2bpp"
	INCBIN "gfx/cards/ancientruins.pal"

AncientTechnicalMachineRockCardGfx::
	INCBIN "gfx/cards/ancienttechnicalmachinerock.2bpp"
	INCBIN "gfx/cards/ancienttechnicalmachinerock.pal"

SwabluCardGfx::
	INCBIN "gfx/cards/swablu.2bpp"
	INCBIN "gfx/cards/swablu.pal"

AltariaCardGfx::
	INCBIN "gfx/cards/altaria.2bpp"
	INCBIN "gfx/cards/altaria.pal"

TrapinchLv14CardGfx::
	INCBIN "gfx/cards/trapinchlv14.2bpp"
	INCBIN "gfx/cards/trapinchlv14.pal"

VibravaLv38CardGfx::
	INCBIN "gfx/cards/vibravalv38.2bpp"
	INCBIN "gfx/cards/vibravalv38.pal"

VibravaLv35CardGfx::
	INCBIN "gfx/cards/vibravalv35.2bpp"
	INCBIN "gfx/cards/vibravalv35.pal"

SECTION "Card Gfx 21", ROMX

FlygonLv57CardGfx::
	INCBIN "gfx/cards/flygonlv57.2bpp"
	INCBIN "gfx/cards/flygonlv57.pal"

FlygonLv52CardGfx::
	INCBIN "gfx/cards/flygonlv52.2bpp"
	INCBIN "gfx/cards/flygonlv52.pal"

BagonLv17CardGfx::
	INCBIN "gfx/cards/bagonlv17.2bpp"
	INCBIN "gfx/cards/bagonlv17.pal"

BagonLv12CardGfx::
	INCBIN "gfx/cards/bagonlv12.2bpp"
	INCBIN "gfx/cards/bagonlv12.pal"

ShelgonLv38CardGfx::
	INCBIN "gfx/cards/shelgonlv38.2bpp"
	INCBIN "gfx/cards/shelgonlv38.pal"

ShelgonLv34CardGfx::
	INCBIN "gfx/cards/shelgonlv34.2bpp"
	INCBIN "gfx/cards/shelgonlv34.pal"

SalamenceLv60CardGfx::
	INCBIN "gfx/cards/salamencelv60.2bpp"
	INCBIN "gfx/cards/salamencelv60.pal"

SalamenceLv54CardGfx::
	INCBIN "gfx/cards/salamencelv54.2bpp"
	INCBIN "gfx/cards/salamencelv54.pal"

DratiniLv15CardGfx::
	INCBIN "gfx/cards/dratinilv15.2bpp"
	INCBIN "gfx/cards/dratinilv15.pal"

DragonairCardGfx::
	INCBIN "gfx/cards/dragonair.2bpp"
	INCBIN "gfx/cards/dragonair.pal"

MagikarpCardGfx::
	INCBIN "gfx/cards/magikarp.2bpp"
	INCBIN "gfx/cards/magikarp.pal"

GyaradosCardGfx::
	INCBIN "gfx/cards/gyarados.2bpp"
	INCBIN "gfx/cards/gyarados.pal"

HorseaLv14CardGfx::
	INCBIN "gfx/cards/horsealv14.2bpp"
	INCBIN "gfx/cards/horsealv14.pal"

HorseaLv17CardGfx::
	INCBIN "gfx/cards/horsealv17.2bpp"
	INCBIN "gfx/cards/horsealv17.pal"

SeadraLv35CardGfx::
	INCBIN "gfx/cards/seadralv35.2bpp"
	INCBIN "gfx/cards/seadralv35.pal"

SeadraLv32CardGfx::
	INCBIN "gfx/cards/seadralv32.2bpp"
	INCBIN "gfx/cards/seadralv32.pal"

GeodudeLv15CardGfx::
	INCBIN "gfx/cards/geodudelv15.2bpp"
	INCBIN "gfx/cards/geodudelv15.pal"

GeodudeLv12CardGfx::
	INCBIN "gfx/cards/geodudelv12.2bpp"
	INCBIN "gfx/cards/geodudelv12.pal"

GravelerLv33CardGfx::
	INCBIN "gfx/cards/gravelerlv33.2bpp"
	INCBIN "gfx/cards/gravelerlv33.pal"

GravelerLv29CardGfx::
	INCBIN "gfx/cards/gravelerlv29.2bpp"
	INCBIN "gfx/cards/gravelerlv29.pal"

GolemCardGfx::
	INCBIN "gfx/cards/golem.2bpp"
	INCBIN "gfx/cards/golem.pal"

SECTION "Card Gfx 22", ROMX

MareepCardGfx::
	INCBIN "gfx/cards/mareep.2bpp"
	INCBIN "gfx/cards/mareep.pal"

FlaaffyCardGfx::
	INCBIN "gfx/cards/flaaffy.2bpp"
	INCBIN "gfx/cards/flaaffy.pal"

SlugmaCardGfx::
	INCBIN "gfx/cards/slugma.2bpp"
	INCBIN "gfx/cards/slugma.pal"

JigglypuffLv13CardGfx::
	INCBIN "gfx/cards/jigglypufflv13.2bpp"
	INCBIN "gfx/cards/jigglypufflv13.pal"

JigglypuffLv16CardGfx::
	INCBIN "gfx/cards/jigglypufflv16.2bpp"
	INCBIN "gfx/cards/jigglypufflv16.pal"

VulpixCardGfx::
	INCBIN "gfx/cards/vulpix.2bpp"
	INCBIN "gfx/cards/vulpix.pal"

NinetalesCardGfx::
	INCBIN "gfx/cards/ninetales.2bpp"
	INCBIN "gfx/cards/ninetales.pal"

GroudonCardGfx::
	INCBIN "gfx/cards/groudon.2bpp"
	INCBIN "gfx/cards/groudon.pal"

GolemExCardGfx::
	INCBIN "gfx/cards/golemex.2bpp"
	INCBIN "gfx/cards/golemex.pal"

LatiasExCardGfx::
	INCBIN "gfx/cards/latiasex.2bpp"
	INCBIN "gfx/cards/latiasex.pal"

LatiosExCardGfx::
	INCBIN "gfx/cards/latiosex.2bpp"
	INCBIN "gfx/cards/latiosex.pal"

MagcargoExCardGfx::
	INCBIN "gfx/cards/magcargoex.2bpp"
	INCBIN "gfx/cards/magcargoex.pal"

CradilyExCardGfx::
	INCBIN "gfx/cards/cradilyex.2bpp"
	INCBIN "gfx/cards/cradilyex.pal"

EnteiExCardGfx::
	INCBIN "gfx/cards/enteiex.2bpp"
	INCBIN "gfx/cards/enteiex.pal"

RaikouExCardGfx::
	INCBIN "gfx/cards/raikouex.2bpp"
	INCBIN "gfx/cards/raikouex.pal"

MetagrossExCardGfx::
	INCBIN "gfx/cards/metagrossex.2bpp"
	INCBIN "gfx/cards/metagrossex.pal"

NinetalesExCardGfx::
	INCBIN "gfx/cards/ninetalesex.2bpp"
	INCBIN "gfx/cards/ninetalesex.pal"

RegisteelExCardGfx::
	INCBIN "gfx/cards/registeelex.2bpp"
	INCBIN "gfx/cards/registeelex.pal"

WigglytuffExCardGfx::
	INCBIN "gfx/cards/wigglytuffex.2bpp"
	INCBIN "gfx/cards/wigglytuffex.pal"

AmpharosExCardGfx::
	INCBIN "gfx/cards/ampharosex.2bpp"
	INCBIN "gfx/cards/ampharosex.pal"

DragoniteExCardGfx::
	INCBIN "gfx/cards/dragoniteex.2bpp"
	INCBIN "gfx/cards/dragoniteex.pal"

SECTION "Card Gfx 23", ROMX

KingdraExCardGfx::
	INCBIN "gfx/cards/kingdraex.2bpp"
	INCBIN "gfx/cards/kingdraex.pal"

GroudonExCardGfx::
	INCBIN "gfx/cards/groudonex.2bpp"
	INCBIN "gfx/cards/groudonex.pal"

KyogreExCardGfx::
	INCBIN "gfx/cards/kyogreex.2bpp"
	INCBIN "gfx/cards/kyogreex.pal"

RegiceExCardGfx::
	INCBIN "gfx/cards/regiceex.2bpp"
	INCBIN "gfx/cards/regiceex.pal"

RegirockExCardGfx::
	INCBIN "gfx/cards/regirockex.2bpp"
	INCBIN "gfx/cards/regirockex.pal"

VileplumeExCardGfx::
	INCBIN "gfx/cards/vileplumeex.2bpp"
	INCBIN "gfx/cards/vileplumeex.pal"

TeamAquasCrawdauntLv34CardGfx::
	INCBIN "gfx/cards/teamaquascrawdauntlv34.2bpp"
	INCBIN "gfx/cards/teamaquascrawdauntlv34.pal"

TeamAquasMightyenaLv32CardGfx::
	INCBIN "gfx/cards/teamaquasmightyenalv32.2bpp"
	INCBIN "gfx/cards/teamaquasmightyenalv32.pal"

TeamAquasSealeoLv32CardGfx::
	INCBIN "gfx/cards/teamaquassealeolv32.2bpp"
	INCBIN "gfx/cards/teamaquassealeolv32.pal"

TeamAquasSharpedoLv36CardGfx::
	INCBIN "gfx/cards/teamaquassharpedolv36.2bpp"
	INCBIN "gfx/cards/teamaquassharpedolv36.pal"

TeamAquasCarvanhaLv19CardGfx::
	INCBIN "gfx/cards/teamaquascarvanhalv19.2bpp"
	INCBIN "gfx/cards/teamaquascarvanhalv19.pal"

TeamAquasCorphishLv18CardGfx::
	INCBIN "gfx/cards/teamaquascorphishlv18.2bpp"
	INCBIN "gfx/cards/teamaquascorphishlv18.pal"

TeamAquasMightyenaLv38CardGfx::
	INCBIN "gfx/cards/teamaquasmightyenalv38.2bpp"
	INCBIN "gfx/cards/teamaquasmightyenalv38.pal"

TeamAquasSealeoLv36CardGfx::
	INCBIN "gfx/cards/teamaquassealeolv36.2bpp"
	INCBIN "gfx/cards/teamaquassealeolv36.pal"

TeamAquasCarvanhaLv12CardGfx::
	INCBIN "gfx/cards/teamaquascarvanhalv12.2bpp"
	INCBIN "gfx/cards/teamaquascarvanhalv12.pal"

TeamAquasChinchouCardGfx::
	INCBIN "gfx/cards/teamaquaschinchou.2bpp"
	INCBIN "gfx/cards/teamaquaschinchou.pal"

TeamAquasCorphishLv12CardGfx::
	INCBIN "gfx/cards/teamaquascorphishlv12.2bpp"
	INCBIN "gfx/cards/teamaquascorphishlv12.pal"

TeamAquasPoochyenaLv11CardGfx::
	INCBIN "gfx/cards/teamaquaspoochyenalv11.2bpp"
	INCBIN "gfx/cards/teamaquaspoochyenalv11.pal"

TeamAquasPoochyenaLv15CardGfx::
	INCBIN "gfx/cards/teamaquaspoochyenalv15.2bpp"
	INCBIN "gfx/cards/teamaquaspoochyenalv15.pal"

TeamAquasSphealLv10CardGfx::
	INCBIN "gfx/cards/teamaquasspheallv10.2bpp"
	INCBIN "gfx/cards/teamaquasspheallv10.pal"

TeamAquasSphealLv16CardGfx::
	INCBIN "gfx/cards/teamaquasspheallv16.2bpp"
	INCBIN "gfx/cards/teamaquasspheallv16.pal"

SECTION "Card Gfx 24", ROMX

TeamMagmasLaironLv36CardGfx::
	INCBIN "gfx/cards/teammagmaslaironlv36.2bpp"
	INCBIN "gfx/cards/teammagmaslaironlv36.pal"

TeamMagmasMightyenaLv32CardGfx::
	INCBIN "gfx/cards/teammagmasmightyenalv32.2bpp"
	INCBIN "gfx/cards/teammagmasmightyenalv32.pal"

TeamMagmasRhydonLv36CardGfx::
	INCBIN "gfx/cards/teammagmasrhydonlv36.2bpp"
	INCBIN "gfx/cards/teammagmasrhydonlv36.pal"

TeamMagmasHoundoomLv34CardGfx::
	INCBIN "gfx/cards/teammagmashoundoomlv34.2bpp"
	INCBIN "gfx/cards/teammagmashoundoomlv34.pal"

TeamMagmasHoundourLv17CardGfx::
	INCBIN "gfx/cards/teammagmashoundourlv17.2bpp"
	INCBIN "gfx/cards/teammagmashoundourlv17.pal"

TeamMagmasLaironLv30CardGfx::
	INCBIN "gfx/cards/teammagmaslaironlv30.2bpp"
	INCBIN "gfx/cards/teammagmaslaironlv30.pal"

TeamMagmasRhyhornLv19CardGfx::
	INCBIN "gfx/cards/teammagmasrhyhornlv19.2bpp"
	INCBIN "gfx/cards/teammagmasrhyhornlv19.pal"

TeamMagmasAronLv13CardGfx::
	INCBIN "gfx/cards/teammagmasaronlv13.2bpp"
	INCBIN "gfx/cards/teammagmasaronlv13.pal"

TeamMagmasAronLv15CardGfx::
	INCBIN "gfx/cards/teammagmasaronlv15.2bpp"
	INCBIN "gfx/cards/teammagmasaronlv15.pal"

TeamMagmasHoundourLv13CardGfx::
	INCBIN "gfx/cards/teammagmashoundourlv13.2bpp"
	INCBIN "gfx/cards/teammagmashoundourlv13.pal"

TeamMagmasPoochyenaLv11CardGfx::
	INCBIN "gfx/cards/teammagmaspoochyenalv11.2bpp"
	INCBIN "gfx/cards/teammagmaspoochyenalv11.pal"

TeamMagmasPoochyenaLv15CardGfx::
	INCBIN "gfx/cards/teammagmaspoochyenalv15.2bpp"
	INCBIN "gfx/cards/teammagmaspoochyenalv15.pal"

TeamMagmasRhyhornLv14CardGfx::
	INCBIN "gfx/cards/teammagmasrhyhornlv14.2bpp"
	INCBIN "gfx/cards/teammagmasrhyhornlv14.pal"

StaryuCardGfx::
	INCBIN "gfx/cards/staryu.2bpp"
	INCBIN "gfx/cards/staryu.pal"

TentacoolCardGfx::
	INCBIN "gfx/cards/tentacool.2bpp"
	INCBIN "gfx/cards/tentacool.pal"

VoltorbCardGfx::
	INCBIN "gfx/cards/voltorb.2bpp"
	INCBIN "gfx/cards/voltorb.pal"

MinunLv24CardGfx::
	INCBIN "gfx/cards/minunlv24.2bpp"
	INCBIN "gfx/cards/minunlv24.pal"

PlusleLv24CardGfx::
	INCBIN "gfx/cards/pluslelv24.2bpp"
	INCBIN "gfx/cards/pluslelv24.pal"

ShedinjaCardGfx::
	INCBIN "gfx/cards/shedinja.2bpp"
	INCBIN "gfx/cards/shedinja.pal"

NinjaskLv33CardGfx::
	INCBIN "gfx/cards/ninjasklv33.2bpp"
	INCBIN "gfx/cards/ninjasklv33.pal"

SECTION "Card Gfx 25", ROMX

WhiscashCardGfx::
	INCBIN "gfx/cards/whiscash.2bpp"
	INCBIN "gfx/cards/whiscash.pal"

ClaydolLv36CardGfx::
	INCBIN "gfx/cards/claydollv36.2bpp"
	INCBIN "gfx/cards/claydollv36.pal"

CastformCardGfx::
	INCBIN "gfx/cards/castform.2bpp"
	INCBIN "gfx/cards/castform.pal"

RainCastformCardGfx::
	INCBIN "gfx/cards/raincastform.2bpp"
	INCBIN "gfx/cards/raincastform.pal"

SnowCloudCastformCardGfx::
	INCBIN "gfx/cards/snowcloudcastform.2bpp"
	INCBIN "gfx/cards/snowcloudcastform.pal"

SunnyCastformCardGfx::
	INCBIN "gfx/cards/sunnycastform.2bpp"
	INCBIN "gfx/cards/sunnycastform.pal"

RelicanthCardGfx::
	INCBIN "gfx/cards/relicanth.2bpp"
	INCBIN "gfx/cards/relicanth.pal"

DodrioCardGfx::
	INCBIN "gfx/cards/dodrio.2bpp"
	INCBIN "gfx/cards/dodrio.pal"

RhydonCardGfx::
	INCBIN "gfx/cards/rhydon.2bpp"
	INCBIN "gfx/cards/rhydon.pal"

BalloonBerryCardGfx::
	INCBIN "gfx/cards/balloonberry.2bpp"
	INCBIN "gfx/cards/balloonberry.pal"

BufferPieceCardGfx::
	INCBIN "gfx/cards/bufferpiece.2bpp"
	INCBIN "gfx/cards/bufferpiece.pal"

EnergyRecycleSystemCardGfx::
	INCBIN "gfx/cards/energyrecyclesystem.2bpp"
	INCBIN "gfx/cards/energyrecyclesystem.pal"

AncientTechnicalMachineIceCardGfx::
	INCBIN "gfx/cards/ancienttechnicalmachineice.2bpp"
	INCBIN "gfx/cards/ancienttechnicalmachineice.pal"

AncientTechnicalMachineSteelCardGfx::
	INCBIN "gfx/cards/ancienttechnicalmachinesteel.2bpp"
	INCBIN "gfx/cards/ancienttechnicalmachinesteel.pal"

AncientTombCardGfx::
	INCBIN "gfx/cards/ancienttomb.2bpp"
	INCBIN "gfx/cards/ancienttomb.pal"

LifeHerbCardGfx::
	INCBIN "gfx/cards/lifeherb.2bpp"
	INCBIN "gfx/cards/lifeherb.pal"

