# <slug>

Copy this directory, not the demo, when starting a new piece.

1. Rename the directory to a short slug.
2. Fill `00-brief.md` before writing MPL.
3. Edit `02-design.json`, then validate:
   `python playbook/tools/mpl_report.py design playbook/works/<slug>/02-design.json`
4. For a piece longer than 32 bars, fill `01-phrase-table.md`, then write the
   monophonic `05-lead-sheet.mpl` and check it with `melody_report.py` before harmony.
5. Write the motif bank, then the composition, arrangement and production files.
6. Copy the last passing stage to `piece.mpl`; do not edit `piece.mpl` directly.
7. Put build artifacts in `out/<slug>/`, not here.
8. Finish with `08-evaluation.md` and `09-delivery.md`; update `worklog.md`.

The design file in this template is a working 16-bar placeholder. Replace every value;
do not keep the placeholder form unless it is actually your form.
