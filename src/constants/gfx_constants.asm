; cgb palette size
DEF palettes EQUS "* PAL_SIZE"

DEF NUM_BACKGROUND_PALETTES EQU 8
DEF NUM_OBJECT_PALETTES     EQU 8

DEF PALRGB_WHITE EQU (COLOR_CH_MAX << B_COLOR_BLUE) | (COLOR_CH_MAX << B_COLOR_GREEN) | (COLOR_CH_MAX << B_COLOR_RED)

; tile size
DEF tiles EQUS "* TILE_SIZE"

DEF TILE_SIZE_1BPP EQU 8 ; bytes
DEF tiles_1bpp EQUS "* TILE_SIZE_1BPP"

; icon tile offsets
DEF ICON_TILE_BASIC_POKEMON   EQU $d0
DEF ICON_TILE_STAGE_1_POKEMON EQU $d4
DEF ICON_TILE_STAGE_2_POKEMON EQU $d8
DEF ICON_TILE_TRAINER         EQU $dc

DEF ICON_TILE_FIRE            EQU $e0
DEF ICON_TILE_GRASS           EQU $e4
DEF ICON_TILE_LIGHTNING       EQU $e8
DEF ICON_TILE_WATER           EQU $ec
DEF ICON_TILE_FIGHTING        EQU $f0
DEF ICON_TILE_PSYCHIC         EQU $f4
DEF ICON_TILE_METAL           EQU $f8
DEF ICON_TILE_COLORLESS       EQU $fc
; on CGB, the Darkness symbol is tile $fc of VRAM bank 1 (no room in bank 0);
; on DMG/SGB, the Colorless symbol stands in for it
DEF ICON_TILE_DARKNESS        EQU $fc
DEF ICON_DARKNESS_ATTR        EQU %1000 | 3 ; VRAM bank 1, palette 3
DEF ICON_TILE_ENERGY          EQU $14 ; only loaded by DrawCardTypeIcons

; graphics table constants
; (see src/engine/gfx/gfx_table_pointers.asm)
RSRESET
DEF GFXTABLE_TILEMAPS          RW ; $0
DEF GFXTABLE_TILESETS          RW ; $2
DEF GFXTABLE_SPRITES           RW ; $4
DEF GFXTABLE_SPRITE_ANIMATIONS RW ; $6
DEF GFXTABLE_PALETTES          RW ; $8
