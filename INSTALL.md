# Install Guide

Digimon Polished Crystal has no release to download yet, so you need to build the ROM from the source code. First install the tools for your operating system, then build the game.

Operating Systems:
- [Windows 10 or newer](#windows-10-or-newer)
- [Windows 8 or older](#windows-8-or-older)
- [Linux](#linux)
- [MacOS](#macos)

## Windows 10 or newer

Download and install [**Windows Subsystem for Linux**](https://learn.microsoft.com/en-us/windows/wsl/install). Then open the **WSL terminal**.

Update WSL's software before continuing. For example, if you chose Debian, Ubuntu, or another distribution that uses `apt` as its package manager, then enter this command:

```bash
sudo apt update && apt upgrade
```

Then, follow [the instructions for **Linux**](#linux) below for whatever distribution you installed for WSL.

## Windows 8 or older

WSL was only introduced in Windows 10, so to build on Windows 8 or older, install [**Cygwin**](http://cygwin.com/install.html) with the default settings.

In the installer, select the following packages: `git`, `make`, and `gcc-core`.

In the **Cygwin terminal**:

```bash
git clone https://github.com/robhannan/polished-digi-crystal.git
cd polished-digi-crystal
mkdir rgbds
```

Then download [**rgbds 1.0.5**](https://rgbds.gbdev.io/). Extract the archive and put all the .exe and .dll files in polished-digi-crystal/rgbds.

Now you're ready to [build **Digimon Polished Crystal**](#build-digimon-polished-crystal).

## Linux

Regardless of your choice of Linux distribution, the goal here is to install the following software:

- `make`
- `gcc` and `g++` (or `clang` and `clang++`)
- `git`
- `rgbds`

To do so, open **Terminal** and enter the following commands, depending on which distro you're using.

### Debian or Ubuntu

To install the software required for **Digimon Polished Crystal**:

```bash
sudo apt install make gcc g++ git
```

Then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install/linux) to install **rgbds 1.0.5**.

### OpenSUSE

To install the software required for **Digimon Polished Crystal**:

```bash
sudo zypper install make gcc g++ git
```

Then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install/linux) to install **rgbds 1.0.5**.

### Arch Linux

To install the software required for **Digimon Polished Crystal**:

```bash
sudo pacman -S make gcc g++ git rgbds
```

### Termux

To install the software required for **Digimon Polished Crystal**:

```bash
pkg install make clang git sed rgbds
```

### Other distros

If your distro is not listed here, try to find the required software below in its repositories:

- `make`
- `gcc` and `g++` (or `clang` and `clang++`)
- `git`
- `rgbds`

If `rgbds` is not available, you'll need to follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#building-from-source) to build **rgbds 1.0.5** from source.

Now you're ready to [build **Digimon Polished Crystal**](#build-digimon-polished-crystal).

## macOS

Install [**Homebrew**](https://brew.sh/). Follow the official instructions.	

In **Terminal**, run:

```bash
brew install coreutils
xcode-select --install

brew install rgbds
```

Now you're ready to [build **Digimon Polished Crystal**](#build-digimon-polished-crystal).

## Build Digimon Polished Crystal

Open your **Terminal** and enter the following commands.
To download the source files:

```bash
git clone https://github.com/robhannan/polished-digi-crystal.git  
cd polished-digi-crystal  
```

To build the game:

```bash
make
```

This makes `polishedcrystal-0.0.1.gbc`, which still has the name of the game it is based on. Open it in an emulator.

To build other versions:

```bash
make [faithful] [hgss|monochrome|noir] [debug]
```

For example, to build a monochrome faithful version:

```bash
make faithful monochrome
```
