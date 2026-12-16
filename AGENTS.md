# Mycelium project context

Planning artifacts live on the orphan `planning` branch, in the worktree
`.worktrees/planning`, under `projectNN-<slug>/`, per the collaboration-framework
layout explicitly requested on 2026-12-16. Durable slice outputs default to the
owning slice's `artifacts/` directory. Start with that worktree's `README.md` and
`AGENTS.md`; the current recovery effort is `project06-project-recovery`.

The former ODM `docs/design/`, `docs/dev/`, root `odm.toml` and ignored workbench
planning records have been migrated there, preserving source evidence and dates.
Historical internal references intentionally remain unchanged. Projects 01–05
are retrospective records, with uncertainty and proposals preserved; they do not
establish implementation acceptance or authorize old embedded publish commands.

The recovery roadmap covers outstanding-work integration into main, a local
Lykn 0.6.0 build and a full code audit against
`/Users/oubiwann/lab/lykn/lang/skills/lykn/SKILL.md` and its guides. Read the
roadmap before starting that work. Preserve the user's existing stash and
unrelated changes.

## Git, attribution and worktree ownership

Inspect the live worktree list, branch, status and local changes before writing.
Give each mutable worktree one mutation/index owner. Use a dedicated
`codex/<task>` branch for implementation; keep `main` for integration, except
an explicitly authorized governance/documentation update. Never merge the
orphan planning branch into source.

Keep integration history linear. Rebase a divergent task branch onto the
verified target and revalidate; integrate with `git merge --ff-only`. Preserve
unrelated changes, existing evidence, original source refs and the user's stash.
Rewriting published history requires explicit authorization for the affected
ref and range. Do not infer permission to push, publish, release or trigger
remote CI from a local implementation request.

Inspect and stage only task-authorized paths. Use explicit path lists with
`git commit --only`; do not blanket-stage. Assistant-authored commits include
both contiguous trailers, matching Lykn's contributor attribution:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```

## Tooling and evidence

Consult the repository-owned Lykn skill and guides in the identified source
checkout/revision. Use the project-local Lykn CLI for normal build, check, lint,
format, test and staging operations. Building the CLI from its pinned source
with Cargo is toolchain bootstrapping, not a Mycelium application workflow.
Keep generated JavaScript, declarations, caches and staging under ignored
`target/`; do not hand-write generated package metadata or repair generated
output to hide a compiler defect.

Preserve command exits, warnings, failed attempts, unrun checks and actual test
counts. Source presence or syntax checks alone do not prove runtime behavior or
package contents. Author self-checks remain distinct from independent review;
do not invent reviewer acceptance or close records for work not performed.

Never silently inject `--allow-dirty`, `--force`, `--no-verify`, `--unsafe`,
`--skip-checks`, broader Deno permissions, or another safety-bypass option into
a wrapped tool. Satisfy the underlying gate or surface the concrete blocker;
do not weaken a gate to make a command appear successful.
