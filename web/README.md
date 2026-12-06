# MPL Studio

A light-first, local-first editor for MPL (Music Production Language) — browser
and native desktop.

Built with React 19, Vite, Tailwind CSS, CodeMirror 6 and Tauri 2. The browser
build talks to the real compiler through a local Express bridge; the desktop app
invokes the compiler directly from Rust. No model calls, no cloud.

The default theme is warm paper, with a dark theme and system-follow mode in
Settings. The ribbon-note mark is used in the app, title bar and installer icon.

![MPL Studio](../docs/images/mpl-studio-light.png)

## Starter examples

`examples/artcore-330.mpl` — **Glass Horizon**, a 150-bar / 172 BPM artcore
piece at 3:29 before the render tail (3:35 with tails). It uses **45 tracks and
40+ instrument/timbre definitions** across piano, strings, guitars, mallets,
supersaws, reese bass, drums and noise layers. The arrangement has Intro,
Verse, Lift, Drop, Break, Bridge, Drop2, Final, Coda and Outro sections, with
sequenced themes, counterpoint, breakbeats and chorus/drive/tremolo/echo/reverb
processing.

`examples/math-rock-4min.mpl` — **Seven Against Four**, a 4:00 arrangement
(4:06 with reverb/delay tail) in 160 bars of 7/8 at 140 BPM. Ten 16-bar
sections: Intro, A, B, Build, Drop, Break, Bridge, Jazz, Final and Outro. The
bridge lays 37 cells of 3/8 against the 7/8 form; the Jazz section uses
Dm9/G13/Cmaj9/A7#9/Bbmaj7/E7b9/Am11 harmony with piano comping, a string
ensemble and a HyperSynth lead. Riffs, bass and drums are built from four
varied 4-bar phrases per section, while the lead uses transposition,
retrograde and rhythmic diminution. The drum bus is built from separate kick
body, kick click, snare, hat and tom voices.

`examples/8bit-2min.mpl` — **Neon Cartridge**, a 2:00 arrangement (2:06 with
tail) in 75 bars of 4/4 at 150 BPM. Intro, verse, chorus, bridge, drop,
breakdown, final and outro sections use a designed sub/click kick, separate
snare and hat layers, arpeggio counterpoint, delay throws and filter automation.

Both are loaded by the editor like the other examples; the math-rock piece is
selected on first launch.

## Run

The bridge expects a built `mplc` at `build/Release/mplc.exe` or
`build/Debug/mplc.exe`. Build it first:

```powershell
cmake --build build --config Release --target mplc
```

Then:

```powershell
cd web
pnpm install
pnpm dev
```

Open **http://127.0.0.1:5178**.

`pnpm dev` starts both the compiler bridge (`127.0.0.1:4317`) and Vite
(`127.0.0.1:5178`). For production:

```powershell
pnpm build
pnpm start
```

and open **http://127.0.0.1:4317**.

## Desktop app (Tauri 2)

The native app bundles `mplc.exe`, the standard library and examples. It does not
need Node or the Express bridge at runtime.

```powershell
# from web/
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/package-windows.ps1
```

The script builds the frontend, prepares resources, compiles the Tauri app, and
creates a local NSIS installer plus a portable zip:

```text
web/dist-tauri/MPL-Studio_0.1.0_x64-setup.exe
web/dist-tauri/MPL-Studio_0.1.0_x64-portable.zip
web/dist-tauri/SHA256SUMS.txt
```

For a development shell:

```powershell
pnpm tauri dev
```

Tauri's own `--bundles nsis` downloader is not used here because it fetches the
NSIS toolchain from GitHub at build time; the packaging script uses the locally
installed NSIS (`winget install NSIS.NSIS`) instead. The app itself is still
built by Tauri 2 (unsigned in this local build).

## Features

- Light-first editorial UI, with dark and system-follow themes.
- Collapsible file tree: My scores, Examples, workspace/compiler summary.
- Menu bar: File, Edit, View, Help.
- Settings dialog: theme, editor font size, soft wrap, automatic checks, motion,
  shortcuts; preferences persist in local storage.
- Custom MPL syntax highlighting and completion (CodeMirror 6).
- Live compiler diagnostics with click-to-line and gutter markers.
- File tabs, example browser, upload/download, unsaved indicators.
- Long-form starter arrangements: 4:00 math rock and 2:00 8-bit.
- Inspector arrangement ribbon shows the section map; Sound shows render
  metadata and artifacts.
- Separate synthesized kick body/click, snare, hat and tom voices with EQ,
  compression, delay, reverb and sidechain processing.
- Reusable physical-model library: modal `ConcertPiano`, bowed-string
  `StringEnsemble`, Karplus-Strong `NylonGuitar`/`SteelGuitar` and supersaw
  `HyperSynth`; used by the math-rock and jazz sections.
- Artcore showcase with 45 layered tracks, 40+ timbres and a 32-preset instrument bank.
- Effects: biquad EQ, compressor, delay, reverb, limiter, chorus, drive and
  tremolo, plus buses and automation.
- UI motion: Leaf Tabs, Ink Switch, Download Ring, Copy Button, Hold to
  Confirm and Code Shake adapted from
  [UI Moments](https://github.com/guanmo-ai/ui-moments) (MIT); see
  [third-party notices](../docs/third-party.md).
- MP3 export at 192 kbps from the Sound panel or the header MP3 button;
  encoding runs in a Web Worker so the UI stays responsive. WAV remains the
  trusted render artifact. The encoder is `@breezystack/lamejs` (LGPL-3.0);
  see [third-party notices](../docs/third-party.md).
- Artcore arrangement uses breakbeats, supersaw stacks, piano/strings, plucks,
  mallets, risers/impacts and a 45-track mix; WAV render is about 3:35.
- Build & Play: real `mplc build`, WAV playback, decoded waveform, loudness
  metrics from `mplc analyze`.
- Inspector: Problems, compiler output/artifacts, report counts/modules, sound.
- Keyboard: `Ctrl/Cmd + Enter` check, `Ctrl/Cmd + Shift + Enter` build,
  `Ctrl/Cmd + S` download current source, `Ctrl/Cmd + N` new score,
  `Ctrl/Cmd + ,` settings.
- Resizable inspector and responsive light UI.

## Layout

```text
web/
  server/index.mjs             local compiler bridge + static production server
  src-tauri/                   Tauri 2 app, Rust compiler bridge, NSIS installer
  public/brand/                ribbon logo, favicon source, icon source
  src/app/
    App.tsx                    workspace shell, commands, shortcuts
    Settings.tsx               persisted theme/editor preferences
  src/components/
    editor/CodeEditor.tsx      CodeMirror 6, MPL language, diagnostics
    audio/Waveform.tsx         decoded WAV waveform and transport
    layout/MenuBar.tsx         application menu
  src/features/
    file-tree/FileTree.tsx     explorer tree
    inspector/Inspector.tsx    problems/output/report/sound
    settings/                  settings + about dialogs
  src/lib/api.ts               bridge/Tauri client
  src/lib/mplLanguage.ts       custom MPL tokenizer
  src/workers/                 WAV peak extraction worker
  ../include/mpl/audio/        C++ physical-model instrument library
  src/styles/index.css         light/dark token system and layout primitives
  src/types/index.ts           shared source/build/diagnostic types
  scripts/                     Playwright smoke checks, Tauri packaging
```

## Bridge API

| Method | Path | Purpose |
| --- | --- | --- |
| GET | `/api/health` | compiler path/version |
| GET | `/api/examples` | examples with source |
| POST | `/api/check` | compile check, JSON diagnostics |
| POST | `/api/report` | compiler report JSON |
| POST | `/api/build` | build, WAV, analysis, artifacts |
| GET | `/api/audio/:id/:file` | rendered WAV |

All generated files live under `web/.runtime/` and are local only.

## Known limits

- Tabs are in-memory; there is no project filesystem editor yet.
- The bridge compiles a temporary copy, so examples with relative file imports
  outside `std/` are not supported yet.
- No language server / semantic rename yet; the editor uses the compiler CLI.
- Build requests are serialized per user action; no server-side queue.
- Artcore is WAV-only: its 45 tracks exceed the 16-channel MIDI export limit.
- Tauri audio is copied to the app cache and served through the asset protocol;
  the previous render is cleared on the next build. Very long builds can take
  tens of seconds, so the build command is asynchronous.
- The two long starter examples take longer to build than the short reference
  examples; the 4:00 math-rock render is about 95 MB at 48 kHz/float32 stereo,
  plus a few seconds of reverb/delay tail.

## Multi-file projects

Use **File → New project** to create an entry score and a reusable theme module.
While a project is open, Check, Report and Build use its entry score and the current
contents of all source tabs. Module paths are relative to the project root.

Where the browser exposes folder selection, **Save project** writes the source files
and `mpl-project.json` to the selected folder. **Open project folder** reopens it.
**Export project package** writes a portable `.mplproj` file that can be reopened
from **Open score or project package**. The portable package is also available when
the runtime does not expose a folder picker.

This format currently includes MPL source files only. External samples and build
artifacts are managed independently.
