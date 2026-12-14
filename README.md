# Buildrum

> **Status: abandoned, no longer maintained.**

A small 2D tile-based building game written in C++ with SDL2, a personal project I was tinkering with back in 2017 with the idea of running it on a Linux-based set-top box.

It is **abandoned and not a finished game**. It builds, runs, and has some initial foundational systems: a scrollable tile map, a touch/mouse-driven UI, a build menu for placing objects (with a build timer, progress bar and sounds), and scene management. It can be built in a container using the included `Dockerfile` (see [Building](#building)).

One cannot "win" Buildrum.

## Overview

- C++ on SDL2
- Scene management (start, loading and game scenes), with world generation on a background thread
- Event manager with separate handlers, plus an input event/observer system
- Menu/UI system (buttons, labels, grid cells, build and action menus)
- Sprite-sheet, font and audio managers
- Tile world with a minimap, weighted pathfinding and a build/timer system
- Build files for Linux, macOS and Android (`build/`)

## Assets are not included

The original game used a separate assets repository not included here. If you would like to run it, you would need to supply your own game assets, laid out like this in a `files/` directory in the **current working directory**:

```
files/
└── media/
    ├── spriteSheets/
    │   ├── castle_1.png      512x512, 16x16 grid of 32px sprites
    │   ├── castle_2.png      512x512, 16x16 grid of 32px sprites
    │   └── dpad_1.png        256x256, a single sprite
    ├── soundEffects/
    │   ├── pop_1.wav
    │   ├── punch_1.wav
    │   ├── woosh_1.wav
    │   ├── building_1.wav
    │   └── build_complete_1.wav
    ├── musicTracks/
    │   ├── music_menu.mp3     (main menu)
    │   ├── music_game_1.mp3   (game scene 1)
    │   ├── music_game_2.mp3   (game scene 2)
    │   └── music_game_3.mp3   (game scene 3)
    └── fonts/
        ├── OpenSans-Bold.ttf
        ├── OpenSans-Light.ttf
        └── Limelight.ttf
```

The expected paths and filenames are defined in:

- `src/config/constants/media/environment/EnvironmentMediaPropertiesImpl.cpp` (directories)
- `src/config/constants/media/sprites/SpriteSheetPropertiesImpl.cpp` (sheet files, grid sizes)
- `src/config/constants/media/audio/AudioContentImpl.cpp` (sound effects and music)
- `src/config/constants/media/fonts/FontProfilesImpl.cpp` (fonts)

### What each is

- **Sprite sheets:** tile, object and menu art. Sprites are addressed by cell index in a 32px grid (see `SpritePropertiesImpl.cpp`).
- **`dpad_1.png`:** the camera-move button image in the action menu.
- **Sound effects:** short sounds for building and the UI.
- **Music:** one menu track and three game scene tracks.
- **Fonts:** UI text.

## Building

Docker build:

```
git clone https://github.com/johncreecy/buildrum.git
cd buildrum
docker build -t buildrum .
```

Stage your assets in a `files/` directory (see above) and run from the directory that contains it:

```
./Buildrum.bin
```

The macOS Makefile is in `build/mac_osx/` and the Android build scripts are in `build/android_build_container/`. Both were last used in 2017 and are likely out of date.

## Controls

- **Mouse or touch:** click or tap the on-screen Move and Build buttons to switch between camera movement and build mode, and click or tap the map to build.
- **Touch only** (the Android build): in move mode, drag to scroll the map with momentum, and pinch to zoom.
- **Keyboard:** arrow keys scroll the map, and `1` / `2` zoom in and out (see `src/input/InputEventManager.cpp`).

## License

MIT, see [LICENSE](LICENSE).
