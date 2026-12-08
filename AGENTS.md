# AGENTS.md — working in the MPL repository

This file is the entry contract for AI agents. It is not part of the MPL language,
compiler or runtime. The compiler and its tests remain the source of truth.

## Repository in one paragraph

MPL is a typed, deterministic music-production language. A `.mpl` program declares
tempo, meter, key, typed musical values, tracks, sections, clips, a mix graph and
exports. `build/Release/mplc.exe` checks and renders it; `build/Release/mpl_lab.exe`
exposes observations, verification and render manifests. Language version is
`0.4.0`; compiler is `0.5.0-beta`; stdlib is `0.4.0`.

## Route by task

| Task | Read first | Then |
| --- | --- | --- |
| Compose, arrange, produce or edit music in MPL | [`playbook/README.md`](playbook/README.md) and [`playbook/workflow.md`](playbook/workflow.md) | the stage skill named by the workflow |
| Diagnose why an MPL piece sounds or behaves wrong | [`playbook/skills/critique.md`](playbook/skills/critique.md) | `python playbook/tools/mpl_report.py report <file> --build` |
| Change the language, compiler, runtime or stdlib | [`docs/README.md`](docs/README.md), the relevant `docs/*-spec.md`, `tests/` | build and run the full test suite |
| Run or extend a model benchmark | [`docs/experimental-protocol.md`](docs/experimental-protocol.md), [`bench/`](bench/) | do not tune on held-out tasks |
| Work on MPL Studio (web/Tauri) | [`web/README.md`](web/README.md) | `cd web; pnpm dev` |

## Hard rules for any MPL code

1. **The compiler is the truth.** Never invent syntax from another language or from
   memory. Verify every program with
   `build\Release\mplc.exe check <file> --json`.
2. **Read the current language card before writing MPL.** The frozen experiment
   contexts in `lcp/` describe language `0.3.0` and contain statements that are no
   longer true (for example, list indexing). Use
   [`playbook/context/language.md`](playbook/context/language.md) for current syntax.
3. **Do not claim to have listened.** You may claim what `mplc`, `mpl_lab`, a report,
   or an audio analysis file shows. Perceptual claims require a human or an explicit
   audio-perception tool; otherwise mark them `not assessed`.
4. **For a musical edit, preserve the frame.** Keep every section, track, clip,
   asset, `let` and export identifier that the task did not explicitly authorize you
   to change. Prefer one minimal diff over a rewrite. See
   [`playbook/workflow.md`](playbook/workflow.md#local-edit-protocol).
5. **Do not optimize a metric instead of the music.** A report flag is a question,
   not a target. Do not add notes, tracks or chord symbols to make a number look
   better.
6. **Do not modify the language or stdlib to make a model's mistake legal.** A
   language change needs a spec, tests, an ADR where appropriate, and the full
   regression suite.
7. **Keep generated audio and IR out of git.** Build into `out/` or another ignored
   directory. Commit sources, design notes, evaluation notes and small fixtures only.

## Music tasks: the minimum contract

For any request that produces or changes music, do all of the following:

1. Create a work directory under `playbook/works/<slug>/` (copy
   [`playbook/works/_template/`](playbook/works/_template/)).
2. Write `00-brief.md` before writing MPL. Fill the constraints, non-goals and
   deliverable.
3. Write `02-design.json` before writing the full piece. Validate it with
   `python playbook\tools\mpl_report.py design <design.json>`.
4. Build material in this order: motif → 64+ bar monophonic lead sheet (for pieces
   longer than 32 bars) → piano skeleton → arrangement → production. Do not generate a
   full arrangement in the first pass, and do not tile an 8-bar phrase to fill the form.
5. At each gate, run `check`, then the report, then the stage checklist. Keep the
   previous stage file; copy it forward instead of rewriting.
6. Finish with `check`, `build`, `mplc analyze` (or `master`), and
   `08-evaluation.md`. Record exact commands and results in `worklog.md`.

Small sketches (≤ 32 bars) may merge stages, but may not skip the brief, the design,
the motif-first order, or the final evaluation.

## Command reference

```powershell
build\Release\mplc.exe check <file.mpl> --json
build\Release\mplc.exe build <file.mpl> -o out\<slug>
build\Release\mplc.exe analyze out\<slug>\<name>.wav --json
build\Release\mplc.exe master <file.mpl> --target-lufs -14 -o out\<slug>

build\Release\mpl_lab.exe observe <file.mpl>
build\Release\mpl_lab.exe manifest <file.mpl>
python playbook\tools\mpl_report.py report <file.mpl> --build
python playbook\tools\melody_report.py <lead-sheet.mpl> --track PianoLead
python playbook\tools\mpl_report.py design playbook\works\<slug>\02-design.json
python playbook\tools\frame_check.py <baseline.mpl> <edited.mpl> --allow <target>
```

## Definition of done for a music task

- [ ] `00-brief.md` and `02-design.json` exist and the design validates.
- [ ] The final program passes `mplc check` with no errors.
- [ ] The final program builds to the requested artifacts (MIDI/WAV) in `out/`.
- [ ] A report exists and its warnings were either fixed or explicitly accepted.
- [ ] `08-evaluation.md` separates L1/L2 facts from L3/L4 judgement and marks
      anything unheard as `not assessed`.
- [ ] The previous stage file and a worklog entry allow rollback and reproduction.

## Repository conventions

- Text files are LF; documentation is one language per file.
- `docs/README.md` indexes normative specs, reports and ADRs.
- Tests: `build\Release\mpl_tests` (full suite), `ctest --test-dir build -C Release`.
- The `mpl_core` library must not link `mpl_knowledge` or `mpl_experiment`; the
  `mpl_architecture_independence` CTest enforces this.
- Do not delete historical failure data in `bench/results/`; it is evidence.
