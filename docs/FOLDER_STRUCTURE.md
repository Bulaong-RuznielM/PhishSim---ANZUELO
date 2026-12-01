# Project structure

The active game lives under `game/`. Assets stay under `ASSETS/`, `AUDIO/`, and `FONTS/` so they can be shared by scenes and future tools.

```text
res://
├── game/
│   ├── boot/                 # startup scene, intro video
│   ├── core/                 # GameState, ThemeManager, DisplayManager, SettingsStore, audio player
│   ├── hub/                  # desktop: shortcuts, Today window, taskbar
│   ├── menu/                 # launcher menu
│   ├── settings/             # audio, display, appearance
│   ├── story/                # seven story slides
│   ├── training/             # story/tutorial re-entry window
│   ├── tasks/
│   │   ├── task_screen.tscn  # vertical task selector
│   │   ├── task_01_popups/   # briefing, challenge, debrief, popups
│   │   ├── task_02_email/    # inbox, email views, results, briefing
│   │   ├── task_03_sms/      # SMS triage
│   │   └── task_04_url/      # complete URL-analysis slice
│   ├── tutorial/             # five live tutorial steps
│   ├── ui/
│   │   ├── components/       # taskbar, wallpaper, task rows, themed icons
│   │   └── themes/           # dark and light desktop themes
│   ├── upgrades/             # upgrade shop shell
│   └── legacy/               # unfinished prototypes, ignored by Godot
├── ASSETS/                   # art, icons, cutscenes, tutorial images
├── AUDIO/                    # music and sound effects
├── FONTS/                    # font files
├── tests/                    # headless / MCP test suites
├── docs/                     # developer documentation
├── project.godot
└── export_presets.cfg
```

## Naming rules

- Folders and files use lowercase `snake_case`.
- Scenes use `.tscn`; scripts use `.gd`.
- Each task folder owns its scenes and scripts. Shared services live in `game/core`.
- New content should not be placed in `game/legacy/`.
- Avoid spaces and uppercase letters in new `res://` paths. Exported `.pck` paths are case-sensitive even when Windows is not.

## Autoloads

| Name | Path | Purpose |
| --- | --- | --- |
| `GameState` | `res://game/core/game_state.gd` | Cross-scene run state, credits, save data |
| `ThemeManager` | `res://game/core/theme_manager.gd` | Dark/light theme, persistence, colour helpers |
| `DisplayManager` | `res://game/core/display_manager.gd` | VSync and frame limit |
| `AudioPlayer` | `res://game/core/audio_player.tscn` | Persistent music player |
| `_mcp_game_helper` | `res://addons/godot_ai/runtime/game_helper.gd` | Godot AI MCP runtime helper |

## Legacy content

`game/legacy/` has a `.gdignore`, so Godot does not import or run it. It contains:

- the old profile-finder challenge
- the old shop prototype
- empty task placeholders 6–8

Move a prototype out of `game/legacy/` only after it has a real data model and test coverage.
