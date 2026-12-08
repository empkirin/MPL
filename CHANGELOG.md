# Changelog

All notable changes to MPL are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project intends to
use [Semantic Versioning](https://semver.org/) once the language leaves beta.

Version identities are independent and are reported separately:
**compiler** (`mplc`), **language**, **stdlib**, **benchmark**, **observation**.
See [`include/mpl/Version.hpp`](include/mpl/Version.hpp) for the authoritative values.

## [Unreleased]

### Added

- **Creation playbook.** A model-agnostic method for composing, arranging and producing
  music in MPL: repository-level agent contract (`AGENTS.md`), staged workflow with
  gates, current language card, verified idioms, composition/arrangement/production/
  critique skills, genre profile, templates, a symbolic score report
  (`playbook/tools/mpl_report.py`), a long-line melody report
  (`playbook/tools/melody_report.py`), a frame checker
  (`playbook/tools/frame_check.py`), a playbook self-check, three verified examples
  and a worked 16-bar demo. Long-form pieces additionally require a 64+ bar
  monophonic lead sheet (stage 3b) before harmony or arrangement. The audit and evidence are in
  `docs/reports/playbook-audit.md`. The playbook is optional for language work and
  required for music-creation tasks; it does not change `mpl_core`.

### Fixed

- **`harmonize` documented with a third argument the compiler does not accept.**
  `docs/operator-spec.md` listed `harmonize(fragment, degreeOffsets, velocity=80)`;
  language 0.4.0 and the compiler take two arguments and generate velocity 80. The
  spec now matches the compiler and states the `type-arity` failure explicitly.
- **Compile-time stack overflow on deep call chains.** Lowering evaluates calls
  recursively, so the call-depth budget is also a stack bound. At 32 levels, a
  40-deep non-recursive call chain overflowed the 1 MiB debug stack before the
  `limit-call-depth` diagnostic was produced (exit `0xC00000FD`). The budget is now
  16, with regression test
  `FunctionDeepCallChainReportsLimitWithoutStackOverflow` covering 20/64/256-level
  chains. See `docs/technical-debt.md` TD-54.
- **Desktop packaging refuses a Debug compiler.** `web/scripts/prepare-tauri.ps1`
  used to fall back to `build\Debug\mplc.exe` when no Release build existed. Because
  the installer bundles that binary, the shipped Studio could not compile anything on
  a machine without the Visual C++ debug runtime (`MSVCP140D`, `ucrtbased`). The
  script now requires a Release compiler, accepts an explicit `MPLC_BIN` override,
  and rejects binaries that reference the debug CRT.
- **Reproducible builds from a fresh checkout.** A clean `git archive` export failed
  7 golden tests that pass in the original working tree, for three separate reasons,
  all now fixed: `tests/golden/**` was line-ending converted to CRLF (now `-text`);
  text files were not pinned to LF, which shifted recorded source offsets (now
  `* text=auto eol=lf`); and `core.ast.json` embedded the machine-specific absolute
  example path (now normalised to `examples/core.mpl`).
- Fixed-latency path alignment is documented consistently: `docs/audio-execution-spec.md`
  no longer claims PDC is unimplemented while §6.1 describes it as implemented.
- `mplc` no longer hard-codes its version string in four places; it reports
  `mpl::kCompilerVersion`.

### Changed

- Repository prepared for public release: GPL-3.0-or-later for code, CC BY 4.0 for
  documentation, third-party notices, citation metadata, contribution and security
  policies.
- Rendered audio and build artifacts are no longer tracked; they are reproducible with
  `mplc` (see `.gitignore`).
- Added a documentation index (`docs/README.md`) and this changelog.

## [0.5.0-beta] — 2026-12-06

First public release. Compiler `0.5.0-beta`, language `0.4.0`, stdlib `0.4.0`.

### Added

- **Language:** list indexing and slicing (`P[0]`, `P[1:3]`, `P[:2]`, `P[1:]`), with
  bounds diagnostics; `tie(first, second)` for sustaining across boundaries; bounded
  list comprehensions.
- **Standard library:** four modules and 21 exported functions — `StdAnalysis` (3:
  `pitchClasses`, `intervalsOf`, `spanOf`), `StdHarmony` (8: `chordNotes`,
  `harmonyBarChord`, `voicedBarAt`, `arpBarAt`, `bassBarAt`, `leadBarAt`, `arpBar`,
  `leadBar`), `StdRhythm` (3: `pulseGrid`, `accentGrid`, `accentRhythm`),
  `StdVoicing` (7: `closeVoicing`, `nextVoicing`, `nextVoicingResult`, `sharedTones`,
  `topVoice`, `bottomVoice`, `innerVoices`). Each has a typed signature and tests;
  the executable contract list is in `stdlib/contracts.json` and the audit in
  `docs/reports/standard-library-audit.md`.
- **Audio:** exact-frame automation evaluation independent of block segmentation;
  integer-frame latency compensation for fixed processor delays (bus, send, sidechain
  paths align at the master mixer); output-latency trimming.
- **Verification:** observation registry, semantic delta over `production.mix`
  (bus gain, send gain, sidechain source, filter mode, automation curve/mode/lower/upper),
  frame contracts, trusted-render manifests, knowledge contracts and the executable
  contract verifier.
- **Benchmarks and evidence:** SMA-001 task suite (8 pass / 2 unsupported),
  MPL-Bench-001, frozen experiment contexts (`lcp/`), pilot and learnability reports.
- **Tools:** `mplc` (`check`, `report`, `build`, `ast`, `analyze`, `master`, demos) and
  `mpl_lab` (`observe`, `verify`, `validate`, `manifest`, `render`, `stats`,
  `knowledge`, `context`, optional `model`).
- **MPL Studio 0.1.0:** local-first React 19 + CodeMirror 6 editor, browser and
  Tauri 2 desktop; live diagnostics, build-and-play, waveform, loudness, project
  packages; MP3 export.

### Known limitations at this release

- No `append` / `fold` / `filter` / `map`; iteration is bounded (`for`, comprehension).
- No general recursion (rejected by Sema) or unbounded loops.
- `tie` has no voice/continuation performance layer yet.
- Standard-library preconditions are not all machine-enforced.
- No held-out confirmatory experiment and no listening study.
- MIDI export is 16-channel and quantises expression timing to ticks (warned).
- Voice-leading search is an approximation: it reports `found` / `unsat` /
  `budget-exhausted` and does not certify global optimality.
- The audio backend is an offline reference implementation, not a low-latency engine.
- Arbitrary-graph delay compensation and legal feedback loops are not supported.

See [`docs/reports/public-release-regression.md`](docs/reports/public-release-regression.md)
for the measured state of this release: **399/399** tests (Debug and Release),
**370/370** core-only, CTest 2/2, MRP-001 at 144 objects / 247 notes / 921,818 frames.
Those numbers were reproduced from a clean `git archive` export of the release commit,
not only in the development working tree.

[Unreleased]: https://github.com/empkirin/MPL/compare/v0.5.0-beta...HEAD
[0.5.0-beta]: https://github.com/empkirin/MPL/releases/tag/v0.5.0-beta
