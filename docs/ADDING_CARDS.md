# Adding a card

Card IDs are two bytes. This hack uses `$001`–`$0fd`, and `$1ff` is the highest possible one
(the save data has 9 bits for each card of a deck). Always add new cards at the end:
save data refers to cards by ID.

1. **ID:** add a `const` before `NUM_CARDS` in `src/constants/card_constants.asm`.
2. **Data:** in `src/data/cards.asm`, add a `card_pointer` before the final `NULL` in `CardPointers`
   (same order as the IDs), then the card itself. It can be in any ROM bank. Copying a similar card is easiest.
   Cards that share a `Name` text count together towards the 4-per-deck limit.
3. **Text:** add names and descriptions to `src/text/text16.asm` (14 and 15 are full), and a `textpointer` for each
   at the end of `src/text/text_offsets.asm`. Keep lines to about 36 characters.
4. **Effect:** add a command list to `src/engine/duel/effect_commands.asm`. Reuse functions from
   `effect_functions.asm` where you can: its ROM bank is nearly full.
5. **Album total:** raise the matching `NUM_CARDS_*` in `src/constants/menu_constants.asm`.
   Keep card names to 26 characters including the level, or the album cuts them off.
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

## Where new cards go

`src/data/cards.asm` has the list of all cards (`CardPointers`), but its bank is almost full, so the data of new cards
goes in `src/data/cards2.asm`. Update the number of cards per set in `src/constants/menu_constants.asm` too, or the album
shows the wrong total.

## Pokémon-ex

Add the card's ID to `PokemonExCardIDs` in `src/engine/duel/effect_functions2.asm`, so that it gives 2 Prize cards.


A Pokémon-ex card gets its own copy of the art with an "ex" badge in the corner, so it can be told apart
at a glance. Make it with `python3 tools/add_ex_badge.py src/gfx/cards/<regular>.png src/gfx/cards/<name>ex.png`,
add a `<Name>ExCardGfx` entry at the end of `src/gfx.asm`, and point the card's `gfx` line at it.

## Card IDs in code

- A card ID goes in `de` (`GetCardIDFromDeckIndex`, `LoadCardDataToBuffer1_FromCardID`, `GetCardName`...).
  Routines that need two take the second one in `bc`.
- Add new cards at the end of the list, so that existing cards keep their numbers and saves still work. If the numbers do
  change, also change the last byte of the save signature in `src/home/clear_sram.asm`, so that old saves are erased.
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
- `python3 tools/check_bank_calls.py` finds calls to a routine in another ROM bank, which build fine but run the wrong
  code. Run it after each build.
- `python3 tools/convert_card_ids.py --check` lists every card that is still used as a single byte.
  Without `--check` it also converts the usual patterns of 1-byte code, so it's worth running after
  merging a branch that was made before this change.

## Trainer kinds

Every Trainer card ends with a `db TRAINER_*` byte after its descriptions: `TRAINER_ITEM`, `TRAINER_SUPPORTER`
for a card limited to one per turn, `TRAINER_TOOL` for a card attached to a Pokémon, `TRAINER_STADIUM`, or `TRAINER_TECHNICAL_MACHINE`. `CheckCantPlaySupporter` and `PutPlayedTrainerAway` in `src/engine/duel/core.asm`
handle the rule. An effect that moves the played card itself should call `PutPlayedTrainerAway`.

Tools use the `Tool_*` functions to be attached. `GetAttachedTool` finds the Tool of a Pokémon by its card location.
A Stadium's card has no effect commands: the code it changes checks `GetStadiumCardID`. If it changes HP, see
`UpdateHPBonuses` in `src/engine/duel/effect_functions2.asm`: a flag on each Pokémon marks that it has the bonus, and
`GetLoadedCard1MaxHP` gives the maximum HP with it. `FinishPlayedTrainer` handles any Knock Outs this causes.
For the computer to play a Stadium that helps some types, use `AIDecideStadiumForTypes`.
A Stadium that players use once per turn needs a case in `CheckCantUseStadium`, `UseStadium` and `AIUseStadium` in
`src/engine/duel/effect_functions3.asm`.

A Technical Machine's attack is in the `TechnicalMachines` table in the same file. In the attack menu, slots from
`FIRST_TECHNICAL_MACHINE_SLOT` up are the attacks of the Technical Machines attached to the Active Pokémon.

## Fossils

A Fossil is a Trainer that becomes a Colorless Basic Pokémon while in play. To add one, use `FossilEffectCommands`, add
its ID to `IsFossilCardID` in `src/home/duel.asm`, and set its HP and in-play text in
`ConvertSpecialTrainerCardToPokemon` in `src/engine/duel/core.asm`.

## Poké-Powers and Poké-Bodies

Both have the category `POKEMON_POWER`. For a Poké-Body, also set the byte after the 3 flags to `POKE_BODY`: that
changes its label and takes it out of the Poké-Power menu. In code, a Poké-Power checks
`CheckIsIncapableOfUsingPkmnPower`, and a Poké-Body only `IsToxicGasActive`. To find a Poké-Body in play, use
`CountTurnDuelistPokemonWithID` or `CountPokemonWithIDInBothPlayAreas`.

## Special Energy

Special Energy cards that aren't Metal or Darkness all have the type `TYPE_ENERGY_DOUBLE_COLORLESS`. What each one
provides is in `SpecialEnergyTable` in `src/engine/duel/core.asm`: how much Energy of any type, and how much Colorless.
`GetPlayAreaCardAttachedEnergies` counts Energy of any type once in the total and once in every colored type, so to
check a cost with several colors use `PayForEnergyOfType`. To check one card, use `IsCardEnergyOfType`.

Magma Energy can only be 2 of the types, so it has its own count, `wAttachedMagmaEnergies`, which is also included in both
types. A card that can only be attached to some Pokémon needs a check in `CheckEnergyCantBeAttachedTo`
(`effect_functions2.asm`). New Team Magma Pokémon go in `TeamMagmaIDs`, in the same file.

## Choosing cards from a list

Cards that search or reorder something use `ChooseCards` and `AIChooseCards` in `effect_functions2.asm`: fill
`wDuelTempList`, call `card_choice` with a filter function, the text, the title and whether choosing is optional, and
set `c` to the most cards that can be chosen. The result is in `hTempList`. Give the player's version the command
`EFFECTCMDTYPE_REQUIRE_SELECTION` and the computer's `EFFECTCMDTYPE_AI_SELECTION`, and use `AIPlay_WithSelection`.

## More room for effects

The main effect functions bank is full. New functions go in `src/engine/duel/effect_functions2.asm`, and are listed
in `effect_commands.asm` with `far_effect` instead of `dbw`. That bank is nearly full too, so new functions that don't
choose cards with a filter go in `effect_functions3.asm`, with `far_effect3`.

## Types

A Pokémon can have several types (Kecleon). `GetPlayAreaCardColor` and `GetArenaCardColor` return the first one. To compare with
all of them, call `TranslateColorToWR` right after and test the `WR_*` bits. Use `TranslateColorToWR_Single` for a type that
comes from somewhere else.

A card with two types needs a row in `GetSecondType` (`effect_functions2.asm`). For Weakness to Colorless use `WR_COLORLESS` on
the card, by itself, and compare with `CheckWeakness`.
