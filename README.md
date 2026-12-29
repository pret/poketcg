# Pokémon TCG Quickstart

A ROM hack of *Pokémon Trading Card Game* (Game Boy Color, US version) that cuts the
tutorial and adds 12 new cards. It is built on the [pret/poketcg][pret] disassembly.

This is an unofficial fan project, not affiliated with Nintendo, Creatures or The Pokémon Company.
**No ROM is provided here, and please don't upload one.**

**▶ [Open the patcher](https://angrygorrilla.github.io/poketcg/)** to make the game in your browser, at normal or fast speed.

## What's different

**No tutorial.** You walk into the lab, pick a starter deck and you're free to go. The rules
lecture and the practice duel are gone. Sam still explains the rules, and offers a 2-Prize duel against your own deck.

**506 cards, all from the Ruby & Sapphire era.** The older cards are gone, see [below](#ex-era-rules-this-branch-work-in-progress).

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
left). Twenty-one ex cards are in. From EX Ruby & Sapphire and EX Sandstorm: Chansey ex, Electabuzz ex,
Hitmonchan ex, Lapras ex, Magmar ex, Mewtwo ex, Scyther ex and Sneasel ex (Basic), Raichu ex (evolves from
Pikachu), Kabutops ex and Aerodactyl ex (evolve from Kabuto and Mysterious Fossil), Wailord ex
(evolves from Wailmer), and Aggron ex, Gardevoir ex and Typhlosion ex (evolve from Lairon, Kirlia and Quilava). From later
sets: Suicune ex and Rayquaza ex (Basic), Muk ex (evolves from Grimer), and Blaziken ex, Swampert ex and Sceptile ex. Their card text shows the ex
rule, and their art has an "ex" badge in the corner. Seviper's Extra Poison makes a Pokémon-ex Asleep
and Poisoned. They're star-rarity cards, most of them in booster packs, and many opponents' decks run one or two. Limits:
- ex cards had no level printed; here the level is half their HP (99 for Wailord ex).
- They use the art of the regular card with the badge added (Sneasel ex and the ones added
  after it have placeholders).
- Gardevoir ex's Feedback puts damage counters, but Metal Energy still reduce them.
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
- The computer's own damage estimate doesn't count its Darkness Energy bonus yet (it does count the
  player's, and Metal Energy on both sides).

**2-byte card IDs:** a card's number used to be a single byte, which left almost no room for more cards.
It's now 2 bytes, with room for 511 cards. The game has 506.
- **A new save is needed.** The cards have new numbers on this branch, so a save from an older version is erased
  when the game starts. Keep a copy of it if you may want to go back.
- Link duels, Card Pop! and the Gift Center only work between games that both have 2-byte card IDs.
- See [docs/ADDING_CARDS.md](docs/ADDING_CARDS.md#card-ids-in-code) for how to use card IDs in code.

## EX-era rules (this branch, work in progress)

The first step of finishing the Ruby & Sapphire era swap: duels follow the 2003 rules.

- **First turn:** whoever goes first doesn't draw a card on that turn.
- **Redrawn hands:** if only one player had no Basic Pokémon, the other may draw 1 card for each redraw,
  after the Prizes are placed. You're asked first; computer opponents always draw.
- **Retreating:** once per turn. Switch and similar cards don't count.
- **Confusion:** a Confused Pokémon retreats normally. When it attacks, tails puts 3 damage counters on it,
  which Weakness, Resistance, Strength Charm and Metal Energy don't change.

- **Supporters:** one per turn, and none on the first turn of the duel. A Supporter stays in play until the turn
  ends, then goes to the discard pile. Professor Birch and Professor Oak's Research are the first two; they
  replace Care Package and Fresh Start.
- **Pokémon Tools:** one per Pokémon. A Tool moves with its Pokémon and is discarded with it. The play area list
  shows a symbol beside the level of a Pokémon that has one. Oran Berry is the first, in place of Field Medic.
- **Stadiums:** one per turn. A Stadium stays in play for both players until another one replaces it, then goes to
  its owner's discard pile. "Stadium" shows on the duel screen while one is in play; hold B and press Select to
  read it. Desert Ruins is the first, in place of Lucky Coins.
- **Poké-Powers and Poké-Bodies** replace Pokémon Powers, with their own labels on the cards. A Poké-Power can't be
  used with any Special Condition, now including Poisoned and Burned. A Poké-Body is always on, even when its Pokémon
  is Asleep, Confused or Paralyzed, and isn't in the Poké-Power menu. Toxic Gas stops both; Slaking's Lazy stops
  all of the opponent's Poké-Powers, including those used when a Pokémon is played.
- **Special Energy:** five new cards, up to 4 of each per deck. They can turn up wherever a pack gives a random
  Energy.
  - Rainbow Energy counts as every type, 1 Energy at a time, and puts 1 damage counter on the Pokémon when it's
    attached from the hand.
  - Multi Energy counts as every type, 1 Energy at a time, but only as Colorless if the Pokémon has any other
    Special Energy.
  - Boost Energy gives 3 Colorless Energy to an Evolved Pokémon, which can't retreat while it has it. It's discarded
    at the end of the turn.
  - Warp Energy gives 1 Colorless Energy. Attached to the Active Pokémon, it switches it with a Benched one.
  - Magma Energy gives 2 Energy, each Fighting or Darkness, only to a Pokémon with Team Magma in its name. It's
    discarded at the end of the turn.

- **Fossils:** Claw Fossil and Root Fossil join Mysterious Fossil. All three are Trainers that you play as Colorless
  Basic Pokémon: they can't attack, retreat or get a Special Condition, and give no Prize when Knocked Out. You can
  discard one on your turn from the Poké-Power menu. Clefairy Doll is gone.

| Fossil | HP | Poké-Body | Set |
|---|---|---|---|
| Mysterious Fossil | 10 | None | Desert Ruins |
| Claw Fossil | 40 | Jagged Stone: when an attack damages it while Active, puts 1 damage counter on the attacker | Evolution (replaces Clefairy Doll) |
| Root Fossil | 40 | Spongy Stone: between turns, removes 1 damage counter from it | Desert Ruins |

- **Newer versions of older Pokémon:** 17 cards now match EX Ruby & Sapphire or EX Sandstorm: Ekans, Arbok, Koffing,
  Weezing, Growlithe, Arcanine Lv45, Psyduck, Golduck, Goldeen, Seaking, Eevee, Flareon Lv28, Jolteon Lv29,
  Vaporeon Lv42, Pikachu Lv12, Electabuzz Lv35 and Onix Lv12. They keep their art and made-up levels. Other versions of
  these Pokémon are still in the game for now; they leave as new cards take their place.
  - Fire Veil (Growlithe, Arcanine): whoever damages it with an attack while it's Active is Burned.
  - Intimidating Fang (Arbok): while it's Active, attacks do 10 less damage to all your Pokémon.
  - Chaos Flash (Golduck): once per turn, flip a coin to Confuse the Defending Pokémon.

- **Fossil Pokémon:** Omanyte, Omastar and Kabuto now match EX Sandstorm, Kabutops and Aerodactyl are Pokémon-ex, and
  there are two Anorith, Armaldo, two Lileep and Cradily, which evolve from the new Fossils.
  - Primal Veil (Armaldo): while it's Active, nobody can play Supporters.
  - Super Suction Cups (Cradily): while it's Active, the opponent's Pokémon can't retreat.
  - Primal Lock (Aerodactyl ex): the opponent can't play Pokémon Tools, and loses the ones already attached.
  - Exoskeleton (Kabuto): attacks do 20 less damage to it.
  - Team Assembly and Influence put Pokémon from the deck onto the Bench, even Omanyte, Kabuto, Lileep and Anorith,
    which count as Basic Pokémon then. Pull Down and Time Spiral take away the top Evolution card.

- **More EX Ruby & Sapphire Pokémon:** the last 28 cards of that set, as extra cards. Cascoon, Dustox, Carvanha and
  Sharpedo are new; the others are second or third versions of Pokémon that were already in the game. They have
  placeholder art.
  - Protective Dust (Dustox): attacks still damage it, but their other effects don't work on it.
  - Rough Skin (Carvanha, Sharpedo): puts 1 or 2 damage counters on whoever damages it with an attack.
  - Natural Cure (Grovyle, Combusken, Marshtomp): attaching Energy of its type from your hand removes its Special
    Conditions. Natural Remedy (Swampert) removes 1 damage counter instead.
  - Stockpile (Pelipper): its other two attacks do 40 more damage on your next turn.

- **EX Sandstorm Pokémon, part 1:** 22 extra cards: two Cacnea, Cacturne, Cyndaquil, Quilava, Typhlosion ex, Baltoy,
  Natu, Xatu, Sandshrew, Sandslash, Spearow, Fearow, Trapinch, and new versions of Shroomish, Breloom, Seedot, Nuzleaf,
  Shiftry, Lotad, Lombre and Wingull. Sandshrew, Sandslash, Spearow and Fearow have
  their art from the original game; the others have placeholder art.
  - Poison Payback (Cacnea, Cacturne): whoever damages it with an attack while it's Active is Poisoned.
  - Rain Dish (Lotad, Lombre, as on Ludicolo): between turns, removes 1 damage counter from it.
  - Fan Away (Shiftry): once per turn, flip a coin to return an Energy from the Defending Pokémon to the hand.
  - Healing Wind (Xatu): once per turn, removes 1 damage counter from your Active Pokémon.
  - Rapid Spin (Baltoy): after the damage, both players switch their Active Pokémon.
  - Split Blast (Typhlosion ex): the part about two Defending Pokémon is left out, since there are only single duels.

- **EX Sandstorm Pokémon, part 2:** 19 extra cards: Espeon, Umbreon, Steelix, Murkrow, Dunsparce, Marill, Azumarill,
  Wailord ex, and new versions of Delcatty, Kirlia, Lairon, Linoone, Vigoroth, Aron, Ralts, Skitty, Slakoth, Wailmer
  and Zigzagoon. They have placeholder art.
  - Strike and Run (Dunsparce): puts up to 3 Basic Pokémon from the deck onto the Bench, then Dunsparce may switch out.
  - Focus Energy (Vigoroth): its Slash does 90 instead of 40 on the next turn.
  - Drizzle (Azumarill): attaches as many Water Energy as you like from your hand, up to 7 at a time. Max Bubbles then
    flips a coin for each Energy.
  - Super Deep Dive (Wailord ex): removes 3 damage counters and switches out. Without a Bench it can't be used.

- **EX Sandstorm Pokémon, part 3:** the last 10 of the set: Lunatone, Solrock, Mawile, Sableye, Kecleon, Wobbuffet, and the
  babies Pichu, Azurill, Elekid and Wynaut. They have placeholder art.
  - Baby Evolution: once per turn, puts Pikachu, Marill, Electabuzz or Wobbuffet from your hand onto its baby and removes
    all damage. It also works on the turn the baby was played and with a Special Condition. The evolved Pokémon still
    counts as a Basic Pokémon, and can also be played without the baby.
  - Energy Variation (Kecleon): it's every type of the basic Energy attached to it. The type icon shows the first one.
  - Lunar Eclipse and Solar Eclipse: Lunatone becomes Darkness, or Solrock becomes Fire, until the end of the turn. The
    other one has to be in play.
  - Safeguard (Wobbuffet): attacks of Pokémon-ex do nothing to it, even on the Bench.
  - Supernatural (Sableye): uses the effect of a Supporter in the opponent's hand. The card stays there. Computer
    opponents only use Supporters that draw or search for cards.
  - Scam (Mawile): shuffles a Supporter from the opponent's hand into their deck.

- **For the headline decks:** 11 cards from later sets that the 2004 tournament decks use: Blaziken ex, Swampert ex,
  Sceptile ex, Suicune ex and Team Aqua's Electrike and Manectric (Team Magma vs Team Aqua), Rayquaza ex, Magnemite and
  Magneton (Dragon), and Oddish and Bellossom (Hidden Legends). They have placeholder art.
  - Team Aqua's Manectric is Lightning and Darkness at once: both count for Weakness, Resistance and Darkness Energy.
    The type icon shows Lightning. Power Shift moves up to 6 Energy at a time, and computer opponents don't use it.
  - Rayquaza ex is weak to Colorless, a Weakness that the game couldn't have before.
  - Magnetic Field (Magneton): once per turn, trade a card from your hand for up to 2 basic Energy in the discard pile.
  - Heal Dance (Bellossom): removes 2 damage counters from 1 of your Pokémon. Only one Heal Dance per turn.
  - Bellossom evolves from Gloom, or from Oddish with Rare Candy.
  - Long Team names lose a letter to the level on the screen that lists the Pokémon in play.

- **Team Magma:** 10 cards from EX Team Magma vs Team Aqua: Groudon, Zangoose, Baltoy, Claydol, Numel and Camerupt, the
  Supporters Maxie and Team Magma Conspirator, Team Magma Ball, and Magma Energy (above). They have placeholder art.
  - Groudon is Fighting and Darkness at once, and Claydol is Psychic and Darkness. The type icon shows the first one.
  - Power Saver (Groudon): it can't attack while 3 or fewer Pokémon in play, on both sides, are Team Magma's.
  - Magma Switch (Claydol): once per turn, moves any Energy card from a Team Magma Pokémon to another of your Pokémon.
    Magma or Boost Energy is discarded if it can't be on that Pokémon.
  - Overheat (Camerupt): once per turn, attaches a basic Energy card from the discard pile to Camerupt and puts 2 damage
    counters on it. It can't be used if that would Knock Out Camerupt.
  - Maxie: puts a Team Magma Pokémon from your hand or discard pile onto the Bench, even an Evolution card.
  - Team Magma Ball: on heads, searches for any Team Magma Pokémon; on tails, for a Basic one.
  - Team Magma Conspirator: searches for up to 2 cards, Basic Team Magma Pokémon or basic Energy.

- **New decks:** every opponent, Ronald, Imakuni? and the three starters now play cards from this era, with new deck
  names. The 50 Auto Deck Machine decks, Dr. Mason's mail and the books are updated to match.
  - Three Grand Masters copy a 60-card list from the 2003–04 season: Courtney has Blaziken, Jack has Swampert and Steve has
    Gardevoir. Rod has the Team Magma list, with this game's Baltoy.
  - Club Masters: Typhlosion ex and Camerupt, Wailord ex and Ludicolo, Sceptile and Shiftry, Manectric and Raichu ex,
    Mewtwo ex and Dusclops, Fossil Pokémon, Hariyama and Hitmonchan ex, and Dustox and Weezing.
  - Ronald starts with Linoone and Mightyena, then plays Slaking and Delcatty, then Aggron ex and Steelix, then
    Rayquaza ex and Blaziken ex.

- **New prizes:** the four Legendary Cards are Rayquaza ex, Suicune ex, Gardevoir ex and Team Magma's Groudon. The
  Challenge Cups give Mewtwo ex, Aerodactyl ex and other ex cards, and Mr. Ishihara trades Swampert ex, Sceptile ex and
  Blaziken ex for Linoone, Kecleon and Wobbuffet.

- **Older cards removed:** 111 cards from before the Ruby & Sapphire era are gone, and with them Double Colorless Energy,
  Imakuni?'s card and the 12 custom Quickstart cards. That left 255. Gloom stayed, because Bellossom
  evolves from it, and now has its EX Hidden Legends attacks.
  - Booster packs only hold cards from this era. The four Legendary Cards moved to the Promotional set.
  - Two Promotional cards, Sceptile Lv64 and Sneasel ex, only come from Card Pop!.
  - Sam's practice duel is gone until it's rewritten for the new cards and rules.

- **Extra cards, wave 1 (tournament decks), part 1:** 19 more Pokémon from EX Dragon and EX Hidden Legends: the
  Crobat, Exploud, Medicham, Banette and Lanturn lines, Grimer and Muk ex, and a second Magneton. They're in booster packs,
  but no opponent plays them yet. They have placeholder art.
  - Toxic Gas (Muk ex): while Muk ex is Active on either side, no other Poké-Power or Poké-Body works.
  - Triple Poison (Crobat): 3 damage counters between turns. The screen shows it like double poison.
  - Energy Grounding (Lanturn): when an attack Knocks Out one of your Pokémon, you're asked if you want to move one of its
    basic Energy cards to Lanturn.
  - The Card Album can now count and number sets of 100 cards or more. From card 100, the number has no letter.

- **Wave 1, part 2:** 19 more Pokémon: the Metagross, Gorebyss, Milotic, Walrein and Furret lines, Vileplume, and Team
  Aqua's Kyogre, Seviper, Electrike and Manectric (a second one of the last two). They're in booster packs too.
  - Metal Juncture (Metagross): as often as you like, moves a Metal Energy from your Bench to your Active Pokémon.
  - Healing Shower (Milotic): asks if you want to heal every Pokémon that isn't an ex, on both sides. It only works when
    you play Milotic from your hand, so not with Ascension or Wally's Training.
  - Crush Draw (Walrein), Scavenger Hunt (Furret) and Magnetic Call (Beldum): once per turn.
  - Power Saver (Team Aqua's Kyogre): it can't attack while 3 or fewer Team Aqua Pokémon are in play.
  - Addictive Pollen (Vileplume): on heads, the opponent can't play a Supporter in their next turn.

- **Ditto:** Copy lets you pick any attack of the Defending Pokémon, as long as Ditto has the Energy for it. Ditto then
  uses that attack, with its coin flips, choices and costs. Prismatic Body makes each basic Energy on Ditto count as every
  type, so any 2 basic Energy pay for a Fire and Colorless attack. The computer copies the attack that does the most damage.

- **Wave 1, Trainers and Energy:** in booster packs, and computer opponents know how to play them.
  - Supporters: Team Aqua Conspirator, Juggler, Relic Hunter, Apricorn Maker and Traveling Salesman.
  - Items: Master Ball (choose a Pokémon from the top 7 cards) and Fast Ball (the first Evolution card from the top).
  - Island Cave (Stadium): attaching Energy from the hand to a Water, Fighting or Metal Pokémon cures it.
  - Double Rainbow Energy: 2 Energy of any type, only on Evolved Pokémon that aren't an ex. Their attacks do 10 less damage.
  - Mystery Zone and Ancient Ruins (Stadiums that both players can use once per turn): hold B and press Select to read the
    card, then close it to be asked. Mystery Zone trades an Evolution card in your hand for a basic Energy from the deck.
    Ancient Ruins draws a card if you have no Supporter in hand and haven't played one.
  - Ancient Technical Machine [Rock]: attach it to an Evolved Pokémon (not an ex, and not one with an owner) to add Stone
    Generator to its attacks for the turn, which devolves each of the opponent's Evolved Pokémon.

- **Wave 2, EX Dragon (part 1):** two versions each of Vibrava, Flygon, Bagon, Shelgon and Salamence, with Swablu, Altaria,
  Dragonair, and new versions of Trapinch and Dratini.
  - Dragon Wind (Salamence): once per turn, switch the Defending Pokémon with a Benched one that you choose.
  - Energy Shower (Flygon): attach any number of basic Energy from your hand, in any way you like.
  - Sand Guard (Flygon): when an attack would damage it, a coin flip may take 20 off.
  - Dragon Dance (Altaria): its attack does 40 more damage on your next turn.
  - Intimidating Fang (Salamence), Energy Guard (Shelgon) and Levitate (Vibrava) are always on.
- **Wave 2 (part 2):** Magikarp and Gyarados, two versions each of Horsea, Seadra, Geodude and Graveler, with Golem, Mareep,
  Flaaffy, Slugma, two Jigglypuff, Vulpix, Ninetales and Groudon.
  - Big Explosion (Graveler): 80 damage to both Active Pokémon.
  - Luring Flame (Slugma): bring out a Benched Pokémon that you choose and Burn it.
  - Safeguard (Ninetales): nothing that a Pokémon-ex's attack does affects it.
  - Dragon Crush (Gyarados): the coin only decides the damage. The Energy is discarded either way, as the card is worded.
- **Wave 2 (part 3):** 19 Pokémon-ex: Golem, Latias, Latios, Magcargo, Cradily, Entei, Raikou, Metagross, Ninetales,
  Registeel, Wigglytuff, Ampharos, Dragonite, Kingdra, Groudon, Kyogre, Regice, Regirock and Vileplume ex. Ampharos ex's
  Conductivity counts only the normal Energy attachment for the turn, not Energy attached by an attack or a Poké-Power.
- **Wave 3 (part 1):** 28 single-type Pokémon from EX Team Magma vs Team Aqua. Team Aqua's Crawdaunt, Mightyena, Sealeo,
  Sharpedo and Chinchou lines, and Team Magma's Lairon, Mightyena, Rhydon and Houndoom lines.
  - Aqua Trance and Slow-Acting Poison take effect at the end of the opponent's next turn, unless the Pokémon has left the
    Active spot or evolved. A message says when they do.
  - Dark Lift (Team Aqua's Carvanha): any Energy that provides Darkness counts, so Rainbow Energy does too.
  - Primal Vibes (Cradily ex): your opponent can't evolve their Active Pokémon from the hand. Evolving with a Trainer card or
    an attack still works.
  - Mist Ball (Latias ex) discards basic Energy first if there's a choice.
- **Wave 3 (part 2):** 12 more: Team Aqua's Cacturne, Cacnea, Crawdaunt, Sharpedo, Walrein and Lanturn, and Team Magma's
  Aggron, Houndoom, Rhydon, Torkoal, Claydol and Mightyena. Most of them have two types.
  - Aqua Reverse (Team Aqua's Crawdaunt): choosing a Team Magma Pokémon to switch in is optional.
  - Hydro Reverse (Team Aqua's Walrein): returns up to 7 Water Energy cards at once.
  - Auxiliary Light (Team Aqua's Lanturn): it needs more than 20 HP left, so it can't Knock itself Out.
  - Roar and Wail: when the opponent used them, you were asked twice which Pokémon to switch in. Now it's once.
- **Wave 3 (part 3):** Team Aqua and Team Magma Schemer, Belt, Hideout and Technical Machine 01, plus Archie, Team Aqua Ball
  and Aqua Energy.
  - Belts: they work at the end of either player's turn, before Poison and Burn. If you choose no Evolution card, the Belt is
    discarded anyway.
  - Team Aqua Hideout: no Pokémon ever pays more than 5 to retreat, so Wailord ex still pays 5.
  - Team Magma Hideout: Fossils played from the hand get the damage counter too.
  - Aqua Energy counts for attacks that need Water or Darkness, like Magma Energy does for Fighting or Darkness.
  - Technical Machines: opponents attached Ancient Technical Machine [Rock] too late in their turn and then attacked for
    nothing. They use it properly now, and the two new ones as well.
- **Magma & Aqua booster pack:** all the cards of the two teams come in this one pack now, instead of Laboratory and Mystery
  packs, and they share a page in the album. Team Magma's Groudon is still a prize card. Some opponents in the Fire, Fighting,
  Rock, Water, Lightning, Science, Grass and Psychic Clubs give it, and it's in Get Packs on a PC.
- **Clearer card text:** Supporters start with "SUPPORTER" and Stadiums with "STADIUM", and Technical Machines say what their attack
  does.
- **Wave 4 (part 1):** 47 more Pokémon with ordinary attacks, from EX Dragon, EX Team Magma vs Team Aqua and EX Hidden
  Legends, such as Charmander, Bulbasaur, Pikachu, Swellow, Houndoom, Camerupt, Tentacruel and Starmie.
  - Coral Glow (Corsola): it always draws as many cards as it can.
  - Desert Ruins and Sky Pillar packs hold every type now, so all their cards turn up.
- **Wave 4 (part 2):** 29 more Pokémon with special attacks and Poké-Bodies, such as Charizard, Machamp, Raichu, Electrode,
  Heracross, Skarmory, Jirachi and Dark Celebi.
  - Bad News (Absol): the cards are picked at random, since you can't look at them.
  - Pick On (Skarmory): shuffles away up to 7 cards at once.
  - Chime (Chimecho): uses a Supporter from your opponent's discard pile, like Sableye's Supernatural does from the hand.
  - Silver Wind (Masquerain): the extra 30 damage is gone if the Pokémon leaves the Active spot.
- **Wave 4 (part 3):** the last 20 cards: Castform and its Sunny, Rain and Snow-cloud forms, Shedinja, Ninjask, Whiscash,
  Claydol, Relicanth, Dodrio, Rhydon, Plusle and Minun, plus Balloon Berry, Buffer Piece, Energy Recycle System, Ancient
  Technical Machines [Ice] and [Steel], Ancient Tomb and Life Herb.
  - Temperamental Weather (Castform): you can't switch to a form that would be Knocked Out by the damage on it.
  - Chain of Events (Plusle and Minun): it does nothing here, since duels have one Active Pokémon on each side.
  - Ice Generator: Fossils in play count as Pokémon, so they stay.
  - Computer opponents know how to use all of these except Ancient Technical Machine [Steel].

- **Two new booster packs:** cards moved out of the four older sets, so each pack now has fewer to chase. Opponents in several
  clubs give one of them along with their usual pack.
  - Sky Pillar (49 cards): dragons and other Pokémon that fly, with the weather Stadiums. Try the Water, Lightning, Psychic
    and Grass Clubs.
  - Desert Ruins (45 cards): fossils, Regirock, Regice and Registeel ex, and Pokémon of the desert and of caves. Try the
    Rock, Fighting and Science Clubs.
- **All Cards, on any PC:** tops up your collection to 4 of every card and 40 of each basic Energy, counting the ones in your
  decks. Get Packs has the two new packs too. The album now lists both Sceptile Lv64 and Sneasel ex if you own both.

- **New Trainers:** these replace an old Trainer everywhere, including opponents' decks, and computer opponents
  know how to play them.

| Trainer | Kind | Effect | Replaces |
|---|---|---|---|
| Rare Candy | Item | Evolves a Basic Pokémon into its Stage 1 or Stage 2, even on the turn it was played | Pokémon Breeder |
| Pokémon Reversal | Item | On heads, switches the Defending Pokémon with a Benched one you choose | Gust of Wind |
| Energy Removal 2 | Item | On heads, discards 1 Energy from an opponent's Pokémon | Energy Removal |
| Energy Restore | Item | 3 coins: 1 basic Energy from the discard pile for each heads | Energy Retrieval |
| Super Scoop Up | Item | On heads, returns a Pokémon and all cards attached to it to your hand | Scoop Up |
| Double Full Heal | Item | Removes all Special Conditions | Full Heal |
| Strength Charm | Tool | +10 damage to the Active Pokémon, then discarded at the end of the turn | PlusPower |
| Pokémon Nurse | Supporter | Heals 1 Pokémon fully and discards its Energy | Pokémon Center |
| Copycat | Supporter | New hand, as big as the opponent's | Imposter Professor Oak |
| Desert Shaman | Supporter | Both players get a new hand of up to 4 cards | Lass |
| Prof. Elm's Training Method | Supporter | Searches the deck for an Evolution card | Pokémon Trader |
| TV Reporter | Supporter | Draw 3 cards, then discard 1 | Bill |
| Steven's Advice | Supporter | Draw 1 card for each of the opponent's Pokémon | Professor Oak |
| Mr. Briney's Compassion | Supporter | Returns a Pokémon that isn't an ex, and its cards, to your hand | Mr. Fuji |
| Oracle | Supporter | Puts 2 cards from the deck on top of it | Computer Search |
| Town Volunteers | Supporter | Shuffles 5 Pokémon or basic Energy from the discard pile into the deck | Recycle |
| Underground Expedition | Supporter | Take 2 of the bottom 4 cards of your deck | Maintenance |
| Lady Outing | Supporter | Searches for up to 3 different basic Energy | Super Energy Retrieval |
| Lanette's Net Search | Supporter | Searches for up to 3 Basic Pokémon of different types | Gambler |
| Wally's Training | Supporter | Evolves your Active Pokémon with a card from the deck | Devolution Spray |
| PokéNav | Item | Take a Pokémon or Energy from the top 3 cards | Pokédex |
| Dual Ball | Item | 2 coins: a Basic Pokémon from the deck for each heads | Item Finder |
| Friend Ball | Item | Searches for a Pokémon with the type of one of the opponent's | Pokémon Flute |
| Warp Point | Item | Both players switch their Active Pokémon | Super Energy Removal |
| Energy Switch | Item | Moves a basic Energy to another of your Pokémon | Super Potion |
| Lum Berry | Tool | Between turns, removes all Special Conditions, then is discarded | Defender |
| Crystal Shard | Tool | Makes the Pokémon Colorless; discarded at the end of a turn it attacked | Revive |
| Magnetic Storm | Stadium | Resistance doesn't reduce attacks from Psychic and Fighting Pokémon | Imakuni? |
| High Pressure System | Stadium | Fire and Water Pokémon pay 1 less Energy to retreat | new (Sky Pillar) |
| Low Pressure System | Stadium | Grass and Lightning Pokémon get 10 more HP | new (Sky Pillar) |

  When Low Pressure System leaves play, a Pokémon that only had the extra 10 HP left is Knocked Out.

The in-game books and help text match. In link duels the extra cards for redraws are always drawn,
without asking.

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

It downloads each card listed in `tools/card_art/card_art.csv` (every card except basic Energy), clips the art and converts it. The art isn't
ours to share, so keep it on your computer: **don't commit or push it**, because this repo is
public. `git checkout -- src/gfx/cards` puts the placeholders back.

Add `--full` to get the same art in full color and at the largest size the site has instead. It goes in
`tools/card_art/full-art/`, with the same file names as `src/gfx/cards/`. The game isn't changed, and git ignores that folder.

Differences from the printed cards:

- Effects that let a player pick a type (Conversion and Shift) only offer the original six.
- Shiftry's Feint Attack ignores Weakness and Resistance, but not other effects.
- Random Curse puts all 5 damage counters on the one Defending Pokémon.
- Judgement does 200 damage on two heads, so an effect that prevents damage also stops it.
- Surprise picks the card at random and shows it to both players.
- Swellow's Drive Off always brings out the first Benched Pokémon in link duels.
- Psy Shadow can't be used on a Pokémon with 20 HP or less, so it never Knocks Out your own Pokémon.
- Energy Burst counts Energy cards.
- Swift ignores Weakness and Resistance, but not other effects.
- Max Energy Source counts Energy cards too.
- Hariyama and the others with more than one printing use just one or two of them.
- The printed cards have no levels, so the levels are made up (the game needs them).

### Known limits

- The AI has no logic for
  playing the new Trainers.
- Don't link, trade or Card Pop! with an unmodified game. It doesn't know the new cards.

## Play

**Easiest way:** [open the patcher](https://angrygorrilla.github.io/poketcg/) in your browser and choose your own
original US ROM. The patching happens on your device, with nothing to install or upload.

- [Latest version](https://angrygorrilla.github.io/poketcg/TCG_Main_Patcher.html) (the `master` branch, work in progress)
- Older: [normal speed](https://angrygorrilla.github.io/poketcg/TCG_Hoenn_Patcher.html) (`hoenn`), [fast](https://angrygorrilla.github.io/poketcg/TCG_Hoenn_Fast_Patcher.html) (`speedup`)
  and [bigger cards](https://angrygorrilla.github.io/poketcg/TCG_BigCards_Test_Patcher.html) (`bigcards`)

The site rebuilds itself: each push to `master` runs the [Patchers workflow](.github/workflows/patchers.yml).
It builds the original game from the last untouched pret commit (checked against the SHA-1 below), builds every
version, makes each patcher with `tools/make_patcher.py`, checks every patch rebuilds its version exactly, and
publishes the pages to the `gh-pages` branch. No game file is stored or uploaded at any point. The public
patcher always uses placeholder art for the cards in `tools/card_art/card_art.csv`.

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
