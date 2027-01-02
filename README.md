# Polished Digi-Crystal

A Digimon version of [Pokémon Polished Crystal](https://github.com/Rangi42/polishedcrystal), for the Game Boy Color. It keeps Polished Crystal's Johto, Kanto and modern mechanics, and adds 190 Digimon with their own evolutions, moves and Gym Leaders.

It is **a work in progress**. The game builds, but some art is missing and it hasn't been played from start to finish. See [what's left](#whats-left).

![ExVeemon and Stingmon DNA Digivolve into Paildramon](https://raw.githubusercontent.com/robhannan/polished-digi-crystal/e90b55fe46be07365ad2f721d3f7b113ba30a4b7/docs/digimon/pr/dna_pair.gif)

## Features

- **190 Digimon**, from Fresh to Ultra, each with its own types, stats, abilities, learnset and Digivice entry.
- **Branching Digivolution.** The result can depend on level, friendship, neglect, time of day, stats or battles won.
- **DNA Digivolution** fuses partners in your party, such as ExVeemon and Stingmon into Paildramon.
- **Digimentals and crests** are reusable rewards, mostly from Gyms. Crests warp a partner straight to its Mega.
- **The chosen children lead the Gyms**, from Yolei in Violet City to Tai in Viridian City.
- **165 signature moves**, such as Agumon's Pepper Breath, with names from the English dub.
- **The Digivice** replaces the Pokédex, and shows what each Digimon can turn into.
- **The D-Terminal** replaces the Pokégear. Trainers send mail instead of calling.
- **Wild Digimon fit their stage**, so you won't meet a Mega on an early route.
- **A narrow font** in dialogue and most menus, so long names fit.

Everything else comes from Polished Crystal, such as the Physical/Special split, Natures, unlimited TMs and Running Shoes. Its [feature list](FEATURES.md), [FAQ](FAQ.md) and [changelog](CHANGELOG.md) are still here. They describe the original game, so species, evolutions, Gyms and encounters differ.

## Play

There is no release to download yet, so build the ROM yourself:

1. Install the tools listed in the [install guide](INSTALL.md), including RGBDS 1.0.5.
2. Run:

   ```bash
   git clone https://github.com/robhannan/polished-digi-crystal.git
   cd polished-digi-crystal
   make
   ```

3. Open `polishedcrystal-3.3.0.gbc` in an emulator.

**Start a new save.** Saves from Polished Crystal don't work, and updates to this game can also stop older saves from loading.

## Screenshots

![Agumon, Gabumon and their Digivolutions use their signature moves](https://raw.githubusercontent.com/robhannan/polished-digi-crystal/f2f874a9be4d681a3b70f53a5026763551f532c7/docs/digimon/pr/signature_moves.gif)

![Mail from Joey arrives and is read in the D-Terminal](https://raw.githubusercontent.com/robhannan/polished-digi-crystal/b11a84ed9d285777143a2e2ccf11c93b475dfbd5/docs/digimon/pr/mail.gif)

## What's left

- Front sprites for eight Digimon, which show a `?` for now, and back sprites for nearly all of them.
- Menu icons, cries and shiny colors, which are still those of the old Pokémon.
- Sprites and portraits for the new Gym Leaders.
- Better teams for the other trainers.
- A `???`-type move, and signature moves for the five Digimon of that type.
- 99 Pokémon still appear alongside the Digimon.

The [plan](docs/digimon/PLAN.md) has the details and the decisions so far. The [evolution list](docs/digimon/evolutions.txt) shows how every Digimon digivolves (spoilers).

## Credits

Built on [Polished Crystal](https://github.com/Rangi42/polishedcrystal) by Rangi42 and contributors, which is based on [the Pokémon Crystal disassembly](https://github.com/pret/pokecrystal) by pret. See [CREDITS.md](CREDITS.md) for everyone whose work is in the original.

This is an unofficial fan project, not affiliated with the owners of Pokémon or Digimon.
