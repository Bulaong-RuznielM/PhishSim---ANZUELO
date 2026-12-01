# PhishSim UI guidelines

PhishSim is an ordinary office workstation that happens to be a game. The desktop is not a skin; it is the interface.

## Direction

- Modern corporate workstation: warm putty desktop, white windows, light grey chrome, restrained Fluent blue.
- No neon, cyberpunk, hacker terminals, scanlines, glow, glassmorphism, or dark navy global backgrounds.
- Use red and green only for verdicts and destructive/success states.
- The browser, mail client, dialogs, and taskbar provide hierarchy. Do not stack a game heading, an eyebrow, and a subtitle above every screen.

## Type

- UI/body: **Atkinson Hyperlegible Next** (`FONTS/AtkinsonHyperlegible/`).
- URLs and code: **Atkinson Hyperlegible Mono**.
- Display/pixel fonts may be used for a logo or a diegetic fake site masthead only — never body copy, URLs, buttons, feedback, or dialogs.
- Body: 32–36 px at the 1920×1080 reference. Essential text never below 28 px.
- Line height: 1.45–1.55 for body; 1.15–1.25 for headings.
- Sentence case for sentences and buttons. All-caps only for short labels of 1–3 words.
- Left-align long text. Do not center paragraphs. Do not use justified text.
- Wrap at 65–75 characters. Do not let a paragraph span the full window.
- URLs keep their exact case and character differences. Never truncate the registered domain.

## Hierarchy

- Window title = screen title.
- One heading per surface.
- A subtitle must carry state, metadata, consequence, or scope. If it only repeats the heading, delete it.
- No decorative eyebrow labels.
- Buttons carry the verb. Do not add helper text under a button unless it prevents a mistake.
- Use window chrome, tabs, taskbars, status bars, and spacing before adding more text.

## Colour tokens

| Token | Hex |
|---|---|
| Desktop | `#E7E4DC` |
| Window | `#FFFFFF` |
| Chrome | `#F3F2F1` |
| Border | `#C8C6C4` |
| Divider | `#E1DFDD` |
| Text | `#1B1B1B` |
| Secondary text | `#5C5C5C` |
| Action | `#0F6CBD` |
| Action pressed | `#0C3B5E` |
| Selection | `#E5F1FB` |
| Success | `#0E700E` |
| Success surface | `#DFF6DD` |
| Danger | `#B10E1C` |
| Danger surface | `#FDE7E9` |
| Warning | `#7A4B00` |
| Warning surface | `#FFF4CE` |

## Windows and controls

- Window radius: 8 px. Button radius: 6 px. Inline panel radius: 4 px.
- 1 px borders before shadows. Shadows only for floating windows/dialogs.
- Primary button: blue. Secondary button: white with a 1 px border.
- Touch targets: 88–96 px tall; 16 px between targets.
- Do not rely on hover. Pressed/focus/disabled must remain distinguishable.
- No drag-only interactions, tiny close glyphs, or desktop-sized controls.

## Task 4 pattern

- The browser window is the screen.
- The address bar is the focal object.
- Do not show the registered domain before the player answers.
- One question in the action bar, two equal-weight verdict buttons.
- Feedback is a system dialog: verdict, one-sentence reason, one-sentence clue, next action.
- The result is a security report table, not a centered score poster.

## Acceptance gate

- Body text readable at 720p without zooming.
- No all-caps body text.
- No pixel/display font in body, URLs, buttons, or feedback.
- No heading + subtitle + eyebrow stack.
- No centered paragraph longer than two lines.
- No low-contrast grey text.
- Maximum two font families.
- URLs preserve case and are not truncated before the registered domain.
- Every screen has one clear next action.
