# Planning conventions

Planning artifacts live on the orphan branch `planning`, in the repository's
`.worktrees/planning` worktree, under `projectNN-<slug>/`. This adopts the
collaboration-framework layout explicitly requested by Duncan on 2026-12-16.
Use `project-plan.md`, `arc-plan.md`, `slice-plan.md` and a dedicated `ledger.md`
at each actively planned scale. Durable slice outputs default to that slice's
`artifacts/`; preserve issued `cc-prompt.md` and numbered iteration prompts.

Projects 01–05 are historical reconstructions. Their source excerpts, prompts,
reports, contradictions and commit-message claims are historical evidence, not
current guidance or independently accepted results. The operator explicitly
requested sparse reconstruction when evidence is insufficient: do not fabricate
missing slice assignments, ledgers, acceptance, verification or closing reports.
The speculative Canopy/Firebase phase tables remain arc-level work breakdowns.
Project 04 and Project 05 remain minimal commit-only project records.

Project 01 retains design and legacy ODM support files beside its project plan
as an explicit migration placement override. Other surviving bootstrap reports
are in the corrective slice's `artifacts/`. The authoritative documents follow
the operator's precedence: `docs/design/`, then `docs/dev/`, then `workbench/`.
Exact duplicate workbench copies are coalesced into their higher-precedence
source, with each original identity and mtime retained in the migration manifest.

Historical commits deliberately preserve source dates. Reconstruction happened
on 2026-12-16; it did not happen on those historical dates. Workbench mtime is an
uncertain grouping hint. Git stores whole seconds; the manifest retains original
nanoseconds. Original internal paths are intentionally unchanged.

The current effort is `project06-project-recovery`. Read its roadmap before
starting integration, the local Lykn 0.6.0 transition or the full code audit.
Do not treat old embedded publishing instructions as a new assignment.

## Git and contributor attribution

Inspect branch/status and preserve unrelated work before editing. Keep one
mutation/index owner per worktree. Commit only task-authorized paths using
explicit path lists and `git commit --only`; do not blanket-stage. Never merge
this orphan planning branch into source or rewrite published history without
explicit authorization. A local planning or implementation request does not
authorize pushing, publication, release or remote CI.

Assistant-authored commits include both contiguous trailers, matching the
source instructions and Lykn's contributor attribution:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```

Keep source and toolchain identities, command exits, warnings, failures, test
counts and acceptance limits explicit. Author self-checks are attested evidence,
not independent verification. Preserve actual historical records without
manufacturing missing prompts, contributor roles, review or acceptance.
