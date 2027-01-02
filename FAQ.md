# FAQ

If you have a question about playing Digimon Polished Crystal, or think you've found a bug, please read this first. The game is a work in progress, and the [plan](docs/digimon/PLAN.md) lists what is still missing.

### Contents

* [Where can I download the game?](#where-can-i-download-the-game)
* [Does my old save work?](#does-my-old-save-work)
* [Which emulator should I use?](#which-emulator-should-i-use)
* [Are there cheat codes?](#are-there-cheat-codes)
* [Is there documentation for all the Digimon, items and moves?](#is-there-documentation-for-all-the-digimon-items-and-moves)
* [What are the options at the start of a new game?](#what-are-the-options-at-the-start-of-a-new-game)
* [How can I change the current time?](#how-can-i-change-the-current-time)
* [I don't recognize this move, what is it?](#i-dont-recognize-this-move-what-is-it)
* [How do I digivolve my Digimon?](#how-do-i-digivolve-my-digimon)
* [Where do I get the legendary Digimon?](#where-do-i-get-the-legendary-digimon)
* [Where do I get this item?](#where-do-i-get-this-item)
* [My Digimon is a different color, is it shiny?](#my-digimon-is-a-different-color-is-it-shiny)
* [Where do I get Silver/Gold Leaves?](#where-do-i-get-silvergold-leaves)
* [Where do I get this TM/HM?](#where-do-i-get-this-tmhm)
* [What do blessings and photographs do?](#what-do-blessings-and-photographs-do)
* [What is the Judge Machine?](#what-is-the-judge-machine)
* [What are the "door-shaped grooves" in the Ruins of Alph and Route 47?](#what-are-the-door-shaped-grooves-in-the-ruins-of-alph-and-route-47)
* [What is different in the faithful version?](#what-is-different-in-the-faithful-version)
* [How can I switch between the faithful and the regular version?](#how-can-i-switch-between-the-faithful-and-the-regular-version)

### Where can I download the game?

There is no release yet. Build the ROM with the [install guide](INSTALL.md). You only need the .gbc file to play.

Don't use the debug version for a normal playthrough. It is for testing: talk to your room's radio to unlock many things, and hold A+B to walk through walls.

### Does my old save work?

Saves from Polished Crystal don't load. Updates to this game can also stop older saves from loading, while it is in development. The game then says that the save doesn't match its version, and you need to start a new one.

### Which emulator should I use?

Not every emulator is compatible with this game. These recommendations come from Polished Crystal, which has the same engine:

#### PC:
* [mGBA](https://mgba.io/) - most popular emulator, no known incompatiblities, can also conveniently play GBA games
* [SameBoy](https://sameboy.github.io/) - one of the most accurate emulators, also has an iOS release
* [BGB](https://bgb.bircd.org/) - more accurate than mGBA, powerful debugger

#### Android:
* [RetroArch](https://www.retroarch.com/) - use SameBoy, mGBA or Gambatte core, **do not use VBA-M core**

#### iOS:
* [SameBoy](https://sameboy.github.io/) - see PC section

Conversely, the following emulators are known to have issues and **should not be used** to play it:

#### PC:
* VBA - this emulator has not been updated since 2004, do not ever use
* VBA-M - despite being actively updated, still is a very inaccurate emulator, use mGBA instead

#### iOS:
* Delta - has had more reports of issues than other emulators, though none are confirmed to be its fault. SameBoy is the safer choice

#### Android:
* MyOldBoy - while most of the game is playable, it is incompatible with the Real-Time Clock.
* Nostalgia.GBC - uses a save file structure that other tools can't read
* JohnGBC - is confirmed to cause rendering issues and possibly more.

#### Other:
* Goomba Color - used to play GB/C games from a GBA flashcart, this emulator can't even run vanilla Crystal

If your emulator isn't listed above, it is probably fine. If you run into a bug, check whether it also happens in SameBoy or BGB before you report it.

### Are there cheat codes?

Cheat codes are not supported: updates may change or break them, and they can corrupt your save. Turn them off before you report a bug.

To make your own, look up addresses in the .sym file, which is made when you build the game. It lists the memory address of every label in the source code. See [Discovering GameShark cheat codes](https://github.com/pret/pokecrystal/wiki/Discovering-GameShark-cheat-codes).

Polished Crystal's save editor and save patcher are not made for this game. Don't use them on your save.

### Is there documentation for all the Digimon, items and moves?

Use the game itself first. The Digivice shows stats, abilities, where each Digimon lives and what it can turn into. Write to Prof. Elm to find out how the first Digimon in your party digivolves, and to Lyra to find out when it learns its next move.

These files list the rest, and contain spoilers:

* [Digivolutions](docs/digimon/evolutions.txt), except DNA Digivolution
* [DNA Digivolutions](data/pokemon/dna_fusions.asm)
* [Every Digimon's types, stats and abilities](docs/digimon/roster.csv)
* [Signature moves](data/moves/signature_moves.asm)
* [Move attributes](data/moves/moves.asm)
* [Wild encounters](data/wild/)
* [Hidden Grottoes](data/events/hidden_grottoes/grottoes.asm)

Websites about Polished Crystal, such as its wiki and PolishedDex, don't cover the Digimon.

### What are the options at the start of a new game?

* **Natures:** Enables [natures](https://bulbapedia.bulbagarden.net/wiki/Nature) from Gen 3 onward.
* **Abilities:** Enables [abilities](https://bulbapedia.bulbagarden.net/wiki/Ability) from Gen 3 onward.
* **Physical/Special split:** Enables the [Physical/Special split](https://bulbapedia.bulbagarden.net/wiki/Damage_category) from Gen 4 onward.
* **EV gain:** Changes how [EVs](https://bulbapedia.bulbagarden.net/wiki/Effort_values) behave. You can choose "All", which allows maxing every stat, "510" which features the modern 510 EV limit, or "No" which disables their effect completely.
* **Experience gain:** Enables the [experience formula](https://bulbapedia.bulbagarden.net/wiki/Experience#Gain_formula) from Gen 5, 7 and 8, which scales experience by the ratio of the opponent's level to your level. It can also be turned off, for a challenge.
* **Affection bonus:** Enables the modern Affection system, which can do things like make your Digimon survive at 1 HP, cure themselves of status problems or evade attacks.
* **Real-time clock:** Enables the game to keep track of time even when you are not playing. Some cartridges or emulators may not support this. Disabling it will cause time to only tick when you play, and a day will last 4 hours.
* **Perfect stats:** All Digimon stats, for you and the opponent, are calculated as if they had maximum IVs. The actual IVs are still random, so color variation and Hidden Power type are not affected. Note that this has no impact on EVs in any way.
* **Traded Digimon obey:** All differences in traded Digimon go away: they always obey you, don't gain boosted experience, and can be nicknamed.
* **Digivolve in battle:** Lets your Digimon digivolve in the middle of a trainer battle.
* **Color variation:** Enables color variation [inspired by Stadium](https://bulbapedia.bulbagarden.net/wiki/List_of_alternately_colored_Pok%C3%A9mon_in_the_games#Pok.C3.A9mon_Stadium). Each Digimon gets slightly different colors. This applies to normal and shiny ones.

If you need to change these options after starting a game, press Left+B at the title screen (the screen of the running Suicune) to reset them.

### How can I change the current time?

Press Down+B at the title screen (the screen of the running Suicune) to reset the clock.

### I don't recognize this move, what is it?

It may be a **signature move**. These are existing moves with another name and animation for one Digimon, such as Agumon's Pepper Breath, which is Ember. Type, power, effect and PP are those of the regular move. The name changes when the Digimon digivolves. The [list](data/moves/signature_moves.asm) shows which move each one is.

Polished Crystal also combined some similar moves, because there is only room for 255:

* "**Fury Strikes**" = Fury Swipes + Fury Attack
* "**Healing Light**" = Morning Sun + Moonlight + Synthesis
* "**Fresh Snack**" = Softboiled + Milk Drink

### How do I digivolve my Digimon?

Most Digimon have several Digivolutions, and the first one whose conditions are met is used. Open the Digivice's Evo page to see hints, or the exact way once you have caught the result.

* **Level:** most need a level. Friendship, neglect, the time of day, Attack against Defense, or the number of battles won can change the result. Press B to cancel and wait for another one.
* **Digimentals:** use one on a matching Rookie. They are never used up. Eight come from the Johto Gyms, and T.K. and Kari give you Hope and Light on Route 37.
* **Crests:** use one on a matching Rookie, Champion or Ultimate to go straight to its Mega. They come from the Kanto Gyms and are never used up.
* **DNA Digivolution:** choose DNA in the party menu when all partners are in your party and at the right level. This uses up the partners.
* **Digicores:** let a matching Digimon gain a level while it holds the core of a holy beast. Wild holy beasts carry them.
* **Millenniummon** has a way of its own: at level 60 or higher, win a battle in which it has fainted.

The remaining Pokémon evolve as in Polished Crystal. Where that took an evolution stone, they now need the Digimental that replaced it.

### Where do I get the legendary Digimon?

* Azulongmon is in the Whirl Islands after you visit Shamouti Island and then get the Silver Wing there.
* Baihumon is in the Bell Tower after you get the Clear Bell.
* Zhuqiaomon is atop the Bell Tower after you catch Baihumon, Raikou and Entei, and then get the Rainbow Wing in the Bell Tower.
* Ebonwumon lives deep in Silver Cave.
* Huanglongmon is a DNA Digivolution of those four. There is also one in Ilex Forest; try Wonder Trading after beating the Elite Four!
* Millenniummon is in the Seafoam Islands.
* Valkyrimon is on the roof of Rock Tunnel.
* Phoenixmon is inside Cinnabar Volcano.
* Ophanimon, Seraphimon and Cherubimon can be summoned to the great cherry tree in Cherrygrove Bay. You need Lures, which you can get from battles in the old Rocket Hideout in Celadon City.

Some Pokémon are still around too: Raikou and Entei roam Johto after you awaken them, Mewtwo is in Cerulean Cave, and Mew is a secret. Look around Cinnabar Island!

### Where do I get this item?

* Exp. Share is given by Prof. Oak's aide in the gate between Azalea Town and Ilex Forest.
* Linking Cord is given by Prof. Oak's aide in Ecruteak City's west gate. Another is in the lower levels of Union Cave.
* Macho Brace is given by Prof. Oak's aide in Cliff Edge Gate, near Cianwood City.
* Lucky Egg is given by Prof. Oak's aide in Blackthorn City.
* Helix Fossil and Dome Fossil are in Mt. Moon, or may appear from breakable rocks.
* Old Amber is in Pewter City, or may appear from breakable rocks.
* King's Rock is in Slowpoke Well.
* Dragon Scale is in Mt. Mortar.
* Electirizer is in Rock Tunnel.
* Magmarizer is on Cinnabar Island.
* Digimentals and crests are listed [above](#how-do-i-digivolve-my-digimon).

### My Digimon is a different color, is it shiny?

Shiny Digimon have a star next to their name. They are rare: usually 1 in 4,096, or more often with the Shiny Charm or the Masuda method. You're probably seeing the **Color variation** option (see [What are the options at the start of a new game?](#what-are-the-options-at-the-start-of-a-new-game)).

Shiny colors are still those of the Pokémon that each Digimon replaced, so some look odd.

### Where do I get Silver/Gold Leaves?

Silver Leaves can be given to Move Tutors to learn moves. Wild Goblimon and Ogremon often hold them, and some are hidden on the ground in Ilex Forest.

Gold Leaves can be given to the Move Maniac in Cianwood City to relearn moves. Wild Lalamon and Woodmon often hold them, and some are hidden on the ground in Yellow Forest.

### Where do I get this TM/HM?

* HM02 Fly is given to you after a certain battle in Yellow Forest, at the end of Route 47+48, which become accessible after beating Michael in Cianwood City.
* HM04 Strength is given to you by the Gym Guide hiding in Cianwood City's Pokémon Center.
* HM06 Whirlpool is given to you after a battle with Lyra on Route 42, which becomes accessible after beating Ryo in Olivine City.
* TM46 Thief is given to you by Lance after completing Team Rocket's Base in Mahogany Town.

### What do blessings and photographs do?

Daily blessings in Ecruteak City and photographs in Cianwood City make your Digimon happier, just like haircuts or grooming. Using enough of them will raise your Digimon's affection, which works similarly to affection mechanics in modern generations.

### What is the Judge Machine?

The Judge Machine in Goldenrod City's PokéCom Center shows your Digimon's EVs (effort) and IVs (potential). To unlock it, breed at least one Digi-egg and then talk to the engineer working on it.

### What are the "door-shaped grooves" in the Ruins of Alph and Route 47?

Those are opened up after you catch all 28 Unown and talk to the scientist who gave you the Unown Dex.

### What is different in the faithful version?

Build it with `make faithful`. It leaves out Polished Crystal's own changes to the types and stats of the remaining Pokémon, and to some moves. Digimon have the same types, stats and abilities in both versions.

### How can I switch between the faithful and the regular version?

Both versions use the same save file. Replace your .gbc file with the other version, and give the save file the same name as the new .gbc file.
