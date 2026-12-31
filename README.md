<p align="center">
  <img src="logo.png" alt="T3KOT logo" width="136">
</p>

<h1 align="center">T3KOT</h1>

<p align="center">
  <strong>A first-person 3D platformer through fog and storms.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Godot-4.7-478CBF?style=flat-square&logo=godotengine&logoColor=white" alt="Godot 4.7">
  <img src="https://img.shields.io/badge/GDScript-355570?style=flat-square&logo=godotengine&logoColor=white" alt="GDScript">
  <img src="https://img.shields.io/badge/Windows-0078D6?style=flat-square&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/Linux-FCC624?style=flat-square&logo=linux&logoColor=black" alt="Linux">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android">
  <a href="https://github.com/wafladev/T3KOT/releases/latest"><img src="https://img.shields.io/github/v/release/wafladev/T3KOT?style=flat-square&label=release&color=4c6ef5" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/status-first%20game-8A2BE2?style=flat-square" alt="First game">
</p>

<p align="center">
  <a href="README_RU.md">Читать на русском</a>
</p>

T3KOT is my first game: a first-person 3D platformer built from scratch in Godot 4 while learning game development. Climb giant stone platforms hanging on chains, recover from missed jumps with slow-motion wall jumps, and make your way through rain, lightning and wind to the top of the tower.

## Highlights

- **PlayStation 1 look.** The game renders at half resolution with 4x4 Bayer dithering and 5-bit color quantization. Textures use nearest-neighbor filtering, and all text, including menus and credits, uses a pixel font without antialiasing.
- **Procedural sky.** Clouds drift across the sky with a single sky-shader pass and one texture fetch per pixel, with no CPU work per frame.
- **Gamepad support.** The whole game is playable on a controller: sticks move and look, A jumps, Start pauses, and the pause menu works with the stick, D-pad, A and B.
- **A big stone platform behind spawn.** A flat 32 × 40 slab with a stone texture; its size and shape (box or cylinder) can be changed in the Inspector.
- **Slow-motion wall jumps.** Touch a wall in mid-air and time slows down; press jump again in time to kick off it and recover from a bad jump. Double jump is intentionally not available.
- **A living storm.** Rain follows you up the tower, chunky pixel droplets slide down the lens and slightly refract the scene, lightning flashes twice and reveals the tower before thunder arrives, wind gusts push you in mid-air, and puddles glint on the platforms.
- **Expressive camera.** Walk bobbing, idle breathing, a springy dip on landing, body roll when strafing, and a wider field of view during fast falls.
- **Fair checkpoints.** If you fall, you respawn on the last platform you stood on.
- **Pause menu and sound.** A 3D pause menu, sound effects tied to landing strength, and a smoothed first-person controller with a touch layout for phones.
- **An ending.** A white flash, subtitles and "THE END" on the highest platform.

## Download

The latest release is **v1.4, Gamepad and Clouds Update**. Builds are available for Windows, Linux and Android.

| Platform | File | How to run |
|---|---|---|
| Windows 10/11 (x64) | [T3KOT.exe](https://github.com/wafladev/T3KOT/releases/latest/download/T3KOT.exe) | Run the executable. If SmartScreen shows a warning, choose **More info** and then **Run anyway**. |
| Linux (x86_64) | [T3KOT.x86_64](https://github.com/wafladev/T3KOT/releases/latest/download/T3KOT.x86_64) | Make it executable and run it:<br>`chmod +x T3KOT.x86_64`<br>`./T3KOT.x86_64` |
| Android (arm64) | [T3KOT.apk](https://github.com/wafladev/T3KOT/releases/latest/download/T3KOT.apk) | Open the APK on the device. Allow installation from unknown sources if prompted. |

**Upgrading from an older version?** The Android signing key changed in v1.4, so the APK does not install over v1.3 or earlier: uninstall the old version and install v1.4 fresh (saves are not transferred).

[All releases](https://github.com/wafladev/T3KOT/releases)

## Controls

| Action | PC | Mobile | Gamepad |
|---|---|---|---|
| Move | W A S D or arrow keys | Left joystick | Left stick |
| Look around | Mouse | Swipe on the right half of the screen | Right stick |
| Jump / wall-jump | Space | Jump button | A (cross) |
| Pause | Esc | Pause button | Start |

In the pause menu: left stick or D-pad to choose an item, A to confirm, B or Start to resume. Any gamepad the system recognizes should work (XInput, DualShock/DualSense, Switch Pro, etc.).

## Run from source

1. Install [Godot 4.7](https://godotengine.org/download) or newer with the Forward Plus renderer.
2. In Godot, choose **Import** and select `project.godot` in the repository folder.
3. Press **F5** to run the project. The main scene is `scenes/Main.tscn`.

Export presets for Windows, Linux and Android are included in `export_presets.cfg`. Exporting to Android also requires the Android SDK and a signing key.

## Version history

| Version | Release | Highlights |
|---|---|---|
| [v1.4](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.4) | Gamepad and Clouds Update | Gamepad support, procedural moving clouds, a big flat stone platform behind spawn with editable shape, new logo app icon, Godot boot splash disabled |
| [v1.3](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.3) | The Storm Update | PS1 rendering, rain and lens droplets, lightning and thunder, wind gusts, puddles |
| [v1.2](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.2) | Pause Menu, Sounds and Livelier Camera | 3D pause menu, impact sounds, stronger camera animation, reworked wall jumps, mobile fixes |
| [v1.0](https://github.com/wafladev/T3KOT/releases/tag/T3KOT_v1.0) | First Release | Initial Windows, Linux and Android builds |

## Built with

- **Engine:** Godot 4.7 (Forward Plus) and GDScript for gameplay, UI and procedural systems.
- **Rendering:** Godot shaders for PS1 dithering, lens droplets and screen effects.
- **Menu font:** Pixelify Sans under the SIL Open Font License 1.1.
- **Impact sounds:** Kenney Impact Sounds under CC0. All other sounds are procedurally generated.

## Project structure

```text
project.godot        Godot project settings and input map
scenes/              Main scene, player, platforms and goal platform
scripts/             Player, camera, wall jump, storm, pause menu, touch controls
resources/           Materials and the Pixelify Sans font
sounds/              Sound effects and their licenses
icon.png             Application icon
logo.png             Project logo
```

## Credits

- Sounds: [Kenney Impact Sounds](https://kenney.nl/assets/impact-sounds) (CC0); all other sounds are procedurally generated.
- Font: [Pixelify Sans](https://fonts.google.com/specimen/Pixelify+Sans) (SIL Open Font License 1.1).
- Engine: [Godot 4.7](https://godotengine.org) (MIT).
- Game, code and visuals: wafla ([wafladev](https://github.com/wafladev)).

T3KOT is my first game. Feedback and suggestions are welcome.
