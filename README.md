# Pokémon TCG Quickstart

A ROM hack of *Pokémon Trading Card Game* (Game Boy Color, US version) that cuts the
tutorial and adds 12 new cards. It is built on the [pret/poketcg][pret] disassembly.

This is an unofficial fan project, not affiliated with Nintendo, Creatures or The Pokémon Company.
**No ROM is provided here, and please don't upload one.**

**▶ [Open the patcher](https://angrygorrilla.github.io/poketcg/)** to make the game in your browser, at normal or fast speed.

## What's different

**No tutorial.** You walk into the lab, pick a starter deck and you're free to go. The rules
lecture and the forced practice duel are gone. Sam still offers both if you talk to him.

**12 new cards**, found in booster packs and listed at the end of each set in the Card Album.

| Card | Type | HP | Attacks | Set | Rarity |
|---|---|---|---|---|---|
| Scyther Lv17 | Grass | 50 | Razor Edge (GC): 20, +10 on heads | Evolution | ◆ |
| Onix Lv25 | Fighting | 90 | Stone Grip (FF): 20, may paralyze · Cave-in (FFFC): 50 | Evolution | ◆ |
| Drowzee Lv18 | Psychic | 50 | Drowsy Haze (P): 10, may cause sleep · Dream Nibble (PPC): 20, heal 10 | Evolution | ● |
| Growlithe Lv12 | Fire | 60 | Fetch Stick (C): draw a card · Flame Dash (RRC): 30 | Mystery | ◆ |
| Eevee Lv15 | Colorless | 50 | Curious Sniff (C): draw a card · Playful Pounce (CC): 20 | Mystery | ● |
| Lapras Lv27 | Water | 80 | Sea Lullaby (W): sleep · Tidal Wave (WWC): 40 | Laboratory | ★ |
| Voltorb Lv16 | Lightning | 50 | Static Spark (L): 10, may paralyze | Laboratory | ● |
| Snorlax Lv35 | Colorless | 100 | Contagious Yawn (CC): sleep · Belly Flop (CCCC): 40 | Laboratory | ★ |

| Trainer | Effect | Set | Rarity |
|---|---|---|---|
| Field Medic | Remove 1 damage counter from each of your damaged Pokémon | Evolution | ◆ |
| Care Package | Draw until you have 5 cards in hand | Mystery | ◆ |
| Lucky Coins | Flip 3 coins; draw a card for each heads | Mystery | ● |
| Fresh Start | Shuffle your hand into your deck, then draw 5 cards | Laboratory | ● |

![Art for the four new Trainer cards](docs/new-trainers.png)

The Trainers have new art. The Pokémon reuse art already in the game.

## Bigger cards (this branch, work in progress)

The first step toward Pokémon-ex, Special Energy, more types and a roguelike mode:

- **The ROM is 2 MB** (was 1 MB), and bank `$40` onward is free for new data and code.
- **Pokémon can have up to 4 attack or Pokémon Power slots** (was 2). Slots 3 and 4 live in
  `data/extra_attacks.asm`; a card points to its entry with the byte after its Pokédex number
  (`EXTRA_ATTACKS_*`, or `0` for none). Cards without extra slots are unchanged.
- The Attack menu grows taller to fit 3 or 4 attacks. A card's overview page lists them one per row
  without the damage, which shows on each attack's own page.
- The computer scores every slot when choosing an attack and attaching Energy.
- **Aggron has its third attack back** (Retaliate, Mega Punch, Double Lariat).
- **Beautifly, Zangoose, Illumise and Volbeat have their Poké-Bodies** as well as both attacks:
  Withering Dust (no Resistance while Beautifly is in play), Poison Resistance (Zangoose can't be
  Poisoned), Glowing Screen (Fighting attacks do 30 less to your Pokémon while Volbeat is in play)
  and Uplifting Glow (Volbeat retreats free while Illumise is in play).
- **A card with two active Pokémon Powers** asks which one to use when you pick it from the
  Pkmn Power screen.
- **Amnesia** works with any number of attacks (the text and effect are ready; no card uses it yet).
- **Each Pokémon Power works from any slot.** Two Powers on one card can both be used in the same
  turn, a "when you play this card" Power triggers wherever it is, and the computer uses Powers in
  any slot.
- **Darkness type** (see below).
- Each attack's Energy cost now takes 5 bytes (one nybble per type), so a Pokémon card is 2 bytes longer.

Still to do for the slots: a few computer decisions still look at the first two attacks only
(retreating, evolving, Trainer cards).

**Darkness type:** Poochyena and Mightyena are Darkness Pokémon with their printed Darkness costs,
and Duskull and Dusclops are weak to Darkness again. Darkness Energy is always in Evolution packs
of the Trainer kind and sometimes wherever packs give random Energy, and the opponents with
Poochyena now run a few. Glowing Screen covers Darkness attacks too. Limits:
there's no room for an 11th deck builder tab, so Darkness Pokémon are listed under the Metal tab;
the Darkness Energy icon in card lists needs a Game Boy Color (the original Game Boy shows the
Colorless one); the Game Boy Printer prints Darkness Energy with the Colorless icon; and the Asleep
mark is now only loaded during duels, like Poisoned.

**Pokémon-ex:** when a Pokémon-ex is Knocked Out, the opponent takes 2 Prize cards (1 if only 1 is
left). Eleven ex cards from EX Ruby & Sapphire and EX Sandstorm are in: Chansey ex, Electabuzz ex,
Hitmonchan ex, Lapras ex, Magmar ex, Mewtwo ex, Scyther ex and Sneasel ex (Basic), Raichu ex (evolves from
Pikachu), and Aggron ex and Gardevoir ex (evolve from Lairon and Kirlia). Their card text shows the ex
rule, and their art has an "ex" badge in the corner. Seviper's Extra Poison makes a Pokémon-ex Asleep
and Poisoned. They're star-rarity cards in booster packs, and eleven opponents' decks now run one each. Limits:
- ex cards had no level printed; here the level is half their HP.
- They use the art of the regular card with the badge added (Sneasel ex has a placeholder).
- Aerodactyl ex, Kabutops ex, Typhlosion ex and Wailord ex aren't in: their Pokémon aren't in the game yet.
- Gardevoir ex's Feedback puts damage counters, but Defender and Metal Energy still reduce them.
- The computer doesn't yet value Knocking Out a Pokémon-ex more than another Pokémon.

**Burned:** a new Special Condition, as in the EX era. Between turns, the owner of a Burned Pokémon
flips a coin: tails puts 2 damage counters (20 damage) on it. Burned stacks with Poisoned and with
Asleep, Confused or Paralyzed, and goes away like the others (retreating, evolving, Full Heal).
A flame mark shows next to the Poison mark. Magmar ex's Super Singe, Numel's Burn Off and
Sceptile's Lizard Poison (4 or more Energy) cause it, as printed. The computer doesn't yet aim for it
or worry about it when choosing attacks.

**Special Energy:** Metal and Darkness Energy are Special Energy cards, as printed in the EX era:
up to 4 per deck, and they don't count for effects that ask for basic Energy (Energy Retrieval,
Energy Search and so on).
- Darkness Energy: if the Darkness Pokémon it's attached to attacks, the attack does 10 more damage
  to the Active Pokémon for each Darkness Energy (before Weakness and Resistance).
- Metal Energy: damage done by attacks to the Metal Pokémon it's attached to is 10 less for each
  Metal Energy (after Weakness and Resistance), on the Bench too.
- Opponents' decks with the Aron line now run 4 Metal Energy and more of their other Energy.
- The computer's own damage estimate doesn't count its Darkness Energy bonus yet (it does count the
  player's, and Metal Energy on both sides).

**2-byte card IDs:** a card's number used to be a single byte, which left almost no room for more cards.
It's now 2 bytes, with room for 511 cards. All existing cards keep their numbers, and nothing changes in play.
- **Old saves are converted** the first time you start the game: the collection, built decks, all 60
  saved decks and the diary carry over. A duel saved in the middle is dropped, so finish it first.
  Keep a copy of the save if you may want to go back: older versions can't read a converted one.
- Link duels, Card Pop! and the Gift Center only work between games that both have 2-byte card IDs.
- See [docs/ADDING_CARDS.md](docs/ADDING_CARDS.md#card-ids-in-code) for how to use card IDs in code.

## Speed-up

This branch includes everything from the `speedup` branch, for less waiting:

- **Text** prints at least twice as fast at every Message Speed setting. New games start on the fastest
  setting, which is instant. Holding B skips the delay at any speed.
- **Walking** is 2x, or 4x while holding B (it was 2x). Other characters walk at 2x, and trips across the
  world map are 3x.
- **Duel animations**, screen shakes and flashes are 2x. Pauses such as the opponent's thinking time are
  much shorter. In new games, holding B also skips shuffling and drawing animations.
- **Screen fades** take half as long, and fanfares can be cut short with A or B.

Music, the title screen, the credits and characters standing still keep their normal speed. Saves from the
`hoenn` branch work; pick the last Message Speed in the Config menu for instant text.

## Hoenn cards

The start of a third-generation version. So far, 61 cards are replaced with cards from EX Ruby & Sapphire and EX Sandstorm,
and there is a new Metal type with its own Energy card:

| Replaced | With |
|---|---|
| Bulbasaur, Ivysaur, both Venusaur | Treecko, Grovyle, both Sceptile |
| Charmander, Charmeleon, Charizard | Torchic, Combusken, Blaziken |
| Squirtle, Wartortle, Blastoise | Mudkip, Marshtomp, Swampert |
| Abra, Kadabra, Alakazam | Ralts, Kirlia, Gardevoir |
| Spearow, Fearow | Poochyena, Mightyena |
| Caterpie, Metapod, Butterfree | Wurmple, Silcoon, Beautifly |
| Paras, Parasect | Shroomish, Breloom |
| Pidgey, Pidgeotto, Pidgeot Lv40 | Slakoth, Vigoroth, Slaking |
| Pidgeot Lv38 | Nosepass (decks use Slaking instead) |
| Both Meowth, Persian | Both Skitty, Delcatty |
| Clefairy, Clefable | Zigzagoon, Linoone |
| Mankey, Primeape | Makuhita, Hariyama |
| Sandshrew, Sandslash | Phanpy, Donphan |
| Ponyta, Rapidash | Numel, Camerupt |
| Horsea, Seadra | Wailmer, Wailord |
| Geodude, Graveler, Golem | Aron, Lairon, Aggron (Metal) |
| Weedle, Kakuna, Beedrill | Seedot, Nuzleaf, Shiftry |
| Poliwag, Poliwhirl, Poliwrath | Lotad, Lombre, Ludicolo |
| Both Magnemite, both Magneton | Both Electrike, both Manectric |
| Seel, Dewgong | Wingull, Pelipper |
| Doduo, Dodrio | Taillow, Swellow |
| Both Slowpoke, Slowbro | Both Duskull, Dusclops |
| Both Tangela | Volbeat, Illumise |
| Tauros, Pinsir | Zangoose, Seviper |
| (new card) | Metal Energy |

**Metal type:** it has its own icon, deck builder tab and printer label. Metal Energy comes from booster
packs: always in Evolution packs of the Fighting kind, and sometimes wherever packs give random Energy.
The Mudkip & Friends starter deck includes 2. Opponents whose decks have the Aron line run up to 4 Metal
Energy (it's a Special Energy, see above), and attach and use it.

Starter decks, opponents' decks, mail and books are updated to match, and computer opponents
can use Water Call, Firestarter, Psy Shadow and Energy Draw. They don't use Swellow's Drive Off.

**The art is a placeholder** (a type symbol, with one dot per evolution stage). To replace it, save a
64x48, 4-color indexed PNG over the file of the same name in `src/gfx/cards/`.

To use the printed cards' art in your own copy, run this before `make`:

```
pip install requests beautifulsoup4 pillow numpy
python tools/card_art/swap_card_art.py
```

It downloads each card listed in `tools/card_art/card_art.csv`, clips the art and converts it. The art isn't
ours to share, so keep it on your computer: **don't commit or push it**, because pushes to the hack branches
publish the patchers. `git checkout -- src/gfx/cards` puts the placeholders back.

Differences from the printed cards:

- Effects that let a player pick a type (Conversion and Shift) only offer the original six.
- Shiftry's Feint Attack ignores Weakness and Resistance, but not other effects.
- Random Curse puts all 5 damage counters on the one Defending Pokémon.
- Judgement does 200 damage on two heads, so an effect that prevents damage also stops it.
- Surprise picks the card at random and shows it to both players.
- Swellow's Drive Off always brings out the first Benched Pokémon in link duels.
- Psy Shadow can't be used on a Pokémon with 20 HP or less, so it never Knocks Out your own Pokémon.
- Energy Burst counts Energy cards, so Double Colorless Energy counts once.
- Swift ignores Weakness and Resistance, but not other effects.
- Poké-Bodies and Poké-Powers are both shown as Pokémon Powers, so Muk's Toxic Gas stops both.
- Max Energy Source counts Energy cards too.
- Hariyama and the others with more than one printing use just one or two of them.
- The printed cards have no levels, so the levels are made up (the game needs them).

### Known limits

- Computer opponents don't have the new cards in their decks, and the AI has no logic for
  playing the new Trainers.
- Don't link, trade or Card Pop! with an unmodified game. It doesn't know the new cards.

## Play

**Easiest way:** [open the patcher](https://angrygorrilla.github.io/poketcg/) in your browser and choose your own
original US ROM. The patching happens on your device, with nothing to install or upload. There are two versions
with the same cards:

- [Normal speed](https://angrygorrilla.github.io/poketcg/TCG_Hoenn_Patcher.html) (the `hoenn` branch)
- [Fast](https://angrygorrilla.github.io/poketcg/TCG_Hoenn_Fast_Patcher.html) (the `speedup` branch)
- [Test build: bigger cards](https://angrygorrilla.github.io/poketcg/TCG_BigCards_Test_Patcher.html) (the `bigcards` branch, work in progress)

The site rebuilds itself: each push to `hoenn`, `speedup` or `bigcards` runs the
[Patchers workflow](.github/workflows/patchers.yml). It builds the original game from the untouched `master`
branch (checked against the SHA-1 below), builds all three versions, makes each patcher with
`tools/make_patcher.py`, checks every patch rebuilds its version exactly, and publishes the pages to the
`gh-pages` branch. No game file is stored or uploaded at any point.

Or use a separate patching tool:

1. Get the `.bps` patch for this hack.
2. Apply it to your own copy of the US ROM with a BPS patcher such as Flips or Rom Patcher JS.
   The original's SHA-1 must be `0f8670a583255cff3e5b7ca71b5d7454d928fc48`.

## Build

Install [RGBDS][rgbds] 1.0.4, `make` and a C compiler, then run:

```
make
```

This produces `poketcg_quickstart.gbc`. To make a patch you can share:

```
make bps BASEROM=path/to/original.gbc
```

## Add your own cards

See [docs/ADDING_CARDS.md](docs/ADDING_CARDS.md).

## Credits

Disassembly by [pret][pret] and its contributors.

[pret]: https://github.com/pret/poketcg
[rgbds]: https://github.com/gbdev/rgbds/releases/tag/v1.0.4
