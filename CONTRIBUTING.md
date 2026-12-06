# Contributing to MPL

Thanks for taking a look. MPL is a research-oriented reference implementation, so
the most useful contributions are precise ones: a failing case, a clarified
semantic rule, or a test that pins down behaviour.

## Before you start

- Read [`README.md`](README.md) for the project shape and
  [`docs/language-spec.md`](docs/language-spec.md) for the normative language.
- For anything that changes observable behaviour, open an issue first. MPL
  distinguishes *implementation approximations* from *contracts*; a change that
  alters a contract needs a design decision record (see
  [`docs/design-decisions/`](docs/design-decisions/)).
- By contributing you agree to license your contribution under the same terms as
  the file you touch: **GPL-3.0-or-later** for code, **CC BY 4.0** for documentation.

## Build and test

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --target mplc mpl_tests
build/Release/mpl_tests
```

On Windows the binaries land in `build/Release/`; on single-config generators use
`cmake --build build`.

Tests use a small in-tree harness (`tests/TestHarness.hpp`), not a third-party
framework. A test is `MPL_TEST(Name) { ... }`; assertions are `MPL_CHECK`,
`MPL_CHECK_EQ`, `MPL_CHECK_NEAR` and `MPL_CHECK_THROWS`. Register a new test file
in `MPL_TEST_SOURCES` in `CMakeLists.txt`.

## What a good change looks like

1. **A test that fails before the change.** Bug fixes should come with a regression
   test; new operators need tests for the contract, the boundary conditions and at
   least one diagnostic.
2. **An updated specification.** If the language surface changes, update
   `docs/language-spec.md` (and `docs/grammar.ebnf` if syntax changes) in the same
   change. The spec is normative: code that disagrees with it is the bug.
3. **Golden artifacts regenerated deliberately.** `mpl_tests --update-golden`
   rewrites `tests/golden/`; review the diff. A golden change must be explainable.
4. **No new dependency in the core.** `mpl_core` builds against the C++20 standard
   library only. `mpl_architecture_independence` (CTest) enforces that the core
   never links the knowledge or experiment layers.
5. **Determinism preserved.** Same program + assets + environment must produce the
   same output. Randomness must be seeded and recorded; no wall-clock or
   address-dependent behaviour in the compiler or reference backend.

## Style

- C++20, no exceptions used for control flow in the compiler path.
- Diagnostics are data (`code`, span, message, severity), not `printf`.
- Prefer an explicit `UnsupportedPolicy` outcome over silently approximating a
  backend capability.
- Chinese and English are both acceptable in docs; keep a single language per
  document. Code comments are English.

## Reporting a problem

For a wrong render or a compiler crash, include:

- the smallest `.mpl` file that reproduces it,
- the exact `mplc` command and full output (stderr included),
- `mplc --version` output and your platform,
- for audio issues, the render settings (`--sample-rate`, `--block-size`, `--tail`).

Security issues: see [`SECURITY.md`](SECURITY.md) instead of opening a public issue.
