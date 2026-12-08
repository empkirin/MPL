# Worklog — <piece>

Record what was done, not just what was intended. One line per pass is enough; add the
commands that matter.

## Setup

- Work directory: `playbook/works/<slug>/`
- Compiler: `build/Release/mplc.exe` version `<mplc --version>`
- Language / stdlib: `<0.4.0 / 0.4.0>`
- Started: `<YYYY-MM-DD HH:MM>`

## Passes

| # | Role | Input | Output | Gate | Notes |
| ---: | --- | --- | --- | --- | --- |
| 1 | producer | user brief | `00-brief.md` | G0 | |
| 2 | producer | brief | `02-design.json` | G2 | |
| 3 | composer | design | `04-motifs.mpl` | G3 | |
| 4 | engineer | motifs | `05-composition.mpl` | G4 | |
| 5 | arranger | composition | `06-arrangement.mpl` | G5 | |
| 6 | engineer | arrangement | `07-production.mpl` | G6 | |
| 7 | critic | final | `08-evaluation.md` | G7 | |
| 8 | librarian | all | `09-delivery.md` | G8 | |

## Commands that produced the final artifacts

```powershell
build\Release\mplc.exe check playbook\works\<slug>\piece.mpl --json
build\Release\mplc.exe build playbook\works\<slug>\piece.mpl -o out\<slug>
build\Release\mplc.exe analyze out\<slug>\piece.wav --json
python playbook\tools\mpl_report.py report playbook\works\<slug>\piece.mpl --build
```

## Decisions

| Date | Decision | Reason | Reversible? |
| --- | --- | --- | --- |
| | | | |

## Rollbacks

| From | To | Reason | What was kept |
| --- | --- | --- | --- |
| | | | |

## Open issues

- [ ] `<issue, owner, next step>`
