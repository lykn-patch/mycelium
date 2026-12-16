# CC assignment: complete Mycelium audit, no fixes

You are the fresh CC audit contributor in the Operator-requested CDC+CC workflow.
CDC is Sofie in the parent chat. Execute this initial diagnosis assignment,
return original reports and evidence, and do not repair source. The user has
explicitly requested this contributor dispatch; no model override or Autonomous
Mode was selected. Do not infer permission to recruit additional contributors.

## Baseline, authority and outputs

Repository: `/Users/oubiwann/lab/lykn/mycelium`, main at
`e47f09e12cfde87594ed41c98645cc7bd3d8248a`. Verify HEAD/status first. Source
tracked files must remain byte-identical. No Git mutations, source fixes,
format writes, version changes, dependency edits, pushes, messaging, CI triggers,
actual publishing, credential reads or safety bypasses. Do not use
`--allow-dirty`, fake CLIs, mocks, softened tests or generated-code hand repairs.
Inspect any command's real recipe before executing it.

Planning root: `/Users/oubiwann/lab/lykn/mycelium/.worktrees/planning`.
Your writable return directory is `/private/tmp/mycelium-arc04-audit-e47f09e/`.
Create it if absent. CDC owns planning mutations/index and copies your originals
unchanged into this slice's artifacts. You may own source generated output/cache
under `target/arc04-audit/` and normal `target/lykn/` during checks. CDC will not
mutate source or execute its build while you audit. Existing bin/ and staged
toolchain are read-only inputs. Keep the source Deno lockfile unchanged; if a
command unexpectedly changes it, stop and return the exact diff, do not commit
or quietly restore it. Use command-scoped DENO_DIR and XDG_CACHE_HOME under
target/arc04-audit/ if you need separate caches. Host Deno/Cargo paths are in
ignored Makefile.local; read it only for those non-secret tool paths.

Preserve `/Users/oubiwann/lab/lykn/lang` and its release worktree, source refs,
stash 54425c81f3d24b3b3fe7af065e5ddd5755dd32c7, and active untracked
`project07-full-stack/` in planning. Exclude Project 07 source/experiments from
this audit population. Htmx library implementation is a separate ongoing task.
No new htmx implementation or roadmap ownership here.

Write these date-prefixed outputs in your return directory, using user date
2026-12-16 (America/Chicago; verify date and record any host discrepancy):

- `2026.12.16-audit-index.md`: complete map, reading/intake record and source-cited
  contract readback, counts, coverage, limitations and every finding disposition.
- `2026.12.16-audit-results-lykn.md`: every owned Lykn source/test/public contract.
- `2026.12.16-audit-results-tooling.md`: Make/shell, JSON/lock, CI/publish YAML,
  docs, artifact/package and cross-tool contracts explicitly requested by user.
- `2026.12.16-audit-modernization-synthesis.md`: evidence-grounded repair themes,
  compatibility classification, owners and validation; no repairs performed.
- `2026.12.16-validation.log`: real observations, commands, exits, counts and
  meaningful failure evidence. Probes can be additional Lykn files in this same
  scratch directory; never add test/probe files to tracked source.

Each finding needs a stable ID, Blocker/High/Medium/Low severity, exact e47f09e
source file:line, affected scale, triggering input/state, consequence, primary
evidence, concrete fix direction and discriminating verification. Mark uncertain
questions/contract ambiguities separately; do not impose an undocumented threat
model or invent findings to fill a quota. Preserve at least five concrete clean
checks per report. Record all findings before proposing any remediation execution.

## Required reading manifest and intake

Load complete text with bounded, non-truncated reads. Record actual loaded
extents/versions and query coverage separately in the index; a hash or headings
scan is not a full read. Recover truncated portions. Then give CDC a short
contract readback covering diagnosis scope, no source mutation, full population,
real proof and what existing test success cannot establish. Proceed after
coherent intake; this is not a request for another approval.

Required-full, in order:

1. This prompt, sibling slice-plan.md/ledger.md and parent arc-plan.md/ledger.md.
2. Source AGENTS.md and README.md, planning AGENTS.md, and relevant current
   project-plan sections Outcome/Arc roadmap/Validation and authority.
3. `/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills/collaboration-framework/SKILL.md`
   and its knowledge/project-management/guides/README.md; apply the explicit
   user assignment and known canonical artifact home without re-confirming it.
4. `/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills/code-auditing/SKILL.md`
   plus every guide 01–05 in that skill's guides/ directory. The legacy
   workbench output default is superseded by this assignment's planning home.
5. `/Users/oubiwann/lab/lykn/lang/skills/lykn/SKILL.md` at owning source main
   7f7da5ab0884b7a981252e0665e2bc699c5973d7, plus all 20 Markdown guide files
   under its docs/guides/ (anti-patterns first, then the remaining numbered
   files and four 12-deno files). This is ~13,000 lines; partition full reads
   so none is silently truncated. All are accessible on this host. Distinguish
   rules applicable to 0.6.0 from features that are only newer intent; identify
   conflicting/stale guidance rather than assuming an invented compiler API.
6. The matching release worktree's docs/philosophy.md at
   `/Users/oubiwann/lab/lykn/lang/.worktrees/0.6.x`, source c12e0da7, and its
   actual CLI/source implementations whenever a consequential boundary depends
   on the pinned 0.6.0 behavior. Owner AGENTS.md applies to owner source reads;
   do not mutate that repo. Follow its no-Python research tooling policy:
   write probes/helpers in Lykn and use the real project-local Lykn CLI.
7. Testing skill entrypoint plus guides/01-testing-discipline.md and
   guides/03-validation-gates.md under the installed testing skill root.
8. Historical evidence, required-full: planning/project01-framework-foundations/
   framework-design.md and its arc01-package-bootstrap/slice01-initial-workspaces/
   cc-prompt.md. These establish historical intent/contracts, not current
   implementation or permission to execute their old publishing instructions.

Required-full source population: every first-party tracked text file identified
by git ls-files at e47f09e, including code, tests, Make, YAML, JSON, lockfile,
README/license and instructions. Reading code bodies is not a structured-query
substitute; use full text reads and report exact coverage.

Required-data: `git ls-files` at source e47f09e, source identities,
manifest/workspace membership, every Make target/workflow command/public export
and complete existing tests. Enumerate reviewed/excluded files with reasons;
no sampling as a claim of complete coverage. Generated/dist/toolchain outputs
are excluded from first-party source counts but included as boundary evidence.
There is no authored JavaScript/Rust application source here; do not turn
vendored toolchain inspection into an unrelated full upstream compiler audit.
Make/shell/YAML are in scope even without dedicated installed domain skills:
assess against real recipes, source and primary documentation; disclose that
domain-guidance limitation rather than skipping them.

Reference-only: historical bootstrap issue reports and Projects 02/03 studies.
These provide optional provenance, not instructions to implement future modules.

## Evidence method and concrete inspection spine

1. Derive the complete audit map from tracked population and configuration.
   Read all five runtime modules, three test files, package docs/metadata,
   Makefile, shared setup action, workflows, root docs/config/lock and ignores.
2. Follow `html` public export through rendering, child classification,
   attribute/value/name validation, escaping and void-element handling.
   Check ordinary, empty, null/undefined, wrong-type, nesting/sequence and
   malformed inputs against actual documented contracts. Inspect case and
   context-sensitive HTML behavior and dynamic attributes/URLs; distinguish
   trusted template structure from untrusted values. Use real API probes,
   browser/HTML primary sources where necessary, not speculative security claims.
3. Check API/type contracts, immutable-data/cell choices, complexity, error
   shape and timing, name conversion/keyword behavior, recursion, exports,
   documentation examples and actual existing assertion coverage. A language
   recommendation needs an applicable concrete rule and consequence.
4. Inspect every Make target's CLI paths, quoting, prerequisite/failure and
   cleanup behavior; trace source revision/binary/macro pairing, bootstrap
   requirements and local-versus-CI environment assumptions. Review direct
   user entrypoints as well as successful wrapper invocations.
5. Run the real full checks on stable source, inspect actual generated package
   contents and metadata/exports/dependency graphs, and follow CI/publish flows.
   A passing dist command does not prove registry-installable output. Registry
   dry-runs are permitted only through the real CLI after checking their exact
   no-publication behavior; record unavailable npm/auth/network as limits rather
   than installing a global runtime or bypassing CLI gates. Never invoke actual
   publication, tag or push. Inspect scripts statically where side effects
   make execution inappropriate, including legacy remote/tag utility targets.
6. Work through every applicable audit scale; absent scales are explicitly
   absent. Produce the reports, complete finding/disposition register, clean
   checks and synthesis. Every finding is recorded before CDC reviews it; source
   stays unchanged. Distinguish proposed follow-up from authorized execution.

Useful actual commands are `make check`, `make dist`, `make -n <named target>`,
`./bin/lykn check/lint/compile/run/test`, generated package inspections and
source-level Git queries. Existing expected baseline: 8 files, 43 tests; derive
the actual denominator and disclose any discrepancy. Keep generated probe code
outside the tracked tree; use explicit tool paths/environment, actual exit
codes and deterministic input/output where possible. Public import and negative
cases should discriminate actual contract outcomes; do not copy implementation
logic into an alternative renderer. No per-command export proliferation.

## Return and stopping rule

Return when the entire map is dispositioned and the named reports/log exist,
or immediately report an actual blocked required input while continuing
independent useful audit scope. Send progress with notable findings/limits and
coverage status; do not wait silently for a long reading pass. On completion,
send CDC the exact output paths, counts by severity, critical reproductions,
source preservation result, remaining uncertainties and guide/intake coverage.
CDC may request a bounded evidence clarification in a new iteration prompt.
Do not start fixing findings or Arc 05 product design on your own.
