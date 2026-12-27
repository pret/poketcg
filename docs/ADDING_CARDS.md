# Adding a card

Card IDs are two bytes. This hack uses `$001`–`$0fd`, and `$1ff` is the highest possible one
(the save data has 9 bits for each card of a deck). Always add new cards at the end:
save data refers to cards by ID.

1. **ID:** add a `const` before `NUM_CARDS` in `src/constants/card_constants.asm`.
2. **Data:** in `src/data/cards.asm`, add a `card_pointer` before the final `NULL` in `CardPointers`
   (same order as the IDs), then the card itself. It can be in any ROM bank. Copying a similar card is easiest.
   Cards that share a `Name` text count together towards the 4-per-deck limit.
3. **Text:** add names and descriptions to `src/text/text14.asm`, and a `textpointer` for each
   at the end of `src/text/text_offsets.asm`. Keep lines to about 36 characters.
4. **Effect:** add a command list to `src/engine/duel/effect_commands.asm`. Reuse functions from
   `effect_functions.asm` where you can: its ROM bank is nearly full.
5. **Album total:** raise the matching `NUM_CARDS_*` in `src/constants/menu_constants.asm`.
   Keep each set under 100 cards (the album shows two digits), and each tab of the deck builder
   under 160 (`MAX_CARDS_IN_CARD_LIST`).
6. **Art:** add a 64×48 indexed PNG with exactly 4 colors, ordered light to dark, to
   `src/gfx/cards/`. Include its `.2bpp` and `.pal` under `Card Gfx 12` in `src/gfx.asm`.

Boosters pick cards by set and rarity, so a new card appears in packs automatically.

## Where space came from

| Moved | From bank | To bank |
|---|---|---|
| Decks | `$0c` | `$09` |
| The last texts of `text1.asm` | `$0d` | `$1a` (`text14.asm`) |
| New card art | – | `$3c` |

## Third and fourth attacks

Pokémon have room for two attacks or Pokémon Powers in `data/cards.asm`. For a third or fourth:

1. Add an entry to `data/extra_attacks.asm`: a new `EXTRA_ATTACKS_*` constant, a pointer in
   `ExtraAttackPointers`, and the attacks in the same format as in `data/cards.asm`
   (`no_attack` for an unused slot).
2. In the card, replace the `db 0` after the Pokédex number with that constant.

Fill the slots in order: the overview page only switches to its compact one-row-per-attack
layout when slot 3 is used.

## Types

There are 9 types: Fire, Grass, Lightning, Water, Fighting, Psychic, Metal, Darkness and Colorless.
Use `TYPE_PKMN_DARKNESS` / `TYPE_PKMN_METAL` for the card type, `WR_DARKNESS` / `WR_METAL` for
Weakness and Resistance, and `energy DARKNESS, 1, COLORLESS, 2` style costs. Energy card types are
now $10-$18 and Trainers $20 (bits 4 and 5), and an attack's cost is `ENERGY_COST_LENGTH` (5) bytes.

## Pokémon-ex art

A Pokémon-ex card gets its own copy of the art with an "ex" badge in the corner, so it can be told apart
at a glance. Make it with `python3 tools/add_ex_badge.py src/gfx/cards/<regular>.png src/gfx/cards/<name>ex.png`,
add a `<Name>ExCardGfx` entry at the end of `src/gfx.asm`, and point the card's `gfx` line at it.

## Card IDs in code

- A card ID goes in `de` (`GetCardIDFromDeckIndex`, `LoadCardDataToBuffer1_FromCardID`, `GetCardName`...).
  Routines that need two take the second one in `bc`.
- `$0000` means no card, and ends lists of card IDs. Lists of deck indexes (0–59) still end in `$ff`.
- Compare with the macros in `src/macros/code.asm`:

| Macro | What it does |
|---|---|
| `cp16 CARD` | compares `de`, with the same flags as `cp` |
| `cp16_small CARD` | same, but 3 bytes instead of 8, and slower. For banks that are nearly full, such as the effect functions |
| `cp16_var wVar, CARD` | compares a variable, such as `wLoadedCard1ID`. Only sets the zero flag |
| `ld_de_var`, `ld_var_de`, `ld_var_var` | copy a card ID between variables and `de` |

- Decks in save data are packed: 60 low bytes, then 60 high bits. `UnpackDeck` and `PackDeck` in
  `src/engine/card_ids.asm` convert them to and from a list of card IDs.
- `python3 tools/convert_card_ids.py --check` lists every card that is still used as a single byte.
  Without `--check` it also converts the usual patterns of 1-byte code, so it's worth running after
  merging a branch that was made before this change.
