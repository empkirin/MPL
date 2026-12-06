# Security policy

MPL is a local, offline-first toolchain. It has no server component, no user
accounts, and no telemetry. The `mpl_experiment` layer can call an external model
endpoint, but only when you ask it to and only if a provider key is configured.

## Supported versions

| Version | Supported |
| --- | --- |
| `0.5.x` (current beta) | yes |
| `0.4.x` and older | no |

## Reporting a vulnerability

Please **do not** open a public issue for a security problem. Report it privately
through GitHub's [private vulnerability reporting](https://github.com/lcr-yeyan/MPL/security/advisories/new)
(Security → Advisories → Report a vulnerability).

Include:

- affected version (`mplc --version`) and platform,
- a minimal reproducer (a `.mpl` file plus the exact command), if applicable,
- impact: what an attacker could achieve, and what privileges they would need.

You can expect an acknowledgement within about a week. Because this is a
single-maintainer research project, please allow reasonable time before public
disclosure; a fix will be released as a patch version and credited unless you ask
otherwise.

## Scope

In scope:

- memory-safety issues in the compiler, audio backend or WAV/MIDI writers when
  processing a hostile `.mpl` file or a hostile WAV input (`mplc analyze`);
- path traversal or arbitrary file write through a program, module path, export
  target, or MPL Studio's local bridge;
- injection or command execution through the Studio bridge
  (`web/server/index.mjs`);
- secrets leaked into logs, reports or generated manifests.

Out of scope:

- the fact that MPL programs are programs: a `.mpl` file is code you chose to
  compile. Build and analyse untrusted scores in a sandbox.
- resource exhaustion from a deliberately huge but well-formed score (bounded
  execution limits produce diagnostics rather than being a vulnerability);
- vulnerabilities in third-party dependencies that are already fixed upstream,
  unless MPL pins an affected version without a workaround;
- the Tauri installers being unsigned in local builds (documented limitation).

## Handling untrusted input

The reference toolchain does not sandbox `.mpl` programs. If you run a service
that compiles user-submitted scores, run `mplc` as an unprivileged user with
resource limits, and set the output directory to a writable scratch path.
