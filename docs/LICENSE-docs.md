# Documentation licence

Copyright (C) 2026 lcr-yeyan and the MPL contributors.

Except where otherwise noted, the **documentation and scholarly material** in this
repository is licensed under the **Creative Commons Attribution 4.0 International
License (CC BY 4.0)**.

This covers, at minimum:

- every `*.md` file under `README.md`, `docs/`, and `theory/`;
- the specifications in `docs/` (`language-spec.md`, `operator-spec.md`, …);
- the architecture decision records in `docs/design-decisions/`;
- the audit, regression and experiment reports in `docs/reports/`;
- the manuscript files in `docs/papers/` authored by this project
  (`UTPMP-full-research-manuscript.docx`, `MPL-programmable-music-production.docx`);
- the music knowledge catalog in `knowledge/` and the theory-to-engineering
  registry in `theory/`.

You are free to share (copy and redistribute the material in any medium or format)
and to adapt (remix, transform, and build upon the material) for any purpose, even
commercially, provided that you give appropriate credit, provide a link to the
licence, and indicate if changes were made.

Full licence text: <https://creativecommons.org/licenses/by/4.0/legalcode>
Human-readable summary: <https://creativecommons.org/licenses/by/4.0/>

Suggested attribution:

> lcr-yeyan and the MPL contributors, *MPL — Music Production Language* and
> *Unified Theory of Programmable Music Production*, 2026,
> <https://github.com/lcr-yeyan/MPL>, CC BY 4.0.

## What is *not* covered

| Material | Licence |
| --- | --- |
| Source code (`src/`, `include/`, `tools/`, `tests/`, `web/`, build scripts) | GPL-3.0-or-later — see [`LICENSE`](../LICENSE) |
| Third-party papers in `docs/papers/*.pdf` | Original publisher or author licence; see [`docs/papers/README.md`](papers/README.md) |
| `@breezystack/lamejs` (bundled MP3 encoder) | LGPL-3.0; see [`docs/third-party.md`](third-party.md) |
| UI Moments motion patterns | MIT; see [`docs/third-party.md`](third-party.md) |
| Music rendered from the example programs | The licence you choose for your own work; the programs that generate them are GPL-3.0-or-later |

The third-party PDFs are included as a reading list for the project's literature
review. They are **not** relicensed by this repository, and CC BY 4.0 does not apply
to them.

## Code licence in one line

If you distribute a modified version of the MPL compiler, runtime, standard library
or MPL Studio, you must release your modifications under the GPL-3.0-or-later. Using
MPL to produce music does not place any licence obligation on the music itself.
