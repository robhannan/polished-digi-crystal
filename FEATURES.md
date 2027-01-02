# Features

These are some of the features of Digimon Polished Crystal. The first two sections are new; most of the rest comes from Polished Crystal 3.3.0, adjusted where the Digimon changed it. It contains some spoilers.


## Digimon

* **190 Digimon**, with their own types, stats, abilities, learnsets and Digivice entries. Stats and catch rates fit the stage, from Fresh to Ultra.
* **99 Pokémon remain**, and still appear in the wild and on trainers' teams.
* **Branching Digivolution.** Most Digimon have at least two. Level, friendship, neglect, time of day, Attack against Defense and battles won decide which.
* **DNA Digivolution** fuses two Digimon in the party, such as ExVeemon and Stingmon into Paildramon. Kimeramon and Huanglongmon take four.
* **Ten Digimentals** are reusable key items, and replace the evolution stones.
* **Eight crests** are reusable key items that warp a partner straight to its Mega.
* **Digicores**, carried by wild holy beasts, turn other Digimon into holy beasts.
* **165 signature moves**, such as Terra Force and Pepper Breath: existing moves with a name from the English dub, and sometimes an animation of their own, for one Digimon.
* **The `???` type** is neutral to everything. Kimeramon, Eater and the three Millenniummon have it.
* Wild Digimon fit the level of the place, and every Digimon can be obtained.

See the [evolution list](docs/digimon/evolutions.txt) for every Digivolution, and the [roster](docs/digimon/roster.csv) for stats.


## World

* **The chosen children lead the Gyms.** Yolei, Cody, Catherine, Ken, Michael, Ryo, Willis and Davis lead Johto's. Izzy, Kari, Joe, Mimi, T.K., Sora, Matt and Tai lead Kanto's.
* **Gyms reward Digimentals and crests**, which the Trainer Card shows in place of badges.
* **The Digivice** replaces the Pokédex. It shows each Digimon's stage, and its Evo page lists what it can turn into.
* **The D-Terminal** replaces the Pokégear. Trainers send mail that waits until you read it.
* **Eggs are Digi-eggs.** Most hatch into an In-Training Digimon.
* **A narrow font** in message boxes and most menus.


## Moves

* Added: Acrobatics, Aerial Ace, Air Slash, Aqua Jet, Aqua Tail, Astonish, Aura Sphere, Avalanche, Brave Bird, Bubble Beam, Bug Bite, Bug Buzz, Bulk Up, Bulldoze, Bullet Punch, Calm Mind, Close Combat, Dark Pulse, Dazzlingleam, Disarm Voice, Double Slap, Dragon Claw, Dragon Dance, Dragon Pulse, Draining Kiss, Drain Punch, Earth Power, Energy Ball, Extrasensory, Facade, Feint Attack, Flame Charge, Flare Blitz, Flash Cannon, Focus Blast, Fresh Snack, Fury Strikes, Giga Impact, Gunk Shot, Gyro Ball, Hail, Healinglight, Hex, Hone Claws, Hurricane, Hyper Voice, Ice Shard, Icicle Crash, Icicle Spear, Iron Head, Knock Off, Moonblast, Nasty Plot, Night Slash, Play Rough, Poison Jab, Power Gem, Power Whip, Psystrike, Rock Blast, Roost, Scald, Seed Bomb, Shadow Claw, Shell Smash, Skill Swap, Solar Beam, Sonic Boom, Stone Edge, Sucker Punch, Toxic Spikes, Trick, Trick Room, U Turn, Venoshock, Volt Switch, Water Pulse, Wild Charge, Will O Wisp, X Scissor, Zen Headbutt.
* Removed: Acid Armor, Barrage, Beat Up, Bide, Bind, Bone Club, Bone Rush, Bubble, Bubblebeam, Clamp, Comet Punch, Constrict, Conversion2, Cotton Spore, Detect, Doubleslap, Egg Bomb, Faint Attack, Fissure, Flail, Flame Wheel, Frustration, Fury Attack, Fury Cutter, Fury Swipes, Guillotine, Harden, Horn Drill, Jump Kick, Kinesis, Lock On, Lovely Kiss, Meditate, Mega Kick, Mega Punch, Milk Drink, Mimic, Mind Reader, Mirror Move, Mist, Moonlight, Morning Sun, Nightmare, Poison Gas, Pound, Powder Snow, Present, Psych Up, Psywave, Razor Wind, Rolling Kick, Sand Attack, Selfdestruct, Sharpen, Skull Bash, Sky Attack, Slam, Sludge, Smog, Snore, Softboiled, Solarbeam, Sonicboom, Spider Web, Spike Cannon, Spite, Submission, Sweet Scent, Synthesis, Tail Whip, Triple Kick, Twineedle, Twister, Vicegrip, Vital Throw, Whirlwind, Withdraw.

## Battle Mechanics

* The Fairy type is implemented. Type-enhancing held items are present: Fairy Feather boosts Fairy-type moves (HELD_TYPE_BOOST -> FAIRY), and Silk Scarf boosts Normal-type moves (HELD_TYPE_BOOST -> NORMAL).
* Type chart and move attributes updated to Gen VI.
* Physical/Special/Status split.
* Natures (determined from DVs since personality values don't exist in Gen II) thanks to FredrIQ.
* Gain experience from catching Digimon.
* Play low-pitched cries when a player or foe Digimon faints.
* Money loss uses a Gen VI-style formula.
* Shiny Digimon are determined by the project's shiny flag; the base shiny chance is 1/4096 (SHINY_NUMERATOR = 16). The Shiny Charm and the Masuda method modify this chance in egg/capture logic. The Odd Egg is always shiny.
* Type-enhancing items raise by 20%, not 10%.
* Critical hits do 150% damage, not 200%, but are more likely.
* Electric-type Digimon are immune to paralysis, even from Tri Attack.
* Ice-type Digimon are immune to freezing, even from Tri Attack.
* Fire-type Digimon are immune to burns, even from Tri Attack.
* Steel-type Digimon are immune to poisoning.
* Poison-type Digimon always hit with Toxic.
* Curse is Ghost-type.
* Roar, Whirlwind, and Struggle are unaffected by accuracy or evasion, like Swift.
* Growth raises Attack and Special Attack, by two stages in sunlight.
* Hidden Power is always 70 power.
* Double-Edge and Flare Blitz do 33% recoil damage.
* Twineedle checks for poison after each hit.
* Sandstorm does 1/16 damage per turn.
* Substitute blocks Transform, Swagger, and trapping moves; does not block draining moves; and prevents gaining money from Pay Day.
* Protect works from behind a Substitute.
* Struggle does 25% of max HP recoil damage.
* Sleep lasts 1-3 turns, not 1-7.
* 20% chance to defrost each turn, not 10%.
* Disable lasts for 4 turns.
* Waterfall has a 20% flinch chance.
* X Accuracy boosts accuracy, it does not ignore accuracy checks entirely.
* Leppa Berry (formerly MysteryBerry) restores 10 PP, not 5.
* Sitrus Berry (formerly Gold Berry) restores 25% of max HP, not 30 HP.
* Paralyze and Freeze animations play each turn.
* Rock-type Digimon get Sp.Def boosted by 50% in a sandstorm.
* Wild Digimon have more common held items (50% chance for a common one and 5% for a rare one). Giving an Amulet Coin to your lead Digimon increases this to 60% and 10%.


## Overworld Mechanics

* Hold B to use Running Shoes, or turn on the Option to always use them.
* Unlimited-use TMs.
* Continuous Repel system. (You will be prompted when one wears off.)
* Cure poison when it reaches 1 HP outside a battle.
* Digi-eggs hatch at level 1. Abilities or items like Flame Body and the Oval Charm make them hatch faster.
* Trees randomly give 1, 2, or 3 Berries.
* Surf at Bicycle/Running Shoes speed.
* Maximum $9,999,999 money and 50,000 coins.
* Bag pocket sizes: Items 75, Medicine 37, Balls 25, Berries 31 (per-pocket capacities; item stacks up to 99).
* Bill will write to warn you when the PC/storage is nearly or completely full. The storage system will automatically place new Digimon into the next available box if the current box is full, and it reports if the entire PC is full (in which case you'd need to free space).


## Maps

* Restored locations from R/B/Y and HG/SS: Viridian Forest, Pewter Museum, Celadon Hotel, Silph Co., Pokémon Mansion, Seafoam Islands, Cerulean Cave, Goldenrod PokéCom Center, and Bellchime Trail, and more!
* New / expanded main overworld locations and features included here (examples):
	- Cinnabar Volcano (multi-floor), Cinnabar Island and related areas
	- A new floor and expanded layout(s) in Rock Tunnel
	- Cherrygrove Bay and expanded Cherrygrove town content
	- Goldenrod Harbor (and Harbour Gate / dual-coast connections)
	- Route 35 coast and several coast/harbour/dual-coast route variants
	- Battle Tower and Battle Factory areas (rematches / postgame facilities)
	- Magnet Tunnel (east/inside/west), Dim Cave (multiple floors), Seafoam Islands, Union Cave expansions, and many additional cave/dungeon floors
	- Multiple islands and special locations: Whirl Island, Valencia Island, Elemental/Faraway/Lucky/Lightning/Ice Islands and associated roofs/inside maps
	- Ruins of Alph (expanded chambers), Sinjoh Ruins, Dragon Shrine / Dragon's Den, Tin Tower expansions, Embedded Tower, and other late-game shrine/tower content
	- Lake of Rage variants (flooded, Magikarp house, hidden power house) and Snowtop Mountain
	- Olivine City additions and route connections (Route 35 coast dual mappings), Blackthorn City and nearby map content
	- Numerous route extensions and gated route variants (many Route NN files for weather/gate/house variants across Johto & Kanto)
* Decorative features added to cities and routes, often from HG/SS.
* HG/SS-style Town Map.


## Events

* Team Rocket has another plan to thwart.
* The old Rocket Hideout is repurposed and — by night — is occupied by three leaders (Candela, Spark, and Blanche) who work as teachers by day and are involved in a mysterious project in the hideout.
* Random Wonder Trades in the Goldenrod PokéCom Center, including random held items and original trainers.
* Wonder Trade improvements: post-Elite Four behaviour and bug fixes, Eggs can be Wonder Traded, and a small chance for Wonder Traded Digimon to have Pokérus.
* Catching all 26 Unown is worthwhile…
* Move Reminder in the same house as the Move Deleter. (Code borrowed from TPP Anniversary Crystal, thanks to its developers graciously making [their source code](https://github.com/TwitchPlaysPokemon/tppcrystal251pub/) public.)
* Many move tutors throughout Johto and Kanto (about 48 locations).
* Battle Tower and Battle Factory have dedicated events and NPCs (intros, open/closed state, and battle-room trainers such as Anabel, Riley, Buck, Cheryl, Marley, Mira, and others).
* Yolei is in Dark Cave, encouraging you to beat Sprout Tower first.
* Photographing your Digimon at the Cianwood Photo Studio once a day now makes it happier, like haircuts or massages. (No more GameBoy Printer support.)
* The Mystery Gift girl in Goldenrod Dept. Store gives you a random Berry once a day. (No more Mystery Gift support.)
* The Poké Seer is replaced by the Stats Judge.
* The electric fences in Vermilion Gym are back.
* Celadon Dept. Store now has a TV Game floor and a Home Decor wing.
* Revised in-game trades.
* Revised Game Corner prizes.
* Revised Buena's Password prizes.
* The Odd Egg is always shiny, with an equal chance to be either gender.
* Three of Prof. Oak's aides give you items as you fill the Digivice.
* Eusine shows you the legendary beasts in Celadon City in case you haven't found them roaming.
* Fainted legendaries come back after you beat the Elite Four.


## Trainers

* Lyra from HG/SS is your friendly rival. She battles you and gives you some items throughout the game.
* The four Rocket Executives from HG/SS are introduced.
* New trainer classes: Elder, Rich Boy, Schoolgirl, Cowgirl, Battle Girl, Hex Maniac, Guitarist♀, Officer♀, Sr. & Jr., Couple, Breeder, PI, Dragon Tamer, Ace Duo, and Roughneck.
* Battle Lorelei, Agatha, Bill, Valerie, and some other special characters.
* Battle Cal in Viridian City's Trainer House if you're a girl, Kay if you're a boy.
* Rematch the Elite Four at higher levels after earning all 16 badges.
* Rematch Gym Leaders and other special trainers in the Fighting Dojo after earning all 16 badges.
* Battle Tower has new trainers.
* A few NPC trainers have shiny Digimon.
* Breeders can be rebattled like in B2/W2.


## Items

* Revised set of 75 TMs and 6 HMs (see `constants/tmhm_constants.asm`).
* Four new Poké Balls from Devon Corp.
* Dome Fossil, Helix Fossil, and Old Amber. Revive them in the now-open Pewter Museum of Science.
* All of the decorations for your room are available in different places.
* Earn a Silver Trophy when you beat the Elite 4 and a Gold Trophy when you rematch them at higher levels.
* Other items including Eviolite, Muscle Band, Wise Glasses, Life Orb, Choice Band/Scarf/Specs, Assault Vest, Leftovers, Silk Scarf, and X Spcl. Def.


## Bug Fixes

* Dragon Fang boosts Dragon-type moves, not Dragon Scale.
* Burn/Poison/Paralyze improve catch rate.
* Love Ball catches opposite sex.
* Fast Ball catches flee-prone Digimon.
* Medium-Slow growth rate experience underflow at level 1.
* HP bar lowers at the same speed even for high HP.
* Belly Drum needs to cut HP to raise Attack.
* Lake of Rage Swimmon are larger, not smaller.
* Rocket Executives use Team Rocket battle music, not just Grunts.
* The Ruins of Alph tile with their surrounding maps. (Did this annoy anyone else when making huge maps of Johto?)


## Difficulty

* Default Set battle style.
* Enemy AI doesn't fail an extra 25% of the time with sleep or poison-inducing moves, or 40% of the time with stat drops.
* No badge boosts to stats or types.
* Improved some trainers' rosters, movesets, held items, and DVs (particularly Gym Leaders, the Elite Four, and other bosses).
* AI improvements, such as not trying to paralyze Electric types or burn Fire types.
* A smoothly increasing level curve, with the final trainer of the game at level 100.


## Changes and Buffs

### Pokémon

These types of remaining Pokémon differ from the official games:

* Sunflora is Grass/Fire.
* Electivire is Electric/Fighting.
* Magmortar is Fire/Fighting.
* Rhyperior is Steel/Rock.
* Mismagius is Ghost/Fairy.

### Moves

* Attribute differences (per-move):
  - Absorb: pp: 20 -> 25
  - Blizzard: power: 120 -> 110
  - Cut: power: 50 -> 60; type: NORMAL -> STEEL; accuracy: 95 -> 100
  - Dig: power: 60 -> 90
  - Fire Spin: power: 15 -> 40; accuracy: 70 -> 90
  - Flamethrower: power: 95 -> 90
  - Fly: power: 70 -> 90; accuracy: 95 -> 100
  - Glare: accuracy: 75 -> 100
  - Hidden Power: power: 1 -> 70; type: NORMAL -> UNKNOWN_T
  - Leech Life: power: 20 -> 80; pp: 15 -> 10
  - Low Kick: power: 50 -> 1; accuracy: 90 -> 100
  - Minimize: pp: 20 -> 10
  - Rapid Spin: power: 20 -> 50; pp: 40 -> 20
  - Recover: pp: 20 -> 5
  - Rock Smash: power: 20 -> 40
  - Sing: accuracy: 55 -> 75
  - Struggle: type: NORMAL -> UNKNOWN_T
  - Sunny Day: accuracy: 90 -> 100
  - Surf: power: 95 -> 90
  - Swagger: accuracy: 90 -> 85
  - Tackle: power: 35 -> 40; accuracy: 95 -> 100
  - Thrash: power: 90 -> 120; pp: 20 -> 10
  - Thunder: power: 120 -> 110
  - Thunderbolt: power: 95 -> 90
  - Wrap: accuracy: 85 -> 90

The [faithful version](FAQ.md#what-is-different-in-the-faithful-version) keeps the official types, stats and move attributes for these. Digimon are the same in both.


## Graphics and Music

* Restored original Japanese sprites for Beauty, Fisher, Medium, Sage, and Swimmer♀.
* Replaced Twins sprite with a devamped one from B/W.
* New music ported from RBY and devamped from future generations.
* Color-coded starter Poké Balls.
* Item balls for TMs are yellow (inspired by Gen VI's yellow).


## More Tweaks

* Lowercase Digimon, moves, items, types, names, etc.
* Fast text by default.
* Stereo sound by default.
* Third Trainer Card page for Kanto badges.
* Fourth stats page for capture data formerly told by the Poké Seer.
* Move stats include type, category, power, and accuracy.
* The Mineral Badge, not Storm Badge, makes Digimon up to L70 obey, like in HG/SS.
* The Zephyr Badge lets you use traded Digimon up to level 20, like in HG/SS.
* Flash does not require the Zephyr Badge.
* Updated language (Pack → Bag, Enemy → Foe, Cooltrainer → Ace Trainer, Fisher → Fisherman, Elixer → Elixir, Pink Bow → Silk Scarf, new Berry names, etc).
* Brass Tower → Gong Tower (かね *kane* can mean 金 "metal" or 鉦, a gong-like bell).
* Fly to the Rock Tunnel/Power Plant Pokémon Center.
* Fishing works 75% of the time, not 50%.
* Always show numbers in the Digivice, even in Johto order.
