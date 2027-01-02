# Plan: remaining Digimon

Source: `Digidex.xlsx`. Every row is captured in [`roster.csv`](roster.csv), which is the working list for this plan.

## Where things stand

| | Count |
|---|---|
| Digimon | 190 (188 in the sheet, plus Aquilamon and Rapidmon Armor) |
| Already in the right slot | 16 |
| In the game, but in a different slot from the sheet | 4 |
| Still to add | 168 |
| Sheet rows with no Digimon assigned | 62 |
| Species Polished has that the sheet does not list | 38 (excluding Weedle and Egg) |

- **Front art:** the sheet has 181 of 188. Missing: Mushroommon, Kunemon, Chuumon, Gizamon, Waspmon, Datamon, WarPorymon. Nine sprites use more than 4 colours and need reducing.
- **Back art:** 2 (Koromon, Agumon). **Shiny art:** 14.
- **ROM space:** about 82 KB free. The new single-frame fronts are smaller than the animated ones they replace, so space is not expected to be a constraint.
- **Not in the sheet:** evolutions, stats, moves, abilities, Pokédex text, cries, icons. These have to be designed.

## Decided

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
- **Signature moves are existing moves with another name and animation.** All 255 move numbers are taken, so `data/moves/signature_moves.asm` gives a move its own name and animation when a certain Digimon uses it, such as Pepper Breath for Agumon's Ember. Pick a move that the Digimon has before it digivolves further. Power, type, effect and PP stay those of the move, and TMs and shops keep its regular name. Names are those of the English dub, up to 18 letters. The plan for the rest is in `docs/digimon/signature-moves.md`. The animations are in `data/moves/signature_animations.asm`, and a move without one of its own can use that of any other move. The partners of *Digimon Adventure*, *Adventure 02* and *Tamers* are done, and so are the villains; the rest of the roster follows. `validate.py` checks that each Digimon learns its move in time.
- **`???` Digimon come last.** They go without a same-type attack until the other signature moves are done. They need a new move, in the place of one that is hardly used.
- **The Digivice replaces the Pokédex and the D-Terminal replaces the Pokégear.** Names and dialogue are done. Internal names such as `ENGINE_POKEDEX` stay, as does the staff credit for Pokédex text. The Digivice's list has its own colors and icon, and shows the stage of each caught Digimon from `data/pokemon/stages.asm`. Its Evo page lists what a caught Digimon can turn into: `???` and a hint at first, the name and picture once seen, and the exact way once caught. The texts are in `data/pokedex_evo.asm`. The D-Terminal looks like a pale blue LCD, with text tabs and narrow text, and the town map shares its colors: `engine/pokegear/screen.asm` draws it, and `gfx/pokegear/pokegear.pal` has the colors. Its logo is on the Clock and Mail tabs and on the sign for new mail. Phone calls are mail: trainers leave mail that waits in the Mail tab (`wUnreadMail`) until it is read, and reading it runs their caller script, so rematches, gifts and swarms start then. Mail for the story opens at once. Code and file names still say phone and call. Anyone who used to phone in dialogue writes instead.

## Still open

The evolution list is approved. The others have defaults.

1. **Evolution list (approved).** It is `evolutions.txt`. After changing it, run `tools/digimon/evolutions.py apply` to copy it into the game. Decided so far:
   - Most Digimon get at least two evolutions.
   - **DNA Digivolution** is a party menu option that shows when both partners are in the party and at the level. It asks first and uses up the partner. The result keeps the leader's nature, nickname, shininess, moves and item, the higher level and the better of each IV. The partner's item goes to the bag. Fusion is the only way to get its results. Splitting waits until de-digivolution comes up.
   - Other methods: level, Digimentals (the old evolution stones), friendship, neglect, time of day, Attack against Defense, and battles won (only battles the Digimon took part in).
   - Moon=Millenniummon comes from a Millenniummon (level 60 or higher) that is still fainted when you win. It wakes up with full HP. It evolves into ZeedMilleniummon by level. Those two are never met or given: evolving is the only way. Millenniummon itself can also be met once, on Seafoam Islands B4F.
   - The **holy beasts** evolve from a Digimon that gains a level while holding the right Digicore. Only a wild holy beast carries one, a core can't be stolen or swapped away in battle, and evolving does not use it up. **Huanglongmon** is a DNA Digivolution of all four at level 55, and any of them can lead. **Kimeramon** works the same way, from Devimon, Greymon, Garurumon and Kabuterimon at level 40.
   - **Aquilamon** is number 189 in Kangaskhan's slot (Flying/Fighting, Champion, from Hawkmon by level). It shows the `?` placeholder until it has a front sprite.
   - **Rapidmon Armor** is number 190 in Lickilicky's slot (Steel/Electric, Mega, from Terriermon with the Digimental of Fate). It is a different Digimon from the green Rapidmon, but shares its design, so it uses the same sprite in gold and red.
2. **Stage as a power level.** Slots carry unsuitable stats: Mega slots range from 250 to 680 BST. *Default: new stats per stage* (Fresh 200, In-Training 260, Rookie 330, Champion 430, Ultimate 510, Mega 590, Ultra 670; roughly ±20).
3. **Unassigned Pokémon.** *Default: leave them in place and decide later.*
4. **Regional forms.** At least 35 target slots also have an alternate form (Alolan, Galarian, cosmetic Magikarp and so on). *Default: stop them appearing and give them the Digimon's data and art, so no old Pokémon shows up under a Digimon name.*
5. **Shipped types.** The sheet makes Demiveemon and Veemon pure Dragon; the game has Normal/Dragon and Fairy/Flying. *Default: apply the sheet to all shipped Digimon.*
6. **Another Water In-Training Digimon.** One might be needed. Bukamon is the only one, so it has seven evolutions, the most in the game (nothing else has more than five), and their conditions overlap. Crabmon, Swimmon, Coralmon, Otamamon and Gomamon evolve from nothing else. *Default: keep all seven on Bukamon until there is a second one to share them.*

## Waves

The orchestrator owns shared files, merges and gates. Workers only edit files listed for them, each in its own worktree.

### Wave 0: tooling (orchestrator, sequential)
- Freeze `roster.csv`. Extend it with stats, abilities and moves as they are decided.
- Add scripts under `tools/digimon/`:
  - `rename`: applies every rename **simultaneously**. Slots shuffle (Caterpie becomes Minomon while Metapod becomes Wormmon), so one-at-a-time replacement corrupts data. It must match whole names: `Mew`/`Meowth`, `Pidgeot`/`Pidgeotto`, `Kabuto`/`Kabutops`, `Porygon`/`Porygon2`, `Natu`/`nature`, Slowpoke Well.
  - `sprites`: sheet art to 4-shade PNG, palettes and a 48x48 placeholder back.
  - `validate`: roster against constants, 10-character names, 18-character text lines, evolutions, egg parents and Wonder Trade levels against the evolution list, leftover species names.
  - `smoke`: emulator run covering every front and back, a battle per species and every evolution link.
- **Gate:** the validator passes on the current game, and re-running `sprites` reproduces shipped art.

### Wave 1: identity pass (orchestrator, sequential)
All renames, including the four moves, go in one mechanical change because it touches nearly every shared table. Evolutions, forms and art follow as separate changes.
- Every table indexed by species, plus labels, folders, scripts and dialogue. Internal names that only contain a species name (cries, event flags, sprites, map labels) stay, and so do the place names Slowpoke Well and Diglett's Cave.
- Import 181 fronts and update the four shipped sprites the sheet has redrawn (Poromon, Tsumemon, Bukamon, Raidramon). The seven without art get a clear placeholder.
- In wild, trainer, map and event data, `slot-only` references get the `stand_in` instead of the new occupant.
- Inherited Pokémon evolutions out of converted slots are switched off until wave 3. Evolutions already shipped keep working.
- Rename first and change behaviour later, so this commit can be checked by reversing the map and diffing.
- **Gate:** standard, faithful and VC builds with no warnings; all sprites checked in the emulator.

### Wave 2: species data (4 workers, parallel)
Split by line, so each evolution family has one owner. Each worker edits only `base_stats/<species>.asm` for its families and returns its learnsets and Pokédex entries as fragments. The orchestrator merges those into the shared files.

| Worker | Lines |
|---|---|
| A | Agumon, Gabumon, Guilmon, Veemon, Wormmon |
| B | Biyomon, Tentomon, Kunemon, Fanbeemon, Hawkmon, Patamon, Salamon, Kudamon |
| C | Palmon and all plant lines, Gomamon and all water lines, Armadillomon, Gotsumon |
| D | Terriermon, Lopmon, Keramon, Impmon, Demidevimon, Hagurumon, Chuumon, remaining singles, legendaries |

- Growth rates, egg parents and egg moves depend on the tree, so they are set in wave 3.
- `???`: set it on the five species and make it selectable in the Pokédex type search, which currently leaves it out.
- **Gate:** types match the sheet and stats fit the stage band. In the emulator, every type hits a `???` Digimon for neutral damage. Check the reverse with a temporary test move that is not committed.

### Wave 3: evolutions (orchestrator, sequential)
- Replace `evos_attacks` links, growth rates, egg parents, egg moves, evolution moves, Wonder Trade levels, Elm's advice and Pokédex family order.
- Shared targets need one breeding parent. For example, Togemon can come from Palmon or Lalamon; the egg follows the high-confidence link.
- Settle Pokémon links that cross the boundary. 25 lead out of converted slots (such as Magikarp to Gyarados and Chansey to Blissey) and 5 lead in (such as Dragonair to Dragonite, which becomes Kimeramon). *Default: remove the outgoing links, keep the leftover Pokémon catchable in the wild, and make the five targets reachable from their Digimon line or an event.*
- **Gate:** the emulator exercises every link; every Digimon is obtainable.

### Wave 4: world and balance (3 workers, parallel, after every Digimon is in)

| Worker | Owns |
|---|---|
| E | `data/wild`, grottoes, Bug Contest, roaming and static encounters |
| F | `data/trainers`, Battle Tower, rival and gym teams |
| G | `maps`, phone and radio text, gifts, in-game trades, fossils |

- Replace all `stand_in` references with deliberate placements, and place the Digimon that are not obtainable yet.
- Keep each location's levels and swap the species for one of a suitable stage.
- Species-specific engine behaviour needs a decision each: Farfetch'd, Cubone, Chansey and Pikachu held items; Shuckle's berry and gift; Magikarp's size contest; the roaming beasts.
- Kanto starter gifts become Nyokomon, Guilmon and Garurumon. Garurumon is a Champion, so replace it, for example with Betamon.
- **Gate:** no stage outside its level band; every map script still builds; a scripted run from the start to the first gym.

### Wave 5: presentation (parallel by asset type)
- Backs: 186 placeholders at the start; cropped fronts until real art exists.
- Shinies: use the 14 supplied; derive the rest by palette shift and mark them as placeholders.
- Menu icons, footprints, cries and Pokédex text. Icons are the most visible gap, because party and box screens still show the old Pokémon.
- The seven missing fronts need art from you.

## Pull requests

One concern per pull request, each buildable and titled with gitmoji.

A pull request with visible changes shows one or two pictures of them in its description, preferably GIFs recorded in the emulator. To host them, commit them on the branch, link to them by that commit (`raw.githubusercontent.com/.../<commit>/...`), and remove them in the next commit, so a squash merge keeps them out of `main`.

Waves 0 and 1 are a stack, each based on the one before:

1. 📝 plan and roster
2. 🔧 tools
3. 🚚 species renames
4. ➖ switch off inherited evolutions
5. ♻️ regional and cosmetic forms share the Digimon's art and data
6. 🍱 front art
7. 🍱 placeholder backs

Start a new save after the renames: species change slots, so Digimon in old saves would turn into different ones.

## Main risks

| Risk | Handling |
|---|---|
| Rename collisions | Simultaneous whole-name mapping, checked by reversing it |
| Levels lost on evolving, as nearly happened with Veemon | Evolving adjusts experience to keep the level |
| Eggs hatching into the wrong line | Validator checks egg parents against the tree |
| Workers conflicting in shared tables | Only the orchestrator edits them |
| Half-converted game between waves | Shipped evolutions keep working and stand-ins cover encounters while wave 3 waits; no release before wave 4 |
