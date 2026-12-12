# Aquarium

An interactive aquarium game for kids. Offline, 2D, built with [Godot 4](https://godotengine.org/).

## Tech stack

- **Engine:** Godot 4 (Mobile renderer)
- **Language:** GDScript
- **Target:** Android (offline, self-contained APK/AAB)

## Project layout

```text
aquarium/
├── project.godot        # Godot project config
├── icon.svg             # App/project icon
├── scenes/              # .tscn scene files (main.tscn is the entry scene)
├── scripts/             # .gd scripts
├── autoload/            # Singletons / global scripts (register in Project Settings)
└── assets/
    ├── sprites/         # Artwork, sprite sheets, texture atlases
    ├── audio/           # Music and sound effects
    └── fonts/           # Fonts
```

## What's implemented

- `main.tscn` / `main.gd` — entry scene; spawns a tank of fish at random positions and a steady stream of rising bubbles.
- `scenes/fish.tscn` / `scripts/fish.gd` — a fish that swims back and forth, bobs, and **darts away in a puff of bubbles when tapped**. Drawn procedurally, so it runs with no imported art yet.
- `scenes/bubble.tscn` / `scripts/bubble.gd` — a bubble that drifts up with a side-to-side wobble and despawns off the top. Also procedural art.
- `autoload/game_state.gd` — the **`GameState`** singleton (registered in `project.godot`); tracks the fish count and exposes `starting_fish`.

## Getting started

1. Install the latest [Godot 4](https://godotengine.org/download) (standard build; C# not required).
2. Open Godot, choose **Import**, and select this folder's `project.godot`.
3. Press **F5** (or the Play button) to run the main scene.

## Building for Android

1. In Godot: **Editor → Manage Export Templates** and download the templates.
2. Install the Android SDK/JDK and configure paths in **Editor → Editor Settings → Export → Android**.
3. **Project → Export → Add Android**, then export an `.apk` (testing) or `.aab` (Play Store).

Build outputs are git-ignored.
