![Alpine Works, a construction map for Dirt Town](images/banniere.jpg)

# Alpine Works

**A large construction map set in the Alps for [Dirt Town](https://store.steampowered.com/app/5275590/), with its own machines, buildings and jobs.** Made by L3IRBAG.

🇫🇷 [Lire en français](README.md) · [Machines](docs/machines.md) · [Keys](docs/touches.md) · [Jobs](docs/missions.md) · [What's new](NOUVEAUTES.md)

<p align="center"><img src="images/carte.jpg" alt="Alpine Works from above: dam, village, quarry, industrial area" width="560"></p>

## Install

**You need** Dirt Town on Steam (Windows), version **0.2.0 (d92831bb5c11)**, **staging5** branch (Steam: right-click Dirt Town, Properties, Betas), 16 GB of RAM and 4 GB of free disk space. Run the game once, then close it.

### Automatic

1. Download [`AlpineWorks_Installateur.zip`](https://github.com/L3irbag/alpine-works/releases/latest/download/AlpineWorks_Installateur.zip) and **extract the whole zip**.
2. Double-click **INSTALLER**. It finds your game, downloads the pack (about 500 MB), checks it and puts everything in the right place. It speaks English when Windows is not in French.
3. Run it again to **update**. **DESINSTALLER** removes everything and puts your previous files back. Your saves stay.

Windows may show a warning because the installer is not signed: click **More info**, then **Run anyway**. You can read its code in [`installateur`](installateur).

### By hand

1. Get the pack from [Nexus Mods](https://www.nexusmods.com/dirttown/mods/806) or the [latest release](https://github.com/L3irbag/alpine-works/releases/latest) and extract it.
2. Copy everything **inside** `1_DOSSIER_DU_JEU` next to `dirttown.exe` (Steam: right-click Dirt Town, Manage, Browse local files).
3. Copy everything **inside** `2_DOSSIER_APPDATA` into `%APPDATA%\Dirt Town\`, in the folder named with a number.
4. Start the game: the menu says **Mod Loader active**. Start a **new game** on Alpine Works.

If you had a beta, first delete `mods\Scripts_Map.zip` and `mods\.unpacked` in the game folder, and the `mods\agriculture_…` folders in the one named with a number.

## First steps

You start at the depot with $100,000. `X` does what is in front of you (hold it for every choice), `P` opens every window, `F7` settings, `F8` fly, `Esc` map and jobs. The mods speak English when the game is not in French. [Every key, machine by machine](docs/touches.md).

## What you can do

| Trade | In short |
|---|---|
| **Roads** | mill the old asphalt, grade and compact the base, pour kerbs, spray the tack coat, pave, then roll while it is above 110 °C |
| **Concrete** | fill the mixer under the plant, pour with `N`, set forms, break it with the hammer |
| **Quarry** | fixed plant and weighbridge, or a mobile crusher, screen and stacker line you set up anywhere |
| **Building** | `P` then `H`: pick a plan, level the ground, order parts, lift them into their hologram, `X` to fix. Wind turbine, chalet, farm shed, shelter, mast, pylon |
| **Farming** | plough, sow wheat or corn, harvest, mill the wheat, deliver the flour; grow apples and press them |
| **Timber** | `X` fells and cuts trees; logs stack by themselves on the log trailer |
| **Steel** | tip iron ore in the pit, order beams, coils, sheets or rebar, deliver them |
| **Snow** | nine weathers, drifts, real plowing and salt (`P` then `S`) |
| **Village** | sweep, clean drains, collect waste, change lamps, mow verges, paint roads, lay cones |
| **Recovery** | a real winch, three recovery trucks, 3D straps and chains |

Machines wear out: `P` then `E` opens the log, and the yellow bay at the garage repairs them.

## Troubleshooting

| What you see | What to do |
|---|---|
| No "Mod Loader active" in the menu | `version.dll` is not next to `dirttown.exe`, or your antivirus removed it |
| Alpine Works is not in the map list | the map must be in the folder named **with a number**, not in the game folder |
| The map is refused | check the staging5 branch, and `extended luau = true` in `mod_configs\mod_loader.ini` |
| `X`, `P` and `F7` do nothing | script folders are missing in the game's `mods`, or the game is another version |
| "Building mod pictures" | let it finish, it only happens once |
| It stopped after a game update | the pack is made for one game version: wait for the next one |
| Stutters | keep the game window in front; try High instead of Ultra |

**Known issues:** a few trees fall on loading, the frame rate drops in winter, multiplayer was never tested, and many machines are brand new.

**Bugs and ideas:** run **SIGNALER_UN_BUG** (it zips the game logs without your name or Steam number), then [open an issue](https://github.com/L3irbag/alpine-works/issues/new/choose).

## Rights

Map, buildings, vehicles and scripts © 2026 L3IRBAG, all rights reserved. Do not re-upload, whole or in parts, without written permission. The mods' source code is not published; the installer's is in [`installateur`](installateur). The pack includes the [Dirt Town Mod Loader](https://github.com/veilednet/DirtTownModLoader) 4.1.7 by veilednet and Dear ImGui (both MIT). Brand names belong to their owners, who are not affiliated with this project. Fan-made, not affiliated with the makers of Dirt Town.
