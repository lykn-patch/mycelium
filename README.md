# Mycelium planning

This is the orphan `planning` branch, checked out at
`/Users/oubiwann/lab/lykn/mycelium/.worktrees/planning`.

| Project | Scope | Evidence / status |
| --- | --- | --- |
| [01 — Framework foundations](project01-framework-foundations/project-plan.md) | Architecture and initial package bootstrap | April architecture, implementation prompt, bootstrap reports and commits; historical partial implementation |
| [02 — Canopy conversion](project02-canopy-conversion/project-plan.md) | Production portal conversion study | April 22 study; nine explicit phases reconstructed as arcs; proposal only |
| [03 — Firebase authentication](project03-firebase-auth/project-plan.md) | Firebase/Deno/Lykn integration study | April 22 study; six explicit phases reconstructed as arcs; proposal only |
| [04 — Registry smoke](project04-registry-smoke/project-plan.md) | Published 0.5.2 downstream smoke test | May 10 commit only; transient branch with an explicit do-not-merge warning |
| [05 — Build-output smoke](project05-build-output-smoke/project-plan.md) | Test imports against built package output | July 23 scratch acceptance commit only; inherits Project 04 registry pins |
| [06 — Project recovery](project06-project-recovery/project-plan.md) | Planning migration, integration, local Lykn 0.6.0, full audit and reactive-app direction | Arcs 01–03 delivered/self-checked; Arc 04 CDC+CC diagnosis recorded; Arc 05 vision research and proposed Arcs 06–09; no audit fixes or reactive runtime yet |
| [07 — Full stack](project07-full-stack/project-plan.md) | Lykn/Turso app, Chapter39, developer tooling and Mycelium consumer feedback | Original evidence preserved;35-check HTTP/storage PoC and local plugin dispatch pass; nine-arc roadmap and chapter draft; browser/deployment/source acceptance open |

The numerical IDs identify reconstructed bodies of work; they are not old ODM
document numbers, release numbers or a claim of historical project numbering.
Project 01 spans the broad framework design and the subsequent bootstrap.
Projects 02 and 03 are separate application/authentication outcomes, not proof
that Canopy or a Firebase library was implemented here. Separate May and July
experiments had different purposes and survive only as commit evidence.

The [migration manifest](project06-project-recovery/arc01-planning-migration/slice01-historical-reconstruction/artifacts/migration-manifest.json)
maps all 12 input records, source hashes, exact excerpt extents, duplicate
dispositions, Git origins and workbench mtimes. It exists to verify no content
was lost when splitting and retiring the old files. The companion verifier also
checks the 38 historical output files and their creation dates.

```sh
python3 project06-project-recovery/arc01-planning-migration/slice01-historical-reconstruction/artifacts/verify-migration.py
```

Preserved source material may contain stale technical assertions, proposed
guidance, contradictions and obsolete internal paths. Those have not been
rewritten. Reconstruction and structural self-checks do not establish historical
acceptance, current correctness, registry publication or a completed code audit.
