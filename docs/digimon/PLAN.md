# Digimon Crystal: plan

The roster comes from `Digidex.xlsx`. [`roster.csv`](roster.csv) holds each Digimon's slot, types, stage, stats and abilities. Its `status` and `notes` columns date from the import and don't show progress.

## Where things stand

As of January 2, 2027 (#68). `python3 tools/digimon/validate.py` reports 190 of 190 Digimon in place, 443 evolutions, 165 signature moves and 0 problems.

| Part | State |
|---|---|
| Species: names, types, stats, abilities, learnsets, Digivice entries | Done for all 190 |
| Evolutions, including DNA Digivolution, Digimentals, crests and Digicores | Done |
| Wild encounters | Done, and every Digimon can be obtained |
| Signature moves | Done, except the five `???` Digimon |
| Gym Leaders: teams, dialogue and rewards | Done in Johto and Kanto |
| Digivice, D-Terminal, mail and Digi-egg | Done |
| Narrow font | Done in message boxes and most menus |
| Front sprites | 182 of 190; the other 8 show a `?` |
| Back sprites | 2 drawn (Koromon, Agumon); the rest are cropped fronts or a `?` |
| Shiny colors | Still those of the old Pokémon. The sheet has art for 14, not imported |
| Menu icons, footprints and cries | Still those of the old Pokémon |
| Other trainers, gifts and trades | Still on automatic swaps and stand-ins |
| Leftover Pokémon | 99 species, still met in the wild and used by trainers |

## Still to do

### World and balance

1. **Trainers.** Replace the stand-ins in `data/trainers` and the Battle Tower with deliberate teams. About 230 of the 1,860 Digimon in `data/trainers/parties.asm` are below the lowest wild level of their stage, such as a level 10 Garurumon. This includes the rival.
2. **Gym themes.** Gym trainers and dialogue that still fit the old leaders, such as the Ecruteak trainer who only uses Ghost types.
3. **Gifts and trades.** Place these deliberately too. The Kanto starter gifts are Nyokomon, Guilmon and Garurumon at level 10. Garurumon is a Champion, so replace it, for example with Betamon.
4. **Species-specific events.** Decide what happens to the ones made for a Pokémon: the Magikarp size contest (now for Swimmon), the Shuckle gift (now Shakkoumon, which is a fusion) and the roaming beasts. The GS Ball event in Ilex Forest also gives a level 30 Huanglongmon, though it should only come from DNA Digivolution.
5. **Playtest.** Play from the start to the first Gym, then through the Gym battles, whose difficulty is untested.

### Moves

6. **A `???` move**, in the place of one that is hardly used, and then the signatures of the five `???` Digimon. Their names are in [`signature-moves.md`](signature-moves.md).

### Art and sound

7. **Eight front sprites:** Mushroommon, Kunemon, Chuumon, Gizamon, Waspmon, Datamon, WarPorymon and Aquilamon (#20). These need art from you.
8. **Menu icons.** The most visible gap, because the party and boxes still show the old Pokémon.
9. **Gym Leader sprites and portraits**, also on the Trainer Card. No white pixel inside a badge may sit over a colored part of a portrait, because white is transparent there.
10. **Back sprites.** Cropped fronts stay until real art exists.
11. **Shinies.** Import the 14 supplied and derive the rest by palette shift.
12. **Footprints and cries.**

### Text and bugs

13. **Narrow font** in the remaining places: the HP boxes in battle, what is still wide in the D-Terminal and Digivice, and the Hall of Fame, link, trade and naming screens.
14. **The name.** The game is called Digimon Crystal, but the title screen says "Digimon Polished Crystal", and the ROM is still named `polishedcrystal`.
15. **Garbled stat labels** when digivolving by Rare Candy with three or more party members (#63).

## Still open

Both have defaults.

1. **Leftover Pokémon.** *Default: leave them in place and decide later.*
2. **Another Water In-Training Digimon.** One might be needed. Bukamon is the only one, so it has seven evolutions, the most in the game (nothing else has more than five), and their conditions overlap. Crabmon, Swimmon, Coralmon, Otamamon and Gomamon evolve from nothing else. *Default: keep all seven on Bukamon until there is a second one to share them.*

## Decided

- **Evolutions follow [`evolutions.txt`](evolutions.txt).** After changing it, run `tools/digimon/evolutions.py apply` to copy it into the game.
  - Most Digimon get at least two evolutions.
  - **DNA Digivolution** is a party menu option that shows when both partners are in the party and at the level. It asks first and uses up the partner. The result keeps the leader's nature, nickname, shininess, moves and item, the higher level and the better of each IV. The partner's item goes to the bag. Fusion is the only way to get its results. Splitting waits until de-digivolution comes up.
  - Other methods: level, Digimentals (the old evolution stones), friendship, neglect, time of day, Attack against Defense, and battles won (only battles the Digimon took part in).
  - Moon=Millenniummon comes from a Millenniummon (level 60 or higher) that is still fainted when you win. It wakes up with full HP. It evolves into ZeedMilleniummon by level. Those two are never met or given: evolving is the only way. Millenniummon itself can also be met once, on Seafoam Islands B4F.
  - The **holy beasts** evolve from a Digimon that gains a level while holding the right Digicore. Only a wild holy beast carries one, a core can't be stolen or swapped away in battle, and evolving does not use it up. **Huanglongmon** is a DNA Digivolution of all four at level 55, and any of them can lead. **Kimeramon** works the same way, from Devimon, Greymon, Garurumon and Kabuterimon at level 40.
  - **Aquilamon** is number 189 in Kangaskhan's slot (Flying/Fighting, Champion, from Hawkmon by level). It shows the `?` placeholder until it has a front sprite.
  - **Rapidmon Armor** is number 190 in Lickilicky's slot (Steel/Electric, Mega, from Terriermon with the Digimental of Fate). It is a different Digimon from the green Rapidmon, but shares its design, so it uses the same sprite in gold and red.
- **Stats follow the stage**, within about 20 points: Fresh 200, In-Training 260, Rookie 330, Champion 430, Ultimate 510, Mega 590, Ultra 670. `roster.csv` has the values, and `tools/digimon/species.py` copies them into the game.
- **Regional and cosmetic forms share the Digimon's data and art**, so no old Pokémon shows up under a Digimon name.
- **Slots follow the sheet.** Four shipped Digimon move: Wormmon to Metapod, Punimon to Ivysaur, Tsunomon to Sentret, Infermon to Voltorb.
- **A slot is storage, not always a swap.** Digimon lines widen as they evolve, so late-dex space ran out and some Ultimates and Megas sit in early slots. 39 are marked `slot-only` in the roster: Ultimate or later in a slot whose Pokémon had under 450 base stats. They take the index only. Old stats, evolutions, encounters, trainers and gifts do not carry over.
- **Wild encounters fit the stage to the level.** Each location keeps its levels, rates and leftover Pokémon. A Digimon that did not fit was swapped for one from its own evolution tree that does: In-Training at level 2–20, Rookie 5–40, Champion 20–68, Ultimate from 40, Mega from 62 and only in rare slots. Surfing and fishing find Water Digimon. Fusions, Golden Armors and the Millenniummon line are never wild, and Ebonwumon only lives deep in Silver Cave. `tools/digimon/encounters.py` holds the rules and lists where each Digimon lives; `validate.py` enforces them and checks that every Digimon can be obtained.
- **Trainers and gifts still use stand-ins.** References to a `slot-only` Pokémon there use the roster's `stand_in`: an In-Training, Rookie or Champion chosen by type and strength. These are temporary.
- **Gym Leaders are the chosen children.** Constants, labels, event flags, sprites and portraits keep their old names.
  - Johto is done. Each Gym rewards a Digimental with its TM: Yolei (Violet, Love), Cody (Azalea, Knowledge), Catherine (Goldenrod, Sincerity), Ken (Ecruteak, Courage), Michael (Cianwood, Reliability), Ryo (Olivine, Friendship), Willis (Mahogany, Fate), Davis (Blackthorn, Miracles). T.K. and Kari give Hope and Light on Route 37.
  - Digimentals are key items (`KEYITEMEFFECT_DIGIMENTAL`): reusable, at any level, and each has only that one source. `EVOLVE_ITEM` takes a key item. Saves from before this (version 11) do not load.
  - Kanto's Gyms reward crests instead of badges: reusable key items that warp the matching Rookie, Champion or Ultimate straight to its Mega at any level (`crest` routes in evolutions.txt). The badge flags remain and still count wins, and the Trainer Card shows the Digimentals and crests in place of the badges. The leaders are done: Izzy (Vermilion, Knowledge), Kari (Saffron, Light), Joe (Cerulean, Reliability), Mimi (Celadon, Sincerity), T.K. (Fuchsia, Hope), Sora (Pewter, Love), Matt (Seafoam, Friendship), Tai (Viridian, Courage). Blue is still Prof.Oak's grandson and a former Champion in dialogue, but no longer runs a Gym. Still to do: sprites, portraits, and themes for the Gyms and their trainers.
- **Nyaromon takes Weedle.**
- **Gargomon is a Champion**, between Terriermon and Rapidmon.
- **`???` is a real type** for Kimeramon, the three Millenniummon and Eater: neutral both ways, with no resistances, weaknesses or immunities. Use the existing `UNKNOWN_T`, which already has a name, icon and colours. It has no entries in either type chart, and missing entries count as neutral.
- **Signature moves are existing moves with another name and animation.** All 255 move numbers are taken, so `data/moves/signature_moves.asm` gives a move its own name and animation when a certain Digimon uses it, such as Pepper Breath for Agumon's Ember. Pick a move that the Digimon has before it digivolves further. Power, type, effect and PP stay those of the move, and TMs and shops keep its regular name. Names are those of the English dub, up to 18 letters. The decisions behind them are in `docs/digimon/signature-moves.md`. The animations are in `data/moves/signature_animations.asm`, and a move without one of its own can use that of any other move. Only the five `???` Digimon still need theirs. `validate.py` checks that each Digimon learns its move in time.
- **`???` Digimon come last.** They go without a same-type attack until the other signature moves are done. They need a new move, in the place of one that is hardly used.
- **The Digivice replaces the Pokédex and the D-Terminal replaces the Pokégear.** Names and dialogue are done. Internal names such as `ENGINE_POKEDEX` stay, as does the staff credit for Pokédex text. The Digivice's list has its own colors and icon, and shows the stage of each caught Digimon from `data/pokemon/stages.asm`. Its Evo page lists what a caught Digimon can turn into: `???` and a hint at first, the name and picture once seen, and the exact way once caught. The texts are in `data/pokedex_evo.asm`. The D-Terminal looks like a pale blue LCD, with text tabs and narrow text, and the town map shares its colors: `engine/pokegear/screen.asm` draws it, and `gfx/pokegear/pokegear.pal` has the colors. Its logo is on the Clock and Mail tabs and on the sign for new mail. Phone calls are mail: trainers leave mail that waits in the Mail tab (`wUnreadMail`) until it is read, and reading it runs their caller script, so rematches, gifts and swarms start then. Mail for the story opens at once. Code and file names still say phone and call. Anyone who used to phone in dialogue writes instead.

## Tools

Run these from the repository's root. They are in `tools/digimon/`.

| Script | What it does |
|---|---|
| `validate.py` | Checks the game against the roster, evolution list, encounter rules and signature moves |
| `evolutions.py` | Checks the evolution list; `apply` copies it into the game |
| `encounters.py` | Lists where each Digimon is wild |
| `species.py` | Copies types, stats, rewards and abilities from the roster |
| `sprites.py` | Imports art from `Digidex.xlsx` |
| `forms.py` | Gives every form the art and data of its plain form |
| `text_width.py`, `rewrap.py` | Check that text fits, and rewrap dialogue |
| `smoke.py`, `text_smoke.py` | Play battles and menus in an emulator (need PyBoy) |
| `rename.py` | The original renaming of species; not needed again |

## Pull requests

One concern per pull request, each buildable and titled with gitmoji. The standard, faithful and VC versions must build without warnings, and `validate.py` must report no problems. [`CLAUDE.md`](../../CLAUDE.md) says how to show visible changes.

Changes to the save layout raise `SAVE_VERSION`, now 13. Older saves then stop loading, so say so in the pull request.
