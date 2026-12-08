# MPL Documentation

This is the entry point for the documentation set. The **normative** documents are the
language and execution specifications; everything else is design rationale, evidence,
or history.

Start here if you are new: [`../README.md`](../README.md) → this page →
[`language-spec.md`](language-spec.md) → [`../examples/`](../examples/).

## How to read this documentation

Documents carry a status in their header. The statuses mean:

| Status | Meaning |
| --- | --- |
| **实现规范 / implementation spec** | describes what the code does today; code that disagrees is a bug |
| **正式版 / Final** | frozen for that language version; later changes need a new version |
| **beta / alpha / rc** | current or historical pre-release surface; may change |
| **V0 / 草案 / draft** | design proposal; not necessarily implemented |
| **规范 / contract** | an interface obligation, with or without full enforcement yet |

Version numbers refer to the *language* version (`0.4.0`), not the compiler
(`0.5.0-beta`) — see [`../stdlib/manifest.json`](../stdlib/manifest.json) for the
authoritative triple. When a document and the compiler disagree, the compiler and its
tests are the current truth and the document should be updated.

## 1. Language and core semantics

| Document | Status | Contents |
| --- | --- | --- |
| [language-spec.md](language-spec.md) | V0.3.0 Final | the normative language specification: objects, timing, sections, exports |
| [grammar.ebnf](grammar.ebnf) | — | grammar |
| [type-system.md](type-system.md) | V0.1.0 | types, units, domains; soundness rules |
| [operator-spec.md](operator-spec.md) | Core v0.0.3 | operator semantics, purity, units |
| [frontend-architecture.md](frontend-architecture.md) | V0.1.0 | lexer → parser → symbols → sema → lowering |
| [module-spec.md](module-spec.md) | V0.3.0 Final | minimal module system and linking |
| [collection-semantics-spec.md](collection-semantics-spec.md) | V0.5.0-beta | list indexing, slicing, comprehensions |
| [tie-performance-continuity-spec.md](tie-performance-continuity-spec.md) | V0.5.0-beta | `tie` across boundaries |
| [random-stream-contract.md](random-stream-contract.md) | V0.3.0-beta | seeded, versioned random streams |

## 2. Music domains

| Document | Status | Contents |
| --- | --- | --- |
| [meter-map-spec.md](meter-map-spec.md) | V0.3.0-beta | meter map, anchored durations, non-uniform grouping |
| [rhythm-semantics.md](rhythm-semantics.md) | V0.3.0-beta | `Rhythm` values, rhythmic algebra, common period |
| [pitch-harmony-spec.md](pitch-harmony-spec.md) | V0.3.0 Final | pitch, key, chord, harmony timeline, voicing |
| [voice-relations-spec.md](voice-relations-spec.md) | V0.3.0 Final | cross-voice onset relations, bounded voice leading |
| [temporal-spec.md](temporal-spec.md) | Core v0.0.3 | Temporal IR, curves, automation, modulation |
| [semantic-model.md](semantic-model.md) | Core v0.0.3 | what Music IR / Production IR do and do not carry |

## 3. Audio, instruments and production

| Document | Status | Contents |
| --- | --- | --- |
| [audio-execution-spec.md](audio-execution-spec.md) | V0.2.0-beta | execution plan, signal graph, latency, tail, policy |
| [audio-analysis-spec.md](audio-analysis-spec.md) | V0.2.0 | loudness, true peak, spectral analysis |
| [audio-and-production-theory.md](audio-and-production-theory.md) | V0.2.0 | analysis ↔ production feedback model |
| [effects.md](effects.md) | — | processor set and declaration model |
| [instrument-library.md](instrument-library.md) | — | physical-model instrument bank |
| [vital-synth.md](vital-synth.md) | — | wavetable synth |
| [bowed-strings.md](bowed-strings.md) | — | waveguide bowed-string model |

## 4. Verification, evidence and experiments

| Document | Status | Contents |
| --- | --- | --- |
| [observation-registry-spec.md](observation-registry-spec.md) | V1 | the observation layer that all verification is relative to |
| [semantic-delta-spec.md](semantic-delta-spec.md) | V0 | semantic difference and its coverage |
| [frame-contract-spec.md](frame-contract-spec.md) | V0 | authorization frames for edits |
| [trusted-render-artifacts.md](trusted-render-artifacts.md) | V0 | hashed render manifests |
| [flat-event-baseline-spec.md](flat-event-baseline-spec.md) | V0 | the flat-event baseline used for representation comparisons |
| [task-requirement-spec.md](task-requirement-spec.md) | V0.5.0-alpha | structured task requirements |
| [task-verification-spec.md](task-verification-spec.md) | V1 | target / keep / scope / validity judgements |
| [executable-contracts-spec.md](executable-contracts-spec.md) | V0.5.0-beta | contract verification against observations |
| [experimental-protocol.md](experimental-protocol.md) | V0.4.0-rc | frozen protocol for model experiments |
| [benchmark-generalization-spec.md](benchmark-generalization-spec.md) | V0.4.0-rc | held-out and generalization rules |
| [statistical-reporting-spec.md](statistical-reporting-spec.md) | V0.4.0 Final | how results are reported |

## 5. Knowledge, models and co-creation

| Document | Status | Contents |
| --- | --- | --- |
| [music-knowledge-spec.md](music-knowledge-spec.md) | V0.5.0-alpha | knowledge units as typed metadata |
| [knowledge-registry-spec.md](knowledge-registry-spec.md) | V0.5.0-alpha | catalog, schema, manifest |
| [knowledge-resolution-spec.md](knowledge-resolution-spec.md) | V0.5.0-alpha | resolving requirements against the registry |
| [knowledge-contract-spec.md](knowledge-contract-spec.md) | V0.5.0-alpha | pre/post/invariant contracts |
| [adaptive-context-spec.md](adaptive-context-spec.md) | V0.5.0-alpha | context packs and their cost assumptions |
| [model-adapter-spec.md](model-adapter-spec.md) | V0.4.0-rc | provider-agnostic adapter |
| [model-accessibility-spec.md](model-accessibility-spec.md) | V0.4.0-rc | what a model can reach, and how it is measured |
| [synthesis-harness.md](synthesis-harness.md) | V0.4.0-alpha | experiment harness |
| [bounded-repair-spec.md](bounded-repair-spec.md) | V0.4.0-rc | bounded generate–verify–repair loop |
| [mpl-lcp-spec.md](mpl-lcp-spec.md) | v1.1 | Language Context Package format |
| [mpl-bench-001.md](mpl-bench-001.md) | V0.4.0-alpha | benchmark task suite |

## 6. Theory ↔ engineering

| Document | Status | Contents |
| --- | --- | --- |
| [theory-engineering-interface.md](theory-engineering-interface.md) | v1 | how to read `theory/v1/interface.json` |
| [../theory/v1/interface.json](../theory/v1/interface.json) | — | the claim registry: status, evidence, counterexamples |
| [theory-boundaries.md](theory-boundaries.md) | V0.0.3 | what stays out of the core, and why |
| [../docs/papers/](../docs/papers/) | — | the UTPMP manuscript and literature list |

## 7. Project evidence and history

| Location | Contents |
| --- | --- |
| [reports/](reports/) | release audits, regression reports, architecture reviews |
| [roadmap/production-readiness.md](roadmap/production-readiness.md) | production-readiness checklist |
| [roadmap/model-agnostic-roadmap.md](roadmap/model-agnostic-roadmap.md) | model-agnostic architecture roadmap |
| [technical-debt.md](technical-debt.md) | known debt, itemised |
| [design-decisions/](design-decisions/) | ADR-0001 … ADR-0035 |
| [architecture/module-responsibility-matrix.md](architecture/module-responsibility-matrix.md) | module boundaries and test coverage |

## 8. Composition studies and example write-ups

These document the full-length pieces in [`../projects/`](../projects/) and the
longer examples. They are honest engineering notebooks, not papers.

| Document | Piece |
| --- | --- |
| [vesperline.md](vesperline.md) | Vesperline — 3:31 narrative artcore |
| [aetherglass.md](aetherglass.md) | Aetherglass — 5-minute artcore |
| [prismatica.md](prismatica.md) | Prismatica — 3-minute artcore |
| [refract.md](refract.md) | Refract — 191 BPM artcore |
| [asterism.md](asterism.md) | Asterism — melody-first artcore |
| [aftershock.md](aftershock.md) | Aftershock — clean-iteration artcore |
| [sunder.md](sunder.md) | Sunder — artcore with dubstep drums |
| [shatterlight.md](shatterlight.md) | Shatterlight — experimental theme |
| [intro-outro-study.md](intro-outro-study.md) | intro/outro pattern study |
| [drop-ab-test.md](drop-ab-test.md) | controlled drop A/B |

## 9. Creation playbook

The playbook is the model-agnostic route from a brief to a piece. It is not a language
spec; it is the working method around the language.

| Document | Status | Contents |
| --- | --- | --- |
| [../playbook/README.md](../playbook/README.md) | v0.1 | method, map and principles |
| [../playbook/workflow.md](../playbook/workflow.md) | v0.1 | stages, gates, local-edit protocol |
| [../playbook/context/language.md](../playbook/context/language.md) | v0.1 | current language 0.4.0 card and LCP corrections |
| [../playbook/context/idioms.md](../playbook/context/idioms.md) | v0.1 | verified patterns with intent |
| [../playbook/skills/critique.md](../playbook/skills/critique.md) | v0.1 | four-level evaluation |
| [reports/playbook-audit.md](reports/playbook-audit.md) | 2026-12-06 | why the playbook exists; evidence and next experiment |

## 10. Project policy

| Document | Contents |
| --- | --- |
| [LICENSE-docs.md](LICENSE-docs.md) | documentation licence (CC BY 4.0) and what it does not cover |
| [third-party.md](third-party.md) | third-party components and their licences |
| [licenses/](licenses/) | bundled licence texts |
| [papers/README.md](papers/README.md) | literature list, retrieval status, citation formats |
| [images/](images/) | figures used by the docs and the README |

## Conventions

- File names are lower-case kebab-case; `*-spec.md` is a normative interface,
  `ADR-*.md` is a decision record, `*.md` in `reports/` is dated evidence.
- Documents are written in Chinese or English, one language per document. Code
  identifiers and file paths are never translated.
- Do not edit a **Final** spec to match new code: add a new version or an ADR.
