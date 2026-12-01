# PhishSim

PhishSim is an educational phishing-awareness game built by ANZUELO. Players practise recognising suspicious pop-ups, emails, SMS messages, and URLs in a safe simulated environment.

## Requirements

- Godot **4.7.2** (mobile renderer)
- Windows for the local toolchain in this repository
- Python 3.13 (`py -3`) for the project checker

Godot is not on `PATH` in this environment. Use the console build:

```powershell
$env:GODOT_EXE = "C:\Users\Admin\Desktop\PC PROGRAMS\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe"
```

Typography uses **Atkinson Hyperlegible Next** and **Atkinson Hyperlegible Mono** under the SIL Open Font License. The license is in `FONTS/AtkinsonHyperlegible/OFL.txt`.

## Run

Open `project.godot` in Godot, or run:

```powershell
& $env:GODOT_EXE --path .
```

The project targets **mobile landscape** at a 1920×1080 reference resolution.

## Development layout

See [`docs/GAME.md`](docs/GAME.md) first. It is the fast-start architecture and status guide. Also see [`docs/FOLDER_STRUCTURE.md`](docs/FOLDER_STRUCTURE.md), [`docs/UI_GUIDELINES.md`](docs/UI_GUIDELINES.md), and [`docs/SCREEN_TEARING.md`](docs/SCREEN_TEARING.md).

Active screens live in `game/`. Assets remain in `ASSETS/`, `AUDIO/`, and `FONTS/`. Unfinished prototypes are quarantined in `game/legacy/` behind a `.gdignore`.

## Verify before committing

```powershell
# Broken paths, missing UIDs, case-sensitive path errors
py -3 .opencode/skills/godot-nodes-scenes/scripts/check_godot_project.py . --json

# Import / refresh the editor cache
& $env:GODOT_EXE --headless --path . --import

# Run the main scene and fail on script errors
& $env:GODOT_EXE --headless --path . --fixed-fps 60 --quit-after 300 2>&1 | Tee-Object -FilePath godot_smoke.log
Select-String -Path godot_smoke.log -Pattern 'SCRIPT ERROR|ERROR:|Parse Error|Failed to load'

# Foundation regression check (main scene, autoloads, scene loading, GameState reset)
& $env:GODOT_EXE --headless --path . --script res://tests/verify_foundation.gd

# Settings-file integrity (audio, display, and appearance sections coexist)
& $env:GODOT_EXE --headless --path . --script res://tests/verify_settings.gd

# Task 4 data + interaction checks
& $env:GODOT_EXE --headless --path . --script res://tests/verify_task_04.gd
& $env:GODOT_EXE --headless --path . --script res://tests/verify_task_04_flow.gd

# Desktop shell, menu, task list, story, and tutorial wiring
& $env:GODOT_EXE --headless --path . --script res://tests/verify_ui_shell.gd
```

Godot returns exit code 0 even when scripts fail at runtime, so always inspect the log.

## Current state

The foundation cleanup has:

- restored a runnable project
- renamed the `Global` autoload to `GameState`
- removed unused `TaskGlobal` and `GlobalData` autoloads
- moved active scenes and scripts into `game/`
- removed editor crash backups, an old `.pck`, and unused large media
- fixed broken scene paths, stale script references, and visible copy typos
- added working audio-volume persistence in the settings screen
- quarantined unreachable prototypes in `game/legacy/`

The menu, desktop hub, task selector, settings, upgrades, story viewer, training re-entry window, and live tutorial tour use the desktop theme and Atkinson Hyperlegible typography. Dark mode is the default; the Settings app switches to a fully designed light mode. The wallpaper is procedural and theme-aware. The intro video has a Skip button, and display settings expose VSync and a frame limit.

Task 4 is a complete vertical slice: ten data-driven URL cases, immediate verdict feedback, a case report, credits, and a persisted best score.

Tasks 1–3 still need their gameplay logic, scoring, progression, and UI rebuilt in later passes. See `docs/GAME.md` for the current architecture and the next work.
