# Reconcile smoke branches and stash

Status: integrated/self-checked; independent acceptance remains open. The
workspace-build/semantic gaps recorded here were resolved subsequently by
Arc 03 at e47f09e; its fresh evidence is linked from the project roadmap.
Direct assignment: Duncan's Arc 02 request on 2026-12-16.
Current source base: `f9af823eefc9ae9518fd3e4b118ff7323f626fd8` on `main`.
Planning home: orphan `planning` at `.worktrees/planning`. No unrelated changes
were present. Sofie is the mutation/index owner for both worktrees.

## Source contract and intended behavior

Fresh `git fetch --all --tags` found no new commits. Origin is the only remote.
The four non-main remote branches are aliases of two commits:

- `origin/audit/0.6.0-reaudit` and
  `origin/smoke/0.5.2-registry-pinned` point to
  `1daaa1edb6a1934c970d6baf6d7102c0fa8685a8`.
- `origin/smoke/0.6-slice05-import-by-specifier` and
  `origin/smoke/link-current-testing` point to its child
  `e60af9dfef679e9aa83fdcd140a3b283ffa04112`.
- `stash@{0}` is `54425c81f3d24b3b3fe7af065e5ddd5755dd32c7`, with
  original base db4d7bd and index parent 3acb18b. It has only `.gitignore`
  and `odm.toml`; staged and worktree trees agree and there is no third
  untracked-files parent.

Before: tests use `../escape.js`, `../render.js`, `../void-elements.js`;
those paths resolve relative to generated test output, not the built package.
After: use `mycl-html/<module>.js` and the root import-map key
`mycl-html/` mapped to `./target/lykn/build/mycl-html/`.
Retain `(import-macros "testing" ...)` and the existing local `lang/`,
`testing`, `testing/`, and astring entries. No registry 0.5.2 pin is needed.

Changes are confined to `project.json` and the three existing HTML test files.
No assertions or runtime library behavior change. Stash ignore patterns are
already covered by current rules (`dist` also covers root `/dist`); the exact
ODM config survives on planning. Do not reapply or drop the stash. Preserve all
old branch refs and commits as historical experiment evidence.

## Method and meaningful checks

1. Record complete branch/stash review and each disposition in
   `artifacts/review-and-disposition.md`, using immutable source IDs.
2. Establish baseline with the existing local 0.6.0 CLI: `lykn build`, then
   `lykn test packages/mycl-html/tests/`. Preserve any actual failure.
3. On `codex/reconcile-outstanding-work`, cherry-pick e60af9d with `-x`,
   resolving only test-header/config context if necessary. Confirm final
   project config adds only the self-package key; no registry pins are imported.
4. Build and run the complete existing suite through the actual CLI. Check
   changed test source with `lykn check` and `lykn lint`. Count selected tests
   and inspect generated imports. Do not replace assertions or mock the tools.
5. Compare the integration diff to the original July fix, confirm excluded May
   experiment and stash changes have written dispositions, and verify protected
   refs/stash and migration source files remain intact.
6. Fast-forward local main to the checked task branch. Recheck final identity,
   clean state, committed diff and affected behavior, then record the outcome.

Tool inputs are explicitly identified in the arc plan and report. No Lykn owner
checkout files are edited; generated output/cache stay under Mycelium `target/`.
No new tests are necessary for an import-only fix; the existing 43-test suite
exercises the actual compiler-to-built-package resolution boundary. If runtime
prerequisites prevent execution, record that concrete limit rather than claim
the historical 43-pass result as fresh evidence.

Artifacts: `artifacts/review-and-disposition.md` contains source inventory,
dispositions and review conclusions; `artifacts/validation.log` retains real
validation observations and their exits. Current plans/ledgers and close records
remain at their canonical scales. The direct user instruction is the assignment;
no new CC prompt or fictional contributor handoff is issued.

## Acceptance and boundaries

The sibling ledger defines delivery. The current user explicitly authorizes
local integration; remote publication/push is excluded. Author checks do not
constitute independent review. Retain acceptance limits in the close records.
Arc 03 owns consistent local Lykn build selection and Makefile/workflow
modernization. Arc 04 owns full code-audit findings and any separately scoped
repair decisions.

## Assignment history

- 2026-12-16: Direct Arc 02 assignment; current slice opened after fresh fetch
  and source/guide inspection. No additional model, reviewer or prompt issued.
- 2026-12-16: ffd935e imported the complete useful July delta, retained local
  aliases, and was fast-forwarded into main. The existing suite passed 43/43
  on candidate and main; source lint passed all three changed files. Full
  workspace build and native semantic checks did not pass, due to the existing
  relative macro alias. Exact observations, dispositions, source/tool identities
  and remaining Arc 03 checks are recorded in the artifact report and log.
