# MPL — Music Production Language

**A typed, deterministic, compilable language for music production.**

MPL treats a piece of music as the *result of a program* rather than a fixed set of
recorded events. A score declares its objects, timings, relationships, automation and
signal graph; `mplc` checks the program, lowers it through a multi-level IR, and
renders it to MIDI and 48 kHz WAV without a DAW.

```mpl
project Core {
  tempo = 160 bpm;
  meter = 4/4;
  key = F minor;
}

asset GrandPiano = instrument("GrandPiano");

let A = melody { F4: 1/8, Ab4: 1/8, C5: 1/4, Eb5: 1/4, C5: 1/4 };
let B = transpose(A, 12 st);
let C = reverse(A);
let Main = sequence(A, B, C, A);

track Piano { asset = GrandPiano; role = melodic; }

section Core(4 bars) {
  clip Piano "Main" { play Main; }
}

arrangement { play Core; }
export midi("core.mid");
```

Because the *derivation* is preserved, editing `A` propagates to `B`, `C` and `Main`;
because the program is typed and rational-time, the render is bit-reproducible; because
the audio runtime is built in, the WAV is produced without a DAW.

**Status: V0.5.0-beta, reference implementation.** The language is usable and
tested, but the surface syntax and diagnostics may still change before V1.0.

---

## Why a language instead of a DAW project file

A DAW project records *what the music is*. An MPL program records *how the music is
computed*. That difference matters for the tasks this project targets:

| Task | DAW project | MPL program |
|---|---|---|
| Change one motif used in 12 places | edit 12 copies | edit the definition |
| Reproduce an old render exactly | depends on plugin versions | recorded environment + asset hash |
| Verify a constraint ("keep the melody in range") | by ear | checked by the compiler and test harness |
| Machine-generated variation | limited | bounded, seeded, auditable |

This is the engineering counterpart of the theory manuscript
[UTPMP](#paper-and-theory): the paper says what a music-production representation
should preserve; MPL is the reference implementation used to test those claims.

## Feature overview

**Language and compiler**

- Typed music values: melody, rhythm, chord, voicing, harmony, fragment, audio.
- User-defined functions with bounded control flow and explicit context requirements.
- Exact rational musical time (whole notes), independent of MIDI PPQ or sample rate.
- Meter maps with non-uniform grouping (`7/8` as `2+2+3`, `3+2+2`, …) and metric hierarchy.
- Standalone `Rhythm` values and a bounded rhythmic algebra (sequence, overlay, shift,
  rotate, scale, repeat, subdivide, accent, quantize, realign); common-period computation.
- Cross-voice onset relations (`∩`, `−`) and complementary rhythms.
- Pitch / key / chord / harmony / voicing; shared harmony timelines; bounded voice-leading
  search with explicit `found` / `unsat` / `budget-exhausted` states.
- Minimal module system with source hashing; list indexing and slicing; `tie` for
  sustaining across boundaries.
- Diagnostics as first-class output (`code`, span, message, severity), with
  `strict` / `permissive` unsupported-capability policies.

**Execution**

- Multi-level IR: typed AST → Music IR → Temporal IR → Production IR → Audio Execution Plan
  → Signal Graph Plan.
- Independent offline audio runtime: modal piano, bowed strings, Karplus–Strong guitars,
  supersaw synth, drums, and a DSP chain (biquad, compressor, delay, reverb, chorus,
  drive, tremolo, limiter) with buses, sends, sidechain and latency compensation.
- Mastering feedback loop: render → measure loudness/true peak → adjust gain and limiter →
  re-render, bounded by iteration count and tolerance.
- Deterministic MIDI and WAV export, plus JSON IR, trace and analysis artifacts.

**Verification**

- Observation registry, semantic delta, frame contract, trusted-render manifests with hashes.
- Knowledge registry and task-requirement verification; a flat-event baseline for
  representation comparisons.
- Model-agnostic experiment layer (optional): harness, bounded repair loop, statistics and
  context resolver. No model is linked into the core.

**Tooling**

- `mplc` — check, report, build, analyze, master, AST dump, demo targets.
- `mpl_lab` — observe, verify, validate, manifest, render, stats, knowledge, context
  (and optional model adapter commands).
- **Creation playbook** — a model-agnostic method for composing in MPL: staged workflow,
  verified idioms, genre profiles, a design gate and a symbolic score report. See
  [playbook/README.md](playbook/README.md).
- **MPL Studio** — a local-first React/CodeMirror 6 editor, browser and Tauri 2 desktop,
  with live diagnostics, build-and-play, waveform and loudness inspection.
  See [web/README.md](web/README.md).

## Requirements

| Component | Requirement |
|---|---|
| Compiler/runtime | C++20 — MSVC 19.3x+, GCC 11+, or Clang 13+ |
| Build system | CMake 3.20+ |
| Editor (optional) | Node.js 20+ and pnpm 9+ |
| Desktop app (optional) | Rust 1.77+ and Tauri 2 prerequisites |

No third-party C++ dependencies are required; the core builds against the standard
library only.

## Build

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --target mplc mpl_tests
```

On Windows with Visual Studio, `cmake --build build --config Release` selects the
configuration; the binaries land in `build/Release/`.

Build without the optional experiment layer (no network adapter is compiled at all):

```sh
cmake -S . -B build-core-only -DMPL_BUILD_EXPERIMENTAL_AI=OFF
cmake --build build-core-only --config Release --target mplc mpl_tests
```

## Run

```sh
build/Release/mplc build examples/production.mpl -o out/production
```

```text
MPL V0.5.0-beta build
  tempo      96 bpm, meter 4/4, key D minor
  music IR   17 objects
  temporal   7 curves, 2 automation bindings
  production 5 tracks, 11 clips, 117 notes
  duration   10 whole notes (25.00 s)
  artifacts  out/production/{production.mid, production.wav, *.ir, production.trace.json}
```

| Command | Purpose |
|---|---|
| `mplc check <file> [--json]` | lex, parse, resolve, type/unit/domain check, lower — no artifacts |
| `mplc report <file>` | compiler report (counts, modules, diagnostics) |
| `mplc build <file> -o <dir>` | full build to IR / MIDI / WAV per `export` declarations |
| `mplc ast <file>` | dump the typed AST as JSON |
| `mplc analyze <file.wav> [--json]` | loudness, true peak, spectral analysis |
| `mplc master <file> --target-lufs -14` | render, measure, iterate, write mastered WAV + feedback trace |
| `mplc --help` | all build options (`--ppq`, `--sample-rate`, `--block-size`, `--tail`, …) |

Exit codes are `0` on success and non-zero on error; diagnostics are also available as
JSON with `--json`, which is what MPL Studio consumes.

## Editor

```sh
cd web
pnpm install
pnpm dev          # http://127.0.0.1:5178
```

The Studio looks for `build/Release/mplc(.exe)` or `build/Debug/mplc(.exe)`; override
with the `MPLC` environment variable. For the desktop build, see
[web/README.md](web/README.md#desktop-app-tauri-2).

## Repository layout

```text
CMakeLists.txt          build definition (core, knowledge, experiment, CLIs, tests)
include/mpl/            public headers, one directory per module
src/                    implementation
  core/                 rational time, meter map, time types
  music/                pitch, key, harmony, chord, rhythm, fragment, transforms
  frontend/             lexer, parser, symbols, types, sema, lowering
  ir/                   Music IR, Production IR, assets, automation, mix
  temporal/             time-varying properties and curves
  passes/               pass manager
  backend/              MIDI backend
  audio/                execution plan, reference audio backend, DSP, instruments
  mastering/            loudness / true-peak feedback loop
  analysis/ observe/    observations, semantic delta
  knowledge/ lab/       contracts, requirements, experiment harness
  util/                 JSON, SHA-256
tests/                  399 unit/regression/golden tests + golden artifacts
examples/               runnable MPL programs (reference, production, long-form pieces)
stdlib/                 standard library modules and their contracts
docs/                   specifications, ADRs, reports, papers
theory/v1/              theory ↔ engineering conformance registry
bench/                  benchmark tasks, baselines and results
knowledge/v1/           music knowledge catalog
lcp/                    frozen experiment contexts
projects/               full-length works written in MPL
playbook/               model-agnostic music-creation workflow, idioms, examples, tools
web/                    MPL Studio (React + CodeMirror 6 + Tauri 2)
player/                 standalone browser player for rendered pieces
lcp/                    frozen Language Context Packages for model experiments
tools/                  CLI entry points and analysis scripts
```

## Tests

```sh
build/Release/mpl_tests                          # 399/399
build/Release/mpl_tests --filter Signal          # substring filter
build/Release/mpl_tests --update-golden          # regenerate golden artifacts
ctest --test-dir build -C Release                # includes the architecture-independence check
```

The suite covers the compiler pipeline, type/unit checks, rational-time and meter
semantics, rhythm algebra, harmony and voice leading, module linking, the audio runtime
(sample-exact block-size comparisons), mastering feedback, knowledge contracts, and
golden IR/MIDI/WAV artifacts. The `mpl_architecture_independence` CTest asserts that
`mpl_core` never links the knowledge or experiment layers.

## Documentation

| Document | Contents |
|---|---|
| [docs/README.md](docs/README.md) | documentation index — start here |
| [playbook/README.md](playbook/README.md) | creation playbook: workflow, skills, idioms, report tool |
| [CHANGELOG.md](CHANGELOG.md) | release history and known limitations per release |
| [docs/language-spec.md](docs/language-spec.md) | normative language specification |
| [docs/grammar.ebnf](docs/grammar.ebnf) | grammar |
| [docs/operator-spec.md](docs/operator-spec.md) | operator semantics |
| [docs/type-system.md](docs/type-system.md) | types, units and domains |
| [docs/meter-map-spec.md](docs/meter-map-spec.md) | meter map and anchored durations |
| [docs/rhythm-semantics.md](docs/rhythm-semantics.md) | rhythm values and algebra |
| [docs/pitch-harmony-spec.md](docs/pitch-harmony-spec.md) | pitch, chord, harmony, voicing |
| [docs/temporal-spec.md](docs/temporal-spec.md) | temporal IR and automation |
| [docs/audio-execution-spec.md](docs/audio-execution-spec.md) | audio execution and signal graph |
| [docs/audio-analysis-spec.md](docs/audio-analysis-spec.md) | analysis and loudness |
| [docs/semantic-model.md](docs/semantic-model.md) | semantic model |
| [docs/design-decisions/](docs/design-decisions/) | ADR-0001 … ADR-0035 |
| [docs/reports/](docs/reports/) | release audits and regression reports |
| [docs/technical-debt.md](docs/technical-debt.md) | known debt and postponed work |
| [docs/roadmap/production-readiness.md](docs/roadmap/production-readiness.md) | production-readiness checklist |
| [theory/v1/interface.json](theory/v1/interface.json) | theory claims ↔ implementation evidence |

## Example pieces

The `projects/` directory contains full-length works written entirely in MPL, with
analysis notes and mastering scripts:

| Project | Notes |
|---|---|
| [vesperline](projects/vesperline/NOTES.md) | narrative artcore, 184 BPM, F♯ minor, 3:31 — 24 tracks, 935 clips, 4/4 + 7/8 |
| [lumenfall](projects/lumenfall/NOTES.md) | "piano pretending to be a band", 188 BPM, F♯ minor, 3:10 — 10 piano tracks, 5,371 notes |
| [faultline](projects/faultline/NOTES.md) | bass music, 150 BPM, F minor, 2:32 — 18 tracks, 8 bars of 7/8 |

The composition notes for each piece record the narrative contract, section map, mix
decisions and measurement results, so the program and the intent can be read together.

Rendered audio is not committed (see [`.gitignore`](.gitignore)); rebuild it with `mplc`:

```sh
build/Release/mplc build projects/vesperline/vesperline.mpl -o out/vesperline
```

`examples/` holds shorter, faster-to-build programs used by the tests and by MPL Studio's
example browser.

## Creating music with an agent

The language is only one part of making a piece. If you are asking an AI agent (or a
human) to compose, arrange or produce in MPL, start with
[`playbook/README.md`](playbook/README.md). The playbook supplies:

- a staged workflow with gates (`brief → design → motif → composition → arrangement →
  production → evaluation`);
- verified idioms and a current language card, because the frozen `lcp/` fixtures
  describe language 0.3.0;
- role cards that separate composing, arranging, engineering and criticism;
- `playbook/tools/mpl_report.py`, which compiles a program and prints a symbolic digest
  (form, material reuse, derivation, ranges, density, harmony, audio analysis);
- a worked 16-bar example in [`playbook/works/demo-artcore/`](playbook/works/demo-artcore/).

The repository-level agent contract is [`AGENTS.md`](AGENTS.md). The playbook is
optional for language/compiler work; it is the required route for music creation.

## Paper and theory

The accompanying manuscript, **Unified Theory of Programmable Music Production
(UTPMP)**, formalises the representation, lifecycle, compilation-fidelity and
verification model that MPL implements:

- [docs/papers/UTPMP-technical-report.docx](docs/papers/UTPMP-technical-report.docx)
  — **technical report** (research draft + preprint): main text (16 chapters) with a
  terminology/symbol table, a D/T index, and a claim–evidence–maturity table; the
  appendix is the V0.1–V1.0 + audit version archive
- [docs/papers/UTPMP-full-research-manuscript.docx](docs/papers/UTPMP-full-research-manuscript.docx)
  — the archived pre-report manuscript, kept for version comparison
- [docs/papers/MPL-programmable-music-production.docx](docs/papers/MPL-programmable-music-production.docx)
  — short paper on selective editing and edit equivalence
- [docs/papers/README.md](docs/papers/README.md) — papers index, bibliography and citation formats

The theory is not a claim that the implementation is complete: each claim is recorded
in [theory/v1/interface.json](theory/v1/interface.json) with its conformance status,
evidence and known counterexamples.

## Scope and limitations

MPL deliberately stays bounded; "programmable" does not mean "Turing-complete".

- No general recursion or unbounded loops; iteration is bounded and explicit.
- No plugin host and no real-time DAW integration; the reference backend is offline.
- MIDI export is 16-channel and quantises expression timing to ticks (a warning is emitted).
- The audio backend is a reference implementation, not a low-latency engine.
- Harmony timelines, voice-leading, modules and the standard library are minimal by design.
- The experiment layer can call a model through an optional adapter, but no model is
  required to build, run or test MPL.

See [docs/technical-debt.md](docs/technical-debt.md) and
[docs/roadmap/production-readiness.md](docs/roadmap/production-readiness.md) for the
current, itemised status.

## Citation

If you use MPL or the theory in academic work, see [CITATION.cff](CITATION.cff).

## License

Source code is released under the [GNU General Public License v3.0 or later](LICENSE)
(`GPL-3.0-or-later`). Documentation, specifications and the manuscript are released
under [CC BY 4.0](docs/LICENSE-docs.md). Third-party components are listed in
[docs/third-party.md](docs/third-party.md); the third-party papers in
`docs/papers/*.pdf` keep their original publisher licences.

Using MPL to produce music places no licence obligation on that music.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Security reports: [SECURITY.md](SECURITY.md).
