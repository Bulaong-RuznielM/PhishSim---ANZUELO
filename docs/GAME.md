# PhishSim — game and code guide

This is the fast-start reference for anyone (human or AI) working on PhishSim. Read this before exploring the project tree. It describes what is already built, where the seams are, and which rules keep the UI coherent.

Last updated: 2026-12-01 · Branch: `main` · Engine: **Godot 4.7.2**

---

## 1. What the game is

PhishSim is a mobile-first, landscape educational game about spotting phishing. The player works through a simulated corporate workstation:

1. an intro video
2. a seven-slide illustrated story
3. a five-step desktop tutorial
4. four task apps (pop-ups, email, SMS, URL)
5. a credits/score loop and an upgrade shop shell

The visual target is a **believable corporate desktop**, not a neon cyberpunk HUD and not a generic SaaS dashboard. Warm putty/light mode and deep slate/dark mode are both first-class themes. Text is sentence case, touch targets are large, and only one app window is open at a time.

---

## 2. Run and verify

Godot is not on `PATH`. Use the console build:

```powershell
$env:GODOT_EXE = "C:\Users\Admin\Desktop\PC PROGRAMS\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe"
& $env:GODOT_EXE --path .
```

Regression commands (run from the repository root):

```powershell
# Broken paths, missing UIDs, case-sensitive path problems
py -3 .opencode/skills/godot-nodes-scenes/scripts/check_godot_project.py . --json

# Refresh the import cache after adding assets
& $env:GODOT_EXE --headless --path . --import

# Foundation: main scene, autoloads, scene loading
& $env:GODOT_EXE --headless --path . --script res://tests/verify_foundation.gd

# Settings file: audio, display, and appearance sections coexist
& $env:GODOT_EXE --headless --path . --script res://tests/verify_settings.gd

# Desktop shell, story, tutorial, training wiring
& $env:GODOT_EXE --headless --path . --script res://tests/verify_ui_shell.gd

# Task 4 data and full flow (run these two sequentially)
& $env:GODOT_EXE --headless --path . --script res://tests/verify_task_04.gd
& $env:GODOT_EXE --headless --path . --script res://tests/verify_task_04_flow.gd
```

Important: Godot exits with code `0` even when a runtime script fails. Always read the output for `SCRIPT ERROR`, `ERROR`, or `FAIL`. `verify_ui_shell.gd` may print harmless `ObjectDB instances leaked` / `resources still in use` warnings at exit; the `ui shell failures: 0` line is authoritative.

Screenshots for visual checks:

```powershell
& $env:GODOT_EXE --path . --script tests/capture_shell.gd
```

They are written to `user://` (on Windows: `C:\Users\<user>\AppData\Roaming\Godot\app_userdata\PhishSim\shell_*.png`).

---

## 3. Scene flow

```text
project.godot main scene
  game/boot/intro.tscn            intro video, Skip button / Esc
        ↓
  game/menu/menu.tscn             launcher: Start session / Settings / Quit
        ↓  Start session
  game/story/story_01.tscn … 07   seven images, Next / Continue / Skip story
        ↓  final slide or Skip
  game/tutorial/tutorial_01 … 05  live desktop tour, Next / Skip tutorial
        ↓  Open Tasks
  game/hub/hub.tscn               desktop: shortcuts + Today window + taskbar
        ├─ Tasks      → game/tasks/task_screen.tscn
        │                 └─ task_01_popups / task_02_email / task_03_sms / task_04_url
        ├─ Upgrades   → game/upgrades/upgrades.tscn
        ├─ Settings   → game/settings/settings.tscn
        └─ Training   → game/training/training.tscn
                           ├─ Watch story   → story_01
                           └─ Replay tutorial → tutorial_01
```

Flow rules:

- **Settings must never skip the story/tutorial.** Opening Settings from the menu returns to the menu. Opening it in-game returns to the screen that opened it (`GameState.settings_return_scene`). The taskbar's Desktop button always goes to the hub; the footer Back button returns to the opener.
- The hub's **Training** app is the supported way to rewatch the story or replay the tutorial after the first run.
- `GameState.settings_return_scene` is reset by the menu on `_ready()`, so a stale value cannot drop the player into the hub after a fresh launch.
- Story and tutorial scenes are data-thin: each `.tscn` instances a shared template and overrides exported fields. Add a slide/step by copying a scene and setting `next_scene`, `slide_texture`, or `step_*`.

---

## 4. Project map

```text
res://
├── game/
│   ├── boot/          intro video and skip handling
│   ├── core/          autoloads and shared data
│   │   ├── game_state.gd        progression, credits, save, legacy data
│   │   ├── task_catalog.gd      the four task rows and their scene paths
│   │   ├── settings_store.gd    one safe writer for user://settings.cfg
│   │   ├── theme_manager.gd     dark/light mode + colour helpers
│   │   ├── display_manager.gd   VSync / frame limit
│   │   └── audio_player.tscn    persistent music player
│   ├── menu/          launcher window
│   ├── story/         story_slide template + seven slides
│   ├── tutorial/      tutorial_step template + five steps
│   ├── hub/           desktop, shortcuts, Today window
│   ├── tasks/
│   │   ├── task_screen.tscn/.gd  vertical task selector
│   │   ├── task_01_popups/       legacy gameplay (UI not rebuilt)
│   │   ├── task_02_email/        legacy gameplay (UI not rebuilt)
│   │   ├── task_03_sms/          legacy gameplay (UI not rebuilt)
│   │   └── task_04_url/          complete vertical slice
│   ├── training/      story/tutorial re-entry window
│   ├── settings/      audio, display, appearance
│   ├── upgrades/      locked upgrade catalogue shell
│   ├── ui/
│   │   ├── components/  desktop_taskbar, desktop_wallpaper, task_row,
│   │   │                theme_accent_icon
│   │   └── themes/      desktop_theme.tres (dark), desktop_light.tres (light)
│   └── legacy/        quarantined prototypes behind .gdignore
├── ASSETS/            art, icons, story images
├── AUDIO/             music and SFX
├── FONTS/             Atkinson Hyperlegible Next + Mono
├── tests/             headless verifiers and screenshot captures
├── docs/              GAME.md, FOLDER_STRUCTURE.md, UI_GUIDELINES.md,
│                      SCREEN_TEARING.md
└── project.godot
```

`game/legacy/` is ignored by Godot. Do not put new content there.

---

## 5. Autoloads

| Autoload | File | Responsibility |
| --- | --- | --- |
| `GameState` | `game/core/game_state.gd` | credits, completed tasks, best scores, last result, settings return path, legacy profile/upgrade data |
| `ThemeManager` | `game/core/theme_manager.gd` | dark/light mode, persistence in `user://settings.cfg`, applies the theme to every new scene, colour helpers |
| `DisplayManager` | `game/core/display_manager.gd` | VSync and frame limit, persistence in `user://settings.cfg` |
| `AudioPlayer` | `game/core/audio_player.tscn` | persistent music playback |
| `_mcp_game_helper` | `addons/godot_ai/runtime/game_helper.gd` | Godot AI MCP helper; do not edit for game work |

`ThemeManager` and `DisplayManager` share `user://settings.cfg` using different sections (`appearance` and `display`). Settings audio uses the same file under `audio`. All writers go through `game/core/settings_store.gd`, which loads the file before writing so saving one section never erases another.

Save data:

- `user://progress.cfg` — `progress/coins`, `progress/completed_tasks`, `progress/best_scores`
- `user://settings.cfg` — `audio/*`, `display/vsync`, `display/max_fps`, `appearance/mode`

---

## 6. Theming and UI rules

### Theme system

- `game/ui/themes/desktop_theme.tres` is **dark**.
- `game/ui/themes/desktop_light.tres` is **light**.
- The default is **dark**. The light theme is a fully designed counterpart, not a colour inversion.
- `ThemeManager.set_mode("dark" | "light")` saves the choice, applies the root theme to the current scene, and emits `mode_changed`.
- For screenshots and tests, `ThemeManager.set_mode(mode, false)` changes the mode without writing `user://settings.cfg`.
- Scenes still declare a default theme in their `.tscn` (dark) so they render correctly in the editor; `ThemeManager` overrides the root at runtime.

Use **theme type variations** instead of hard-coded styles:

| Variation | Base | Use |
| --- | --- | --- |
| `HeadingLabel` | Label | bold headings |
| `SecondaryLabel` | Label | muted body text, hints, status |
| `MonoLabel` | Label | URLs, domains, code-like text |
| `PrimaryButton` | Button | the one main action on a screen |
| `NavActive` | Button | selected taskbar app |
| `IconTile` | Button | desktop shortcut tiles |
| `IconTilePanel` | PanelContainer | non-interactive shortcut tile (tutorial) |
| `WindowPanel` | PanelContainer | default window body |
| `ChromePanel` | PanelContainer | title bars, action bars, footer chrome |
| `TaskbarPanel` | PanelContainer | bottom taskbar |
| `AddressBarPanel` | PanelContainer | browser address bar / page surface |
| `PageFieldPanel` | PanelContainer | form fields, tip callouts |
| `DialogPanel` | PanelContainer | feedback dialogs |

If a new colour or style is needed, add it to both `.tres` files and use a variation. Do **not** add `theme_override_styles` or raw `Color(...)` values to a screen unless it is a one-off gameplay visual (for example the feedback panel accent).

Palette:

- Light: putty desktop, white windows, grey chrome, `#0F6CBD` accent, `#1B1B1B` text.
- Dark: deep slate desktop, `#202832` windows, `#2A3440` controls, `#4F8FD8` accent, `#F2F5F8` text.
- Success/danger colours come from `ThemeManager.success_color()` and `ThemeManager.danger_color()` so they stay legible in both modes.

### Layout rules

- Reference resolution is **1920×1080 landscape**, stretch mode `viewport`.
- Keep touch targets at least **64 px** high; primary actions are 80–112 px.
- One window per screen. Use the shared `desktop_taskbar.tscn` for app navigation.
- Prefer `MarginContainer` + `VBoxContainer`/`HBoxContainer` over absolute offsets. The remaining absolute layouts are in Tasks 1–3 (legacy).
- Use Atkinson Hyperlegible Next for prose and Mono for URLs. Preserve exact URL casing; character-level clues matter.
- No all-caps body text, no eyebrow/subtitle stacks above every heading, no hover-only or drag-only interactions.

### Icons

- Monochrome icons are white PNGs under `ASSETS/NEW ASSETS/icons/ffffff/...`.
- Attach `game/ui/components/theme_accent_icon.gd` to a `TextureRect`/`TextureButton` to tint it with the active accent.
- For desktop shortcuts use a `Button` with `theme_type_variation = &"IconTile"`, `icon`, `expand_icon`, and `icon_max_width`. The theme handles the accent tint and hover/pressed states.

### Wallpaper

`game/ui/components/desktop_wallpaper.tscn` draws a procedural, theme-aware desktop background (base, soft glows, wave, restrained accent arc, grid). It uses no external image, so it stays sharp at any resolution and switches instantly with the theme. Put it after the fallback `Background` ColorRect and before the `SafeArea`.

---

## 7. Task architecture

`game/core/task_catalog.gd` is the single source of truth for the task selector:

```gdscript
const TASKS: Array[Dictionary] = [
    {"id": "task_01_popups", "number": "01", "title": "...", "description": "...", "scene": "res://..."},
    ...
]
```

To add a task:

1. Add an entry to `TaskCatalog.TASKS`.
2. Create `game/tasks/<task_id>/briefing.tscn` (and play/result scenes).
3. Use the shared theme, taskbar, and window pattern.
4. Award progress with `GameState.complete_task(task_id, correct, total, answers)`.
5. Add the task ID to the verifier and run the full suite.

`task_screen.gd` builds rows from the catalogue at runtime, so no row needs to be hand-placed. `task_row.gd` shows number, title, description, completion, best score, and Open/Review.

### Task 4 — the reference slice

`game/tasks/task_04_url/` is the template for future tasks:

- `cases/url_01.tres … url_10.tres` — typed `UrlCase` resources (`url_case.gd`).
- `briefing.tscn` — mission brief.
- `play.tscn` / `play.gd` — ten cases, Legitimate/Phishing choice, immediate feedback, clue, next case.
- `result.tscn` / `result.gd` — score, credits, per-case security report.
- `result_row.tscn` / `result_row.gd` — one report row.
- `GameState.complete_task()` awards `correct * 5` credits plus a 20-credit first-clear bonus and stores the best score.

When building Task 2 (Email Triage), mirror this shape: data resource(s), briefing, play, feedback, result, report rows.

---

## 8. Tasks 1–3 status

The task selector, shell, and task 4 are on the new design. Tasks 1–3 still open their original scenes and gameplay:

- `task_01_popups/`
- `task_02_email/`
- `task_03_sms/`

They use older absolute layouts and do not yet award `GameState` progress. Rebuild them one at a time behind the same pattern; do not restyle them halfway. Until then, keep `window/stretch/mode="viewport"` because those scenes depend on the 1920×1080 coordinate space. After they are containerised, switch to `canvas_items` + `expand` and re-test at 1280×720 and 20:9.

---

## 9. Display and screen tearing

- `project.godot` enables VSync.
- `DisplayManager` applies VSync and `Engine.max_fps` at startup and when changed in Settings.
- The editor's idle update pacing was changed from `6900` to `16666` µs to reduce editor-only tearing. **Restart the editor once** after pulling this change.
- `tests/tear_test.tscn` is a visual test scene.
- `docs/SCREEN_TEARING.md` has the full checklist (windowed vs fullscreen, GPU selection, driver/compositor).

The game-side configuration is explicit. If tearing remains, the remaining cause is likely the editor renderer, GPU selection, or driver/compositor. Always report whether tearing happens in the editor with no game running, windowed game, and fullscreen game.

---

## 10. Coding conventions

- GDScript only; statically typed where practical (`var x: Type`, typed arrays, `-> void`).
- Use `@export` for scene-authored data and `@onready` for node references.
- Use typed signals and `Callable`-based `connect()`.
- Keep task data in `Resource` files, not hard-coded arrays inside `_ready()`.
- Keep shared UI in `game/ui/components/`; keep autoloads/services in `game/core/`.
- Scene files use lowercase `snake_case`; node names use `PascalCase`; unique nodes use `%Name`.
- Do not edit `addons/godot_ai/` for game work. The user has local changes in `addons/godot_ai/clients/opencode.gd`; leave them alone.
- `.opencode/` and `AGENTS.md` are local tooling, not game content.
- After editing `.gd`, `.tscn`, or `project.godot`, run the engine verifiers. Do not trust "it looks right".

### Common pitfalls

- `--check-only --script` does not load autoload globals. It will report `Identifier not found: ThemeManager` even when the project is fine. Use the headless verifiers instead.
- `ThemeManager` applies the theme on `scene_changed` **deferred**. If you add a screen that sets its own theme after that, call `ThemeManager.set_mode(ThemeManager.mode)` or apply the theme explicitly.
- `theme_type_variation` values must exist in **both** theme files.
- The taskbar's `show_navigation` property is set before `_ready()` in some scenes; the setter guards on `is_node_ready()`, and `_ready()` re-applies it.
- `HSlider` tracks need vertical content margins in their styleboxes or they render invisibly.
- `Settings` opened from the menu hides taskbar navigation on purpose; the brand and clock remain.
- Story and tutorial flow is preserved by exported fields, not by hard-coded `next_scene` strings in scripts. Keep it that way.

---

## 11. Current status and next work

Done:

- runnable foundation, folder restructure, `GameState`, autoload cleanup
- intro skip, story viewer, live tutorial
- desktop hub, vertical task selector, settings, upgrades shell
- dark/light theme system, procedural wallpaper, theme-aware icons
- training re-entry window
- Task 4 complete: 10 data-driven cases, feedback, report, credits, best score
- VSync/frame-limit controls and tearing test scaffold

Next:

1. Visually verify dark and light modes at 1920×1080, 1280×720, and 20:9.
2. Confirm tearing on the target monitor (editor idle, windowed, fullscreen) with `tests/tear_test.tscn`.
3. Rebuild Task 2 (Email Triage) as the next vertical slice.
4. Rebuild Tasks 1 and 3.
5. Then containerise the last absolute layouts and switch stretch mode to `canvas_items` + `expand`.
6. Add shop progression, accessibility pass, and Android export testing.

---

## 12. Reference files

- `project.godot` — main scene, autoloads, display settings
- `game/core/theme_manager.gd` — mode, persistence, colour helpers
- `game/core/settings_store.gd` — shared settings-file writer
- `game/ui/themes/desktop_theme.tres` / `desktop_light.tres`
- `game/ui/components/desktop_taskbar.tscn` / `.gd`
- `game/ui/components/desktop_wallpaper.tscn` / `.gd`
- `game/ui/components/task_row.tscn` / `.gd`
- `game/core/task_catalog.gd`
- `tests/verify_ui_shell.gd`, `tests/verify_settings.gd`, `tests/verify_task_04.gd`, `tests/verify_task_04_flow.gd`
- `docs/UI_GUIDELINES.md`, `docs/FOLDER_STRUCTURE.md`, `docs/SCREEN_TEARING.md`
