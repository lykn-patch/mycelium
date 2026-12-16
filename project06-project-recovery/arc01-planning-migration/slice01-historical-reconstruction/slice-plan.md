# Reconstruct historical planning

## Assignment and scope

Duncan's 2026-12-16 request in this chat is the direct assignment. Assess
`docs/design/`, `docs/dev/`, ignored `workbench/` and Git history, determine
historical project boundaries, then move/split the evidence into conventional
planning locations. Only after grouping, number and record the recovery project
with arcs for migration, integration, local Lykn 0.6.0 and the full code audit.

Original implementation/main baseline:
`ce1e6437130acc97820f4a588ae78209d9541bb8`. The initial checkout was clean;
the user's existing stash and remote-tracking branches are protected inputs.
Sofie owns mutations in this source checkout and planning worktree for this
migration. The planning branch was explicitly requested without the usual
`codex/` source-branch prefix and is orphaned, at `.worktrees/planning`.

This is retrospective documentation work. Preserve all source text and original
references; prefer higher-precedence duplicates. Do not infer closed projects,
successful publication, adopted proposals, detailed undocumented slice plans or
independent verification. New migration commentary is labeled as such. Reports
and proposals remain reports and proposals.

## Method and grouping

1. Enumerate tracked files, ignored workbench files, every reachable source
   commit/ref and the stash. No `crates/` or other local prompts survived.
2. Read all input documents, compare duplicate contents, and distinguish dates
   embedded in text, source author/committer dates and workbench mtimes.
3. Group framework/bootstrap work, Canopy, Firebase, May registry smoke and July
   built-output smoke as Projects 01–05; retain genuine ambiguity in their plans.
4. Split the Canopy/Firebase explicit phases into arc plans with full line
   coverage. Preserve the original implementation prompt unchanged at slice
   root. Keep commit-only evidence sparse. Do not fabricate issued prompts.
5. Commit the historical outputs on orphan `planning` in source-date order.
   Preserve author and committer dates separately where known. Coalesced files
   create no new duplicate output; their canonical target uses the tracked date.
6. After that reorganization, create Project 06's roadmap, mapping and structural
   verifier. These are current migration records, with current commit dates.
7. Reconstruct all original bytes from committed outputs and check creation
   dates before removing old tracked docs/config and ignored workbench inputs.
   Add source routing and ignore `.worktrees/`; commit that documentary source
   change locally. Leave source code, dependency pins and existing stash intact.

## Verification and evidence

Run `python3 artifacts/verify-migration.py` from this slice (or its full path
from elsewhere). It checks all 12 original records byte-for-byte, exact complete
non-overlapping source extents, all 38 historical output hashes and source dates,
the orphan branch, and the bounded source diff. Review all original source
hashes/mtimes before retirement. Check both worktrees with `git diff --check`
and confirm package/build/workflow files did not change. Runtime tests are not
required to prove documentary preservation; they belong to later source work.

Artifacts: `artifacts/migration-manifest.json` is needed for exact preservation,
source identity, duplicate disposition and date verification;
`artifacts/verify-migration.py` makes those checks repeatable after the originals
are retired. The self-check report records results and limitations without
claiming independent acceptance. No synthetic CC prompt or reviewer file is
created for work directly executed from this user request.

## Assignment history and status

- 2026-12-16: Direct user assignment; no separate contributor prompt issued.
  Historical grouping and migration executed before writing this retrospective
  record, in accordance with the request not to pre-plan the cleanup.
- Current: source/document migration self-checked; independent/Operator
  acceptance not asserted. Follow-on source integration, local toolchain changes
  and code audit are not executed by this slice.
