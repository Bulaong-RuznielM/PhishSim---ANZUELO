# PhishSim

**A desktop-style phishing-awareness game.** Step into a simulated workstation, read the clues, and learn to spot the fake before it catches you.

PhishSim is an educational game built by ANZUELO. It turns phishing training into a short, playable story: watch the setup, learn the tools, then work through realistic security tasks in a familiar desktop interface.

![The PhishSim desktop hub in dark mode](docs/screenshots/02-desktop-hub-dark.png)

## What you do

- Start at a fictional workstation with a story, a guided tutorial, and a desktop full of apps.
- Inspect realistic URLs, messages, and pages for the details that give a phishing attempt away.
- Get an immediate verdict and a plain-language explanation of the clue you missed or spotted.
- Finish with a security report, earn credits, and try to beat your best score.
- Switch between dark and light desktop themes at any time.

## Screenshots

<p align="center">
  <img src="docs/screenshots/03-url-challenge-dark.png" width="49%" alt="A simulated browser challenge asking whether a URL is legitimate">
  <img src="docs/screenshots/04-feedback-dark.png" width="49%" alt="Correct-answer feedback explaining a look-alike domain">
</p>

<p align="center">
  <img src="docs/screenshots/05-story-dark.png" width="49%" alt="An illustrated story slide from PhishSim">
  <img src="docs/screenshots/06-desktop-hub-light.png" width="49%" alt="The PhishSim desktop hub in light mode">
</p>

*Screenshots are from the current build.*

## Current state

PhishSim is an **active prototype**, not a finished release. The desktop shell and one complete task are ready to play and review.

**Playable now**

- Intro video with skip, a seven-slide illustrated story, and a five-step desktop tutorial.
- Desktop hub, task list, settings, and a Training app for replaying the story or tutorial.
- **Task 4 — URL Analysis:** ten data-driven cases, immediate feedback, a security report, credits, and a persisted best score.
- Dark mode by default, a fully designed light mode, audio volume, VSync, and frame-limit settings.

**Not finished yet**

- **Tasks 1–3 are still prototypes.** Pop-up Defense, Email Triage, and SMS Triage open their older scenes and have not yet been rebuilt with the new UI, scoring, and report flow.
- **The upgrades shop is a locked preview.** There is no shop progression or upgrade gameplay yet.
- **Task 4 is the only complete task slice.** The other tasks need the same treatment.
- **Mobile and tearing checks are pending.** The game is designed for mobile landscape, but 20:9 devices, Android export, and the physical screen-tearing fix still need testing on real hardware.
- **Polish and accessibility are ongoing.** Content, audio, and a full accessibility pass are still being worked on.

## Try it

The game is built with **Godot 4.7.2** using GDScript.

1. Open `project.godot` in Godot 4.7.2 and press **Play**.
2. If `godot` is on your PATH, you can also run:

```powershell
godot --path .
```

The project uses a 1920×1080 reference resolution and targets mobile landscape. Fullscreen is enabled by default.

## Built with

- **Godot 4.7.2** and GDScript
- **Atkinson Hyperlegible Next** and **Atkinson Hyperlegible Mono** (SIL Open Font License)
- Original story art and UI assets by ANZUELO

## For developers

The fast-start architecture, scene flow, theme system, task pattern, save data, and test commands live in [`docs/GAME.md`](docs/GAME.md). Also see [`docs/FOLDER_STRUCTURE.md`](docs/FOLDER_STRUCTURE.md), [`docs/UI_GUIDELINES.md`](docs/UI_GUIDELINES.md), and [`docs/SCREEN_TEARING.md`](docs/SCREEN_TEARING.md).

```powershell
# Regression checks
& $env:GODOT_EXE --headless --path . --script res://tests/verify_foundation.gd
& $env:GODOT_EXE --headless --path . --script res://tests/verify_settings.gd
& $env:GODOT_EXE --headless --path . --script res://tests/verify_ui_shell.gd
& $env:GODOT_EXE --headless --path . --script res://tests/verify_task_04.gd
& $env:GODOT_EXE --headless --path . --script res://tests/verify_task_04_flow.gd
```
