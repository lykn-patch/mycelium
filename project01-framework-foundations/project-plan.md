---
project: project01-framework-foundations
status: historical-partial
depends-on: []
blocks: []
related: ["project02-canopy-conversion", "project03-firebase-auth", "project04-registry-smoke", "project05-build-output-smoke"]
---

# Framework foundations and initial packages

> Historical reconstruction made 2026-12-16 from `docs/design/01-draft/0001-mycelium-framework-architecture.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The surviving architecture establishes Mycelium as a server-first Lykn web framework with islands, Hiccup data, route ADTs, fine-grained signals, zero runtime dependencies and a runtime-plus-router budget of at most 10 KB min+gz. The complete higher-precedence design is [framework-design.md](framework-design.md). Its YAML says Draft while its body says Decided; that contradiction remains unresolved.

The April 22 [precursor](architecture-precursor.md) has the same design body except its title and date. The tracked April 24 version governs. References to future DD-26 through DD-32 do not establish that those documents were written. No detailed arcs have been fabricated for the unimplemented framework packages.

| Arc | Recorded capability | Historical evidence / status |
| --- | --- | --- |
| [arc01-package-bootstrap](arc01-package-bootstrap/arc-plan.md) | Umbrella package and server-side HTML renderer, with tests and publishing | Original implementation prompt; subsequent implementation commits. Delivery and registry acceptance have not been reverified. |

The source defines future package roles for core, HTML, router, server, state, compiler, dev and test. These remain architecture intent, not reconstructed execution plans. Canopy conversion and Firebase authentication have their own project records because their studies describe separate application and integration outcomes.

Historical workflow/model assignments and formal acceptance are unknown. Claude co-authorship in commit messages is preserved as reported evidence. No independent-verification or closing records are invented. The initial package definition of done is transcribed in the bootstrap slice ledger; there was no surviving project-wide acceptance ledger.

Project-level legacy support-file placement is a migration override: `framework-design.md`, `architecture-precursor.md`, `legacy-odm-index.md` and `legacy-odm-config.toml` retain architecture and ODM provenance. The config and generated index are inert historical records, not planning entrypoints. The misleading Oxur/ECL/Fabryk labels in those originals are preserved.

## Version history

- 2026-12-16: Reconstructed from the tracked architecture and initial-workspaces prompt. Source-date commits preserve chronology; no historical acceptance is inferred.
