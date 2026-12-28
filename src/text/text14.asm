; moved here from text1.asm to make room for the new text offsets
IfTailsDamageToYourselfTooText:
	text "If Tails, <RAMNUM> damage"
	line "to yourself, too."
	done

SuccessCheckIfHeadsAttackIsSuccessfulText:
	text "Success check!!!"
	line "If Heads, Attack is successful!"
	done

TrainerCardSuccessCheckText:
	text "Trainer card success check!"
	line "If Heads, you're successful!"
	done

UnusedText00f2: ; Unused
	text "Damage check"
	done

DamageCheckIfHeadsPlusDamageText:
	text "Damage check!"
	line "If Heads, +<RAMNUM> damage!!"
	done

DamageCheckIfHeadsXDamageText:
	text "Damage check!"
	line "If Heads, x <RAMNUM> damage!!"
	done

; ---- text added by this hack ----

OranBerryName:
	text "Oran Berry"
	done

OranBerryDescription:
	text "POKéMON TOOL (one per Pokémon)"
	line "Between turns, if the Pokémon this"
	line "is attached to has at least 2 damage"
	line "counters, remove 2 of them. Then"
	line "discard Oran Berry."
	done

ProfessorBirchName:
	text "Professor Birch"
	done

ProfessorBirchDescription:
	text "SUPPORTER (one per turn)"
	line "Draw cards until you have 6 cards"
	line "in your hand."
	done

DesertRuinsName:
	text "Desert Ruins"
	done

DesertRuinsDescription:
	text "STADIUM (one per turn)"
	line "Stays in play until another Stadium"
	line "comes into play. Between turns, each"
	line "player puts 1 damage counter on his"
	line "or her Pokémon-ex that have a"
	line "maximum HP of at least 100."
	done

ProfessorOaksResearchName:
	text "Prof. Oak's Research"
	done

ProfessorOaksResearchDescription:
	text "SUPPORTER (one per turn)"
	line "Shuffle your hand into your deck,"
	line "then draw 5 cards."
	done

LuckyCoinsTossText: ; Unused
	text "Card check!"
	line "Draw 1 card for each Heads!"
	done

TooManyCardsInHandText:
	text "You already have 5 or more"
	line "cards in your hand."
	done

MasonQuickStartText:
	text "Hello, <RAMNAME>!"
	line "You're ready to duel, I see."
	line "Let's get you a deck right away!"
	line "Now, <RAMNAME>, what kind"
	line "of Deck do you want?"
	done

TailSlapName:
	text "Tail Slap"
	done

WoodGeckoName:
	text "Wood Gecko"
	done

PoisonBreathName:
	text "Poison Breath"
	done

SwiftName:
	text "Swift"
	done

LizardPoisonName:
	text "Lizard Poison"
	done

LizardPoisonDescription:
	text "With 1 Energy attached to Sceptile,"
	line "the Defending Pokémon is now Asleep."
	line "With 2, it is now Poisoned. With 3,"
	line "it is now Asleep and Poisoned. With"
	line "4 or more, it is now Asleep, Burned"
	line "and Poisoned."
	done

TailRapName:
	text "Tail Rap"
	done

TailRapDescription:
	text "Flip 2 coins. This attack does 50"
	line "damage times the number of heads."
	done

FireworksName:
	text "Fireworks"
	done

FireworksDescription:
	text "Flip a coin. If tails, discard 1"
	line "<FIRE> Energy card attached to Torchic."
	done

ChickName:
	text "Chick"
	done

CombuskensDoubleKickDescription:
	text "Flip 2 coins. This attack does 40"
	line "damage times the number of heads."
	done

YoungFowlName:
	text "Young Fowl"
	done

FirestarterName:
	text "Firestarter"
	done

FirestarterDescription:
	text "Once during your turn (before your"
	line "attack), you may attach 1 <FIRE> Energy"
	line "card from your discard pile to 1 of"
	line "your Benched Pokémon. This power"
	line "can't be used if Blaziken is"
	line "affected by a Special Condition."
	done

FireStreamName:
	text "Fire Stream"
	done

FireStreamDescription:
	text "Discard 1 <FIRE> Energy card attached to"
	line "Blaziken in order to use this"
	line "attack. Does 10 damage to each of"
	line "your opponent's Benched Pokémon."
	line "(Don't apply Weakness and Resistance"
	line "for Benched Pokémon.)"
	done

BlazeName:
	text "Blaze"
	done

MudkipsFurySwipesDescription:
	text "Flip 3 coins. This attack does 10"
	line "damage times the number of heads."
	done

MudFishName:
	text "Mud Fish"
	done

WaterCallName:
	text "Water Call"
	done

WaterCallDescription:
	text "Once during your turn (before your"
	line "attack), you may attach 1 <WATER> Energy"
	line "card from your hand to your Active"
	line "Pokémon. This power can't be used"
	line "if Swampert is affected by a"
	line "Special Condition."
	done

HypnoSplashName:
	text "Hypno Splash"
	done

HypnoblastName:
	text "Hypnoblast"
	done

FeelingName:
	text "Feeling"
	done

DazzleDanceName:
	text "Dazzle Dance"
	done

LifeDrainName:
	text "Life Drain"
	done

LifeDrainDescription:
	text "Flip a coin. If heads, the Defending"
	line "Pokémon's remaining HP becomes 10."
	line "If tails, this attack does nothing."
	line "(Don't apply Weakness and Resistance"
	line "for this attack.)"
	done

EmotionName:
	text "Emotion"
	done

PsyShadowName:
	text "Psy Shadow"
	done

PsyShadowDescription:
	text "Once during your turn (before your"
	line "attack), you may attach 1 <PSYCHIC> Energy"
	line "card from your deck to 1 of your"
	line "Pokémon with more than 20 HP left."
	line "Put 2 damage counters on it. Then"
	line "shuffle your deck."
	done

PsyShadowDescriptionCont:
	text "This power can't be used if"
	line "Gardevoir is affected by a Special"
	line "Condition."
	done

EnergyBurstName:
	text "Energy Burst"
	done

EnergyBurstDescription:
	text "Does 10 damage times the number of"
	line "Energy cards attached to Gardevoir"
	line "and the Defending Pokémon."
	done

EmbraceName:
	text "Embrace"
	done

ShadowBindName:
	text "Shadow Bind"
	done

ShadowBindDescription:
	text "The Defending Pokémon can't retreat"
	line "during your opponent's next turn."
	done

AmbushName:
	text "Ambush"
	done

AmbushDescription:
	text "Flip a coin. If heads, this attack"
	line "does 30 damage plus 30 more damage;"
	line "if tails, this attack does 30 damage."
	done

FireworksCheckText:
	text "Fireworks check! If Tails,"
	line "discard 1 <FIRE> Energy card."
	done

LifeDrainCheckText:
	text "Life Drain check! If Heads,"
	line "only 10 HP will remain!"
	done

NoWaterEnergyInHandText:
	text "There are no <WATER> Energy cards"
	line "in your hand."
	done

NoFireEnergyInDiscardPileText:
	text "There are no <FIRE> Energy cards"
	line "in your discard pile."
	done

NoPsychicEnergyInDeckText:
	text "There are no <PSYCHIC> Energy cards"
	line "in your deck."
	done

SignsOfEvolutionName:
	text "Signs of Evolution"
	done

SignsOfEvolutionDescription:
	text "Search your deck for a Silcoon card"
	line "and a Beautifly card and put them"
	line "into your hand. Shuffle your deck"
	line "afterward."
	done

PoisonBarbName:
	text "Poison Barb"
	done

HardCocoonName:
	text "Hard Cocoon"
	done

HardCocoonDescription:
	text "Whenever Silcoon would be damaged by"
	line "your opponent's attack, flip a coin."
	line "If heads, reduce that damage by 30."
	done

GooeyThreadName:
	text "Gooey Thread"
	done

ParallelGainName:
	text "Parallel Gain"
	done

ParallelGainDescription:
	text "Remove 1 damage counter from each of"
	line "your Pokémon, including Beautifly."
	done

SleepPowderName:
	text "Sleep Powder"
	done

BattleBlastName:
	text "Battle Blast"
	done

BattleBlastDescription:
	text "Does 40 damage plus 10 more damage"
	line "for each <FIGHTING> Energy attached to"
	line "Breloom."
	done

ClawName:
	text "Claw"
	done

TailsNoDamageDescription:
	text "Flip a coin. If tails, this attack"
	line "does nothing."
	done

SlackOffName:
	text "Slack Off"
	done

SlackOffDescription:
	text "Remove all damage counters from"
	line "Slakoth. Slakoth can't attack during"
	line "your next turn."
	done

SlackerName:
	text "Slacker"
	done

VigorothsFurySwipesDescription:
	text "Flip 3 coins. This attack does 20"
	line "damage times the number of heads."
	done

VigorothsRageDescription:
	text "Does 20 damage plus 10 more damage"
	line "for each damage counter on Vigoroth."
	done

WildMonkeyName:
	text "Wild Monkey"
	done

LazyName:
	text "Lazy"
	done

LazyDescription:
	text "As long as Slaking is your Active"
	line "Pokémon, your opponent's Pokémon"
	line "can't use any Poké-Powers."
	done

CriticalMoveName:
	text "Critical Move"
	done

CriticalMoveDescription:
	text "Discard 1 basic Energy card attached"
	line "to Slaking in order to use this"
	line "attack. Slaking can't attack during"
	line "your next turn."
	done

InvisibleHandName:
	text "Invisible Hand"
	done

InvisibleHandDescription:
	text "Use only if the Defending Pokémon is"
	line "an Evolved Pokémon. Search your deck"
	line "for any 1 card and put it into your"
	line "hand. Shuffle your deck afterward."
	done

RepulsionName:
	text "Repulsion"
	done

RepulsionDescription:
	text "Flip a coin. If heads, return the"
	line "Defending Pokémon and all cards"
	line "attached to it to your opponent's"
	line "hand. Can't be used if your opponent"
	line "has no Benched Pokémon."
	done

CompassName:
	text "Compass"
	done

NosepassName:
	text "Nosepass"
	done

MinorErrandRunningName:
	text "Minor Errand-Running"
	done

MinorErrandDescription:
	text "Search your deck for up to 2 basic"
	line "Energy cards and put them into your"
	line "hand. Shuffle your deck afterward."
	done

KittenName:
	text "Kitten"
	done

LungeName:
	text "Lunge"
	done

EnergyDrawName:
	text "Energy Draw"
	done

EnergyDrawDescription:
	text "Once during your turn (before your"
	line "attack), you may discard 1 Energy"
	line "card from your hand. Then draw 3"
	line "cards. This power can't be used if"
	line "Delcatty is affected by a Special"
	line "Condition."
	done

MaxEnergySourceName:
	text "Max Energy Source"
	done

MaxEnergySourceDescription:
	text "Does 10 damage times the number of"
	line "Energy cards attached to Delcatty."
	done

PrimName:
	text "Prim"
	done

TinyRaccoonName:
	text "Tiny Raccoon"
	done

SeekOutName:
	text "Seek Out"
	done

SeekOutDescription:
	text "Search your deck for up to 2 cards"
	line "and put them into your hand. Shuffle"
	line "your deck afterward."
	done

ContinuousHeadbuttName:
	text "Continuous Headbutt"
	done

ContinuousHeadbuttDescription:
	text "Flip a coin until you get tails."
	line "This attack does 40 damage times the"
	line "number of heads."
	done

RushingName:
	text "Rushing"
	done

FlingName:
	text "Fling"
	done

FlingDescription:
	text "If your opponent has any Benched"
	line "Pokémon, he or she chooses 1 of them"
	line "and switches it with the Defending"
	line "Pokémon."
	done

GutsName:
	text "Guts"
	done

ShoveName:
	text "Shove"
	done

SlapDownName:
	text "Slap Down"
	done

SlapDownDescription:
	text "Flip 2 coins. This attack does 40"
	line "damage plus 10 more damage for each"
	line "heads."
	done

ArmThrustName:
	text "Arm Thrust"
	done

StampedeName:
	text "Stampede"
	done

TremblerName:
	text "Trembler"
	done

TremblerDescription:
	text "Flip a coin. If heads, the Defending"
	line "Pokémon is now Paralyzed. If tails,"
	line "this attack does nothing (not even"
	line "damage)."
	done

LongNoseName:
	text "Long Nose"
	done

RendName:
	text "Rend"
	done

RendDescription:
	text "If the Defending Pokémon has any"
	line "damage counters on it, this attack"
	line "does 20 damage plus 20 more damage."
	done

DoubleSpinName:
	text "Double Spin"
	done

DoubleSpinDescription:
	text "Flip 2 coins. This attack does 60"
	line "damage times the number of heads."
	done

ArmorName:
	text "Armor"
	done

RestName:
	text "Rest"
	done

RestDescription:
	text "Remove 4 damage counters and all"
	line "other conditions from Wailmer."
	line "Wailmer is now Asleep."
	done

WailmersWaterGunDescription:
	text "Does 20 damage plus 10 more damage"
	line "for each <WATER> Energy attached to"
	line "Wailmer but not used to pay for this"
	line "attack. You can't add more than 20"
	line "damage in this way."
	done

BallWhaleName:
	text "Ball Whale"
	done

WailordsTakeDownDescription:
	text "Wailord does 20 damage to itself."
	done

FloatWhaleName:
	text "Float Whale"
	done

BurnOffName:
	text "Burn Off"
	done

NumbName:
	text "Numb"
	done

LavaBurnName:
	text "Lava Burn"
	done

LavaBurnDescription:
	text "If your opponent has any Benched"
	line "Pokémon, choose 1 of them and this"
	line "attack does 10 damage to it. (Don't"
	line "apply Weakness and Resistance for"
	line "Benched Pokémon.)"
	done

FireSpinName:
	text "Fire Spin"
	done

CameruptsFireSpinDescription:
	text "Discard 2 basic Energy cards"
	line "attached to Camerupt in order to use"
	line "this attack."
	done

EruptionName:
	text "Eruption"
	done

NoEvolutionCardsInDeckText:
	text "There are no Silcoon or"
	line "Beautifly cards in your deck."
	done

DefendingPokemonIsNotEvolvedText:
	text "The Defending Pokémon is not"
	line "an Evolved Pokémon."
	done

RepulsionCheckText:
	text "Repulsion check! If Heads,"
	line "return the Defending Pokémon!"
	done

UnableToAttackDueToLoafingText:
	text "Unable to Attack. This Pokémon"
	line "is loafing around this turn."
	done

UnableDueToLazyText:
	text "Unable to use it due to the"
	line "effect of Slaking's Lazy."
	done

HardCocoonCheckText:
	text "Hard Cocoon check! If Heads,"
	line "reduce the damage by 30!"
	done

FlipUntilTailsText:
	text "Flip until Tails appears."
	line "40 damage for each Heads!"
	done

NoEnergyCardsInHandText:
	text "There are no Energy cards"
	line "in your hand."
	done

RolloutName:
	text "Rollout"
	done

DoubleStabName:
	text "Double Stab"
	done

DoubleStabDescription:
	text "Flip 2 coins. This attack does 20"
	line "damage times the number of heads."
	done

IronArmorName:
	text "Iron Armor"
	done

MagnitudeName:
	text "Magnitude"
	done

LaironsMagnitudeDescription:
	text "Does 10 damage to each Pokémon on"
	line "each player's Bench. (Don't apply"
	line "Weakness and Resistance for Benched"
	line "Pokémon.)"
	done

OneTwoStrikeName:
	text "One-Two Strike"
	done

OneTwoStrikeDescription:
	text "Flip 2 coins. This attack does 30"
	line "damage plus 20 more damage for each"
	line "heads."
	done

RetaliateName:
	text "Retaliate"
	done

RetaliateDescription:
	text "Flip a coin. If heads, this attack"
	line "does 10 damage times the number of"
	line "damage counters on Aggron. If tails,"
	line "this attack does nothing."
	done

DoubleLariatName:
	text "Double Lariat"
	done

DoubleLariatDescription:
	text "Flip 2 coins. This attack does 70"
	line "damage times the number of heads."
	done

MetalEnergyName:
	text "Metal Energy"
	done

MetalEnergyDescription:
	text "Provides <METAL> Energy. Attacks do"
	line "10 less damage to the Pokémon"
	line "this card is attached to (after"
	line "Weakness and Resistance)."
	line "(Only works on <METAL> Pokémon.)"
	line "(Not a basic Energy card.)"
	done

MetalPokemonText:
	text "Metal Pokémon"
	done

SurpriseAttackName:
	text "Surprise Attack"
	done

AcornName:
	text "Acorn"
	done

SteadyPunchName:
	text "Steady Punch"
	done

SteadyPunchDescription:
	text "Flip a coin. If heads, this attack"
	line "does 20 damage plus 10 more damage."
	done

WilyName:
	text "Wily"
	done

FeintAttackName:
	text "Feint Attack"
	done

FeintAttackDescription:
	text "Choose 1 of your opponent's Pokémon."
	line "This attack does 40 damage to that"
	line "Pokémon. Don't apply Weakness and"
	line "Resistance."
	done

WickedName:
	text "Wicked"
	done

BlotName:
	text "Blot"
	done

BlotDescription:
	text "Remove 1 damage counter from Lotad."
	done

WaterWeedName:
	text "Water Weed"
	done

SurpriseName:
	text "Surprise"
	done

JollyName:
	text "Jolly"
	done

LombreDescription:
	text "It wakes at sunset and loves pranks."
	line "Anglers often feel it tugging on"
	line "their lines."
	done

RainDishName:
	text "Rain Dish"
	done

RainDishDescription:
	text "Between turns, remove 1 damage"
	line "counter from Ludicolo."
	done

HydroPunchName:
	text "Hydro Punch"
	done

HydroPunchDescription:
	text "Does 50 damage plus 10 more damage"
	line "for each <WATER> Energy attached to"
	line "Ludicolo but not used to pay for"
	line "this attack's Energy cost. You can't"
	line "add more than 20 damage in this way."
	done

CarefreeName:
	text "Carefree"
	done

SeagullName:
	text "Seagull"
	done

PelippersWaterGunDescription:
	text "Does 30 damage plus 10 more damage"
	line "for each <WATER> Energy attached to"
	line "Pelipper but not used to pay for"
	line "this attack's Energy cost. You can't"
	line "add more than 20 damage in this way."
	done

WaterBirdName:
	text "Water Bird"
	done

SuperThunderWaveName:
	text "Super Thunder Wave"
	done

ChargeName:
	text "Charge"
	done

ChargeDescription:
	text "Attach a <LIGHTNING> Energy card from"
	line "your discard pile to Electrike."
	done

ElectrikesThunderJoltDescription:
	text "Flip a coin. If tails, Electrike"
	line "does 10 damage to itself."
	done

ManectricsGigashockDescription:
	text "Does 10 damage to 2 of your"
	line "opponent's Benched Pokémon (1 if"
	line "there is only 1). (Don't apply"
	line "Weakness and Resistance for Benched"
	line "Pokémon.)"
	done

DischargeName:
	text "Discharge"
	done

AttractCurrentName:
	text "Attract Current"
	done

AttractCurrentDescription:
	text "Search your deck for a <LIGHTNING>"
	line "Energy card and attach it to 1 of"
	line "your Pokémon. Shuffle your deck"
	line "afterward."
	done

ManectricsThunderJoltDescription:
	text "Flip a coin. If tails, Manectric"
	line "does 10 damage to itself."
	done

TinySwallowName:
	text "Tiny Swallow"
	done

DriveOffName:
	text "Drive Off"
	done

DriveOffDescription:
	text "Once during your turn (before your"
	line "attack), if Swellow is your Active"
	line "Pokémon, you may have your opponent"
	line "switch the Defending Pokémon with 1"
	line "of his or her Benched Pokémon. This"
	line "power can't be used if Swellow is"
	line "affected by a Special Condition."
	done

SwallowName:
	text "Swallow"
	done

ToxicVibrationName:
	text "Toxic Vibration"
	done

ToxicVibrationDescription:
	text "Flip a coin. If heads, the Defending"
	line "Pokémon is now Poisoned. If tails,"
	line "the Defending Pokémon is now Asleep."
	done

PesterName:
	text "Pester"
	done

FireflyName:
	text "Firefly"
	done

ChaoticNoiseName:
	text "Chaotic Noise"
	done

ChaoticNoiseDescription:
	text "Flip a coin. If heads, the Defending"
	line "Pokémon is now Confused. If tails,"
	line "the Defending Pokémon is now Asleep."
	done

IllumiseName:
	text "Illumise"
	done

TargetSlashName:
	text "Target Slash"
	done

TargetSlashDescription:
	text "If the Defending Pokémon is Seviper,"
	line "this attack does 10 damage plus 30"
	line "more damage."
	done

SuperSlashName:
	text "Super Slash"
	done

SuperSlashDescription:
	text "If the Defending Pokémon is an"
	line "Evolved Pokémon, this attack does 30"
	line "damage plus 30 more damage."
	done

CatFerretName:
	text "Cat Ferret"
	done

DeadlyPoisonName:
	text "Deadly Poison"
	done

DeadlyPoisonDescription:
	text "You may discard a <GRASS> Energy card"
	line "attached to Seviper. If you do, the"
	line "Defending Pokémon is now Poisoned."
	done

ExtraPoisonName:
	text "Extra Poison"
	done

FangSnakeName:
	text "Fang Snake"
	done

HauntName:
	text "Haunt"
	done

HauntDescription:
	text "Put 1 damage counter on the"
	line "Defending Pokémon."
	done

RequiemName:
	text "Requiem"
	done

DuskullLv18Description:
	text "Its single red eye drifts from one"
	line "side to the other as it hunts"
	line "through the dark."
	done

JudgementName:
	text "Judgement"
	done

JudgementDescription:
	text "Flip 2 coins. If both of them are"
	line "heads, the Defending Pokémon is"
	line "Knocked Out."
	done

RandomCurseName:
	text "Random Curse"
	done

RandomCurseDescription:
	text "Put 5 damage counters on the"
	line "Defending Pokémon."
	done

BeckonName:
	text "Beckon"
	done

RainDishHealText:
	text "Rain Dish removed 1 damage counter"
	line "from <RAMTEXT>."
	done

ChooseOpponentsPokemonToDamageText:
	text "Choose 1 of your opponent's Pokémon"
	line "to damage."
	done

WasShuffledIntoTheDeckText:
	text "<RAMTEXT> was shuffled"
	line "into the Deck."
	done

WasAttachedText:
	text "<RAMTEXT> was attached."
	done

NoLightningEnergyInDiscardPileText:
	text "No Lightning Energy in"
	line "the Discard Pile."
	done

CanOnlyBeUsedInTheArenaText:
	text "Can only be used as the"
	line "Active Pokémon."
	done

IfHeadsPoisonedIfTailsAsleepText:
	text "If Heads, opponent is Poisoned."
	line "If Tails, opponent is Asleep."
	done

IfHeadsConfusedIfTailsAsleepText:
	text "If Heads, opponent is Confused."
	line "If Tails, opponent is Asleep."
	done

DiscardGrassEnergyToPoisonText:
	text "Discard 1 Grass Energy?"
	done

IfBothHeadsKnockedOutText:
	text "Knock Out check! If 2 Heads,"
	line "opponent is Knocked Out."
	done

SurpriseDescription:
	text "Choose a card from your opponent's"
	line "hand at random and shuffle it into"
	line "their deck."
	done

PesterDescription:
	text "If the Defending Pokémon is Asleep,"
	line "Confused, Paralyzed, or Poisoned,"
	line "this attack does 20 damage plus 20"
	line "more damage."
	done

WitheringDustName:
	text "Withering Dust"
	done

WitheringDustDescription:
	text "As long as Beautifly is in play,"
	line "don't apply Resistance for any"
	line "Active Pokémon."
	done

PoisonResistanceName:
	text "Poison Resistance"
	done

PoisonResistanceDescription:
	text "Zangoose can't be Poisoned."
	done

GlowingScreenName:
	text "Glowing Screen"
	done

GlowingScreenDescription:
	text "As long as Volbeat is in play, any"
	line "damage done to Illumise by attacks"
	line "from <FIGHTING> Pokémon is reduced"
	line "by 30."
	done

UpliftingGlowName:
	text "Uplifting Glow"
	done

UpliftingGlowDescription:
	text "As long as Illumise is in play,"
	line "Volbeat's Retreat Cost is 0."
	done

AmnesiaName:
	text "Amnesia"
	done

AmnesiaDescription:
	text "Choose 1 of the Defending Pokémon's"
	line "attacks. That Pokémon can't use that"
	line "attack during your opponent's next"
	line "turn."
	done

DarknessEnergyName:
	text "Darkness Energy"
	done

DarknessEnergyDescription:
	text "Provides <DARKNESS> Energy. Attacks by"
	line "the Pokémon this card is attached"
	line "to do 10 more damage to the Active"
	line "Pokémon (before Weakness and"
	line "Resistance)."
	line "(Only works on <DARKNESS> Pokémon.)"
	line "(Not a basic Energy card.)"
	done

DarknessPokemonText:
	text "Darkness Pokémon"
	done

PokemonExRuleDescription:
	text "When Pokémon-ex has been Knocked"
	line "Out, your opponent takes 2 Prize"
	line "cards."
	done


HealingEggDescription:
	text "Remove 2 damage counters (1 if there"
	line "is only 1) from each of your"
	line "Pokémon. Remove no damage counters"
	line "from Chansey ex."
	done


HealingEggName:
	text "Healing Egg"
	done


ChanseyExDoubleEdgeDescription:
	text "Chansey ex does 60 damage to itself."
	done


ElectabuzzExQuickAttackDescription:
	text "Flip a coin. If heads, this attack"
	line "does 40 damage plus 20 more damage."
	done


HitmonchanExSteadyPunchDescription:
	text "Flip a coin. If heads, this attack"
	line "does 10 damage plus 10 more damage."
	done


SkyUppercutDescription:
	text "This attack's damage is not affected"
	line "by Resistance."
	done


SkyUppercutName:
	text "Sky Uppercut"
	done


EnergyBallDescription:
	text "Does 10 damage plus 10 more damage"
	line "for each Energy attached to Lapras"
	line "ex but not used to pay for this"
	line "attack's Energy cost. You can't add"
	line "more than 20 damage in this way."
	done


EnergyBallName:
	text "Energy Ball"
	done


InflictConfusionExDescription:
	text "The Defending Pokémon is now"
	line "Confused."
	done


MewtwoExEnergyAbsorptionDescription:
	text "Attach up to 2 Energy cards from"
	line "your discard pile to Mewtwo ex."
	done


ScytherExAgilityDescription:
	text "Flip a coin. If heads, prevent all"
	line "effects of an attack, including"
	line "damage, done to Scyther ex during"
	line "your opponent's next turn."
	done


DoubleScratchDescription:
	text "Flip 2 coins. This attack does 10"
	line "damage times the number of heads."
	done


DoubleScratchName:
	text "Double Scratch"
	done


BeatUpDescription:
	text "Flip a coin for each of your Pokémon"
	line "in play (including Sneasel ex). This"
	line "attack does 20 damage times the"
	line "number of heads."
	done


BeatUpName:
	text "Beat Up"
	done


AggronExRendDescription:
	text "If the Defending Pokémon has any"
	line "damage counters on it, this attack"
	line "does 30 damage plus 30 more damage."
	done


MetalSurgeDescription:
	text "Does 20 damage to each of your"
	line "opponent's Benched Pokémon. (Don't"
	line "apply Weakness and Resistance for"
	line "Benched Pokémon.)"
	done


MetalSurgeName:
	text "Metal Surge"
	done


FeedbackDescription:
	text "Count the number of cards in your"
	line "opponent's hand. Put that many"
	line "damage counters on the Defending"
	line "Pokémon."
	done


FeedbackName:
	text "Feedback"
	done


PsystormDescription:
	text "Does 10 damage times the total"
	line "amount of Energy attached to all"
	line "Pokémon in play."
	done


PsystormName:
	text "Psystorm"
	done


DazzleBlastName:
	text "Dazzle Blast"
	done


MegaThunderboltDescription:
	text "Discard all Energy cards attached to"
	line "Raichu ex."
	done


MegaThunderboltName:
	text "Mega Thunderbolt"
	done


ChanseyExName:
	text "Chansey ex"
	done


ElectabuzzExName:
	text "Electabuzz ex"
	done


HitmonchanExName:
	text "Hitmonchan ex"
	done


LaprasExName:
	text "Lapras ex"
	done


MewtwoExName:
	text "Mewtwo ex"
	done


ScytherExName:
	text "Scyther ex"
	done


SharpClawName:
	text "Sharp Claw"
	done


SneaselExName:
	text "Sneasel ex"
	done


AggronExName:
	text "Aggron ex"
	done


GardevoirExName:
	text "Gardevoir ex"
	done


RaichuExName:
	text "Raichu ex"
	done

BurnCheckText:
	text "Burn check!"
	line "If Heads, opponent is Burned."
	done


PokemonsBurnCheckText:
	text "<RAMTEXT>'s Burn check."
	line "If Tails, 20 damage."
	done


Received20DamageDueToBurnText:
	text "<RAMTEXT> received"
	line "20 damage due to Burn."
	done


ThereWasNoEffectFromBurnText:
	text "There was no effect"
	line "from Burn."
	done


MayInflictBurnDescription:
	text "Flip a coin. If heads, the Defending"
	line "Pokémon is now Burned."
	done


InflictBurnDescription:
	text "The Defending Pokémon is now Burned."
	done


MagmarExSmokescreenDescription:
	text "If the Defending Pokémon tries to"
	line "attack during your opponent's next"
	line "turn, your opponent flips a coin. If"
	line "tails, that attack does nothing."
	done


SuperSingeName:
	text "Super Singe"
	done


MagmarExName:
	text "Magmar ex"
	done

PCPackMenuOptionsText:
	text "Colosseum"
	line "Evolution"
	line "Mystery"
	line "Laboratory"
	line "Sky Pillar"
	line "Desert Ruins"
	line "Team Magma"
	line "Team Aqua"
	line "Back"
	done

ExtraPoisonDescription:
	text "If the Defending Pokémon is"
	line "Pokémon-ex, the Defending Pokémon"
	line "is now Asleep and Poisoned."
	done

NoDrawOnFirstTurnText:
	text "You go first, so you don't"
	line "draw a card this turn."
	done

DrawExtraCardsForMulligansText:
	text "Opponent redrew. Draw <RAMNUM> card(s)?"
	done

NoSupporterOnFirstTurnText:
	text "Whoever goes first can't play a"
	line "Supporter on their first turn."
	done

OneSupporterPerTurnText:
	text "You already played a Supporter"
	line "this turn."
	done

AllPokemonHaveToolText:
	text "All of your Pokémon already"
	line "have a Pokémon Tool."
	done

ChoosePokemonToAttachToolToText:
	text "Choose a Pokémon to attach"
	line "the Pokémon Tool to."
	done

AlreadyHasToolText:
	text "That Pokémon already has"
	line "a Pokémon Tool."
	done

OranBerryHealText:
	text "Oran Berry removed"
	line "2 damage counters!"
	done

OneStadiumPerTurnText:
	text "You already played a Stadium"
	line "this turn."
	done

StadiumInPlayText:
	text "Stadium"
	done

DesertRuinsText:
	text "Desert Ruins put a damage counter"
	line "on each Pokémon-ex with 100+ HP."
	done

RainbowEnergyName:
	text "Rainbow Energy"
	done

RainbowEnergyDescription:
	text "Provides every type of Energy, but"
	line "only 1 Energy at a time. When you"
	line "attach it from your hand, put 1"
	line "damage counter on that Pokémon."
	line "Doesn't count as basic Energy."
	done

RainbowEnergyDamageText:
	text "Rainbow Energy put a damage"
	line "counter on the Pokémon."
	done

PokeBodyText:
	text "Poké-Body"
	done

HavePokeBodyText:
	text "<RAMTEXT> has a"
	line "Poké-Body."
	done

NoPokemonForRareCandyText:
	text "No card in hand can evolve"
	line "your Basic Pokémon."
	done

EnergyRestoreCoinText:
	text "Get 1 basic Energy card"
	line "for each heads."
	done

ChooseEvolutionCardFromDeckText:
	text "Choose an Evolution card"
	line "from your deck."
	done

ChooseEvolutionCardText:
	text "Choose an"
	line "Evolution card."
	done

ChoosePokemonToHealText:
	text "Choose a Pokémon to heal."
	done

ChooseABasicEnergyCardText:
	text "Choose a basic"
	line "Energy card."
	done

ChooseUpTo3EnergyText:
	text "Choose up to 3"
	line "different Energy."
	done

ChooseUpTo3BasicPokemonText:
	text "Choose up to 3 Basic"
	line "of different types."
	done

ChooseABasicPokemonText:
	text "Choose a"
	line "Basic Pokémon."
	done

DualBallCoinText:
	text "Get 1 Basic Pokémon"
	line "for each heads."
	done

ChooseOpponentsTypeText:
	text "Choose a Pokémon of"
	line "an opponent's type."
	done

DrewCardsDiscardOneText:
	text "Drew 3 cards."
	line "Discard 1 card."
	done

WasDiscardedText:
	text "<RAMTEXT>"
	line "was discarded."
	done

Choose2CardsForHandText:
	text "Choose 2 cards"
	line "for your hand."
	done

ChooseBottomCardText:
	text "Choose the"
	line "bottom card."
	done

ChoosePokemonOrEnergyText:
	text "Choose a Pokémon"
	line "or Energy card."
	done

ChooseCardForTopText:
	text "Choose the card"
	line "to put on top."
	done

Choose2CardsForTopText:
	text "Choose 2 cards. The"
	line "1st goes on top."
	done

Choose5PokemonOrEnergyText:
	text "Choose 5 Pokémon or"
	line "basic Energy cards."
	done

NoPokemonOrEnergyInDiscardPileText:
	text "There are no Pokémon or basic"
	line "Energy in the discard pile."
	done

CantChoosePokemonExText:
	text "You can't choose a Pokémon-ex."
	done

NoBasicEnergyAttachedText:
	text "There's no basic Energy attached."
	done

ChooseEnergyToMoveText:
	text "Choose a Pokémon and the"
	line "basic Energy to move."
	done

OnlyBasicEnergyText:
	text "It has to be a basic Energy."
	done

ChoosePokemonToMoveEnergyToText:
	text "Choose the Pokémon to"
	line "move the Energy to."
	done
