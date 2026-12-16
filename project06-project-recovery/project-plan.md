---
project: project06-project-recovery
status: active
version: "1.7"
depends-on: []
blocks: []
related: [project01-framework-foundations, project02-canopy-conversion, project03-firebase-auth, project04-registry-smoke, project05-build-output-smoke]
---

# Mycelium project recovery

## Outcome and boundaries

Resume the Mycelium work with searchable conventional planning, all outstanding
source work reviewed and integrated into local `main`, a reproducible local build
of Lykn's current 0.6.0 instead of 0.5.x, and a full evidence-based assessment of
the Claude-created code against the Lykn skill and guides.

Duncan requested the historical planning reorganization first, with no cleanup
planning until the old projects were grouped. Projects 01–05 were reconstructed
and committed before this Project 06 roadmap was written on 2026-12-16.

This roadmap records all four requested outcomes. Duncan authorized Arc 02 on
2026-12-16 after the migration: review all outstanding branches/stash, reconcile
the smoke-test changes and integrate everything needing preservation into local
main. Duncan subsequently authorized Arc 03's local toolchain, macro resolution
and full-check work. He then authorized the full diagnosis-only Arc 04 audit
using CDC+CC and concurrent Arc 05 vision/research planning. The current endpoint
is audit findings plus a grounded reactive-app roadmap, with findings recorded
before fixes. Htmx implementation remains with its separate active library;
Project 07 owns its book chapter, functional demo and feedback. No package publication, release
or remote push is included. The code audit produces findings and dispositions; its scope
does not silently include implementing every finding or the Canopy/Firebase
proposals. Those historical studies have not been adopted for implementation.

## Arc roadmap

| Arc | Delivered capability and destination | Actual prerequisite | Current status |
| --- | --- | --- | --- |
| [arc01-planning-migration](arc01-planning-migration/arc-plan.md) | Historical planning lives on orphan `planning`; obsolete source planning/ODM homes retired; future sessions can find the records | Original docs, ignored workbench files and Git history | Implemented and self-checked; formal independent/Operator acceptance not claimed |
| [arc02-outstanding-work-integration](arc02-outstanding-work-integration/arc-plan.md) | Review every change outside migration-start `main`, reconcile overlapping work, and integrate the requested outstanding source work into local `main` | Preserved refs/stash and the migrated history | Integrated ffd935e; original build/semantic gaps subsequently resolved in Arc 03 e47f09e; independent acceptance not claimed |
| [arc03-local-lykn-060](arc03-local-lykn-060/arc-plan.md) | Builds, tests and developer entrypoints use an identified local Lykn 0.6.0 build reproducibly | Arc 02 integration result; actual owning Lykn checkout/source/build and relevant guides | Integrated e47f09e: local source bootstrap, native semantics/lint/workspace build and 43 tests pass; clean-output tests/dist pass; independent acceptance not claimed |
| [arc04-lykn-code-audit](arc04-lykn-code-audit/arc-plan.md) | Full severity-graded code assessment with reproducible evidence and disposition of every finding | Integrated source and actual local 0.6.0 toolchain; Lykn skill and guides | CDC+CC diagnosis delivered: 11 findings (6 Medium, 5 Low), no source fixes; see original reports and CDC reconciliation |
| [arc05-reactive-vision](arc05-reactive-vision/arc-plan.md) | Trace surviving intent, assess Lykn-native reactive-app needs, research remaining design choices and propose ordered arcs | Historical docs, actual source, Arc 04 findings, Project 07 context | Research/planning delivered and CDC self-checked; 12-assertion cell probe passes; roadmap proposed, not adopted; htmx/book/demo implementation excluded |
| [arc06-reliable-contracts](arc06-reliable-contracts/arc-plan.md) | Reliable existing renderer, packaging and developer contracts | Recorded audit dispositions, adopted repair scope and license decision; upstream generator fixes where required | Authorized full-arc CDC+CC Autonomous execution; Slice01 issued; Apache restoration selected |
| [arc07-first-reactive-ui](arc07-first-reactive-ui/arc-plan.md) | Small reactive kernel composed with owned browser mounting, bindings, events and disposal | Reliable package baseline, adopted cell/dynamic-site/scheduler/owner contracts, actual browser harness | Proposed; first useful interactive increment, not a signal-only library |
| [arc08-stateful-applications](arc08-stateful-applications/arc-plan.md) | Conditional/keyed identity, forms/properties/events and async lifetimes | Accepted Arc 07 ownership/flush semantics and concrete consumer feedback | Proposed; real-browser identity, focus and stale-work tests required |
| [arc09-server-composition-devex](arc09-server-composition-devex/arc-plan.md) | Minimal SSR/client composition and coherent consumer workflow | Arcs 06–08 contracts, explicit mount/hydration decision and Project 07 feedback | Proposed; htmx remains separate and Project 07 owns chapter/demo |

Arc 02 may need Arc 03's local toolchain to verify an integration candidate. If
so, detail the shared prerequisite and adjust the execution order openly;
preserve the distinct integration and toolchain outcomes.

## Evidence already affecting the next work

- Migration-start main: `ce1e6437130acc97820f4a588ae78209d9541bb8`.
- `1daaa1edb6a1934c970d6baf6d7102c0fa8685a8` replaces local compiler/testing
  imports with 0.5.2 registry pins. Its message says “Transient branch; do not
  merge.” Both `origin/audit/0.6.0-reaudit` and
  `origin/smoke/0.5.2-registry-pinned` point there in the inspected refs.
- `e60af9dfef679e9aa83fdcd140a3b283ffa04112` descends from that commit and
  changes test imports to a self-package key targeting build output. It reports
  43 passing tests and identifies itself as scratch lang acceptance work.
  `origin/smoke/link-current-testing` and
  `origin/smoke/0.6-slice05-import-by-specifier` both point there.
- The current request to review and integrate outstanding work supersedes the
  old experiment's intent as a task direction. Preserve its warning and evaluate
  the actual changes; do not mistake branch names for audit evidence or carry
  0.5.2 pins into the final local-0.6.0 configuration without reconciliation.
- Stash `54425c8` is a December 16 WIP based on the initial commit; it contains
  `.gitignore` and `odm.toml` changes. Its ODM config matches the tracked config;
  its ignore patterns are older than current main. Preserve the stash and
  review it in Arc 02; do not blindly apply it over the migration.

The observations above were recorded before Arc 02. Arc 02 subsequently ran
`git fetch --all --tags` and found no new commits. There was no
`crates/` directory and no additional local prompt archive in the inspected
repository. External lang worktree logs named in commits were not inspected.

## Validation, workflow and authority

The sibling `ledger.md` records the project outcomes. Each future arc will be
detailed when next, using actual source evidence and the framework's open set.
For the audit, load `/Users/oubiwann/lab/lykn/lang/skills/lykn/SKILL.md` plus its
applicable guides and the code-auditing skill. Audit the complete owned surface,
including `.lykn` modules/tests, workspace/package configuration, Makefile,
workflows, public contracts, packaging and their system interactions.

The default future workflow is Two-Contributor (CDC + CC), with real independent
acceptance. Current author Sofie performed the requested documentation migration
and its structural self-checks in this chat; those checks are attested, not an
independent review. No additional contributor, reviewer verdict or historical
acceptance has been invented. No implementation assignment for later arcs has
been issued. Operator scope/decision authority remains with Duncan.

## Arc06 authorization and Project07 coordination

Duncan authorized the full Arc06 on 2026-12-16 in Autonomous Mode with
CDC gpt-6.1-sol High and CC gpt-6-luna High, then selected restoration of
Apache-2.0 while retaining `2026 Lykn Patch` attribution. The dedicated
`codex/project06-arc06-contracts` worktree starts at e47f09e; its arc plan owns
the preflight, mutation ownership, verification and endpoint contract. The
earlier diagnosis-only endpoint above is historical scope; this authorization
extends execution through Arc06 only. No Arc07 implementation is authorized.

At planning baseline c578864, read Project07's feedback packet, roadmap, all
three linked notes and actual `workflow-disposal.log`. Receipt is now recorded
here; the sender's frozen wording remains unchanged. We adopt its evidence and
ownership constraints as planning inputs, not its proposed APIs or app acceptance.
The 35 explicit HTTP/storage assertions cover migrations, rollback, concurrency,
SSR/text escaping, form/JSON writes, separately compiled browser assets, SSE
cancellation and application disposal, and reopen persistence. Actual browser
execution was unrun there. The native-cell eager-value control complements our
12-assertion accessor probe; neither establishes a full reactive graph.

| Requested coordination item | Project06 disposition and owning gate |
| --- | --- |
| Constructor/dynamic-site/scheduler/owner surface | Still explicit design decisions in proposed Arc07; library-owned accessor cells and deferred sites are starting proposals, not adopted names/APIs. Test dependency propagation, batching/errors and disposal together with browser mounting before consumer use. |
| Renderer findings and next source | LYKN-001/002 affect void casing and leading LF; LYKN-003/004 improve allocation/formatting. TOOL-001–005 affect licensed/documented/typed package use. Arc06 supplies the reviewed source and immutable compiler pin after actual independent checks; e47f09e remains the existing baseline until then. |
| Smallest accepted input | Existing SSR html package, repaired and clean-consumer verified in Arc06. Project07 need not wait for all recovery or reactive arcs to consume that bounded input. |
| htmx DOM boundary | Proposed rule: one owner per region; external replacement disposes Mycelium root and owned effects/listeners/resources before removal, then explicitly mounts a fresh root once. Separate htmx library owns transport/swap hooks; Arc09 must prove no duplicate handlers or stale work in real browsers. |
| Size/route/compiler/state/HMR breadth | Retain tiny-runtime intent and measured per-entry payload; old numeric targets await ratification. Exact route ADT, mandatory template specialization, broad state APIs and REPL/HMR are deferred pending concrete repeated need; native URL/form/HTTP behavior already serves the first app. Arc08 owns bounded conditional/keyed/form/async behavior; no database/session vendor enters the core. |

Project07 DX01/DX02 config/native-addon dependency scope and relocated app
staging, DX03/DX04 abrupt-control compiler failures, DX05 member-use diagnostic
warnings, DX07 native setup, DX08 plugin pins and DX10 book drift remain
Lykn/Project07 owner follow-ups. Arc06's pure renderer/package fixes do not
silently absorb that independent compiler/app work. DX06 headers and dashed
attribute names need literal string-pair recipes rather than changing Lykn
keyword semantics. DX09's cancellation evidence informs future lifetime tests;
no SSE replay/reconnect/production security guarantee follows. Project07 owns
its chapter, app, plugin work and consumer acceptance; htmx remains separate.

## Version history

- 2026-12-16 v1.7: Duncan authorized entire Arc06 CDC+CC Autonomous execution
  with selected role settings and Apache restoration. Received Project07 packet
  and linked evidence; incorporated ownership, runtime/lifetime/DevX requirements
  and smallest-consumable-output guidance without adopting future API decisions.

- 2026-12-16 v1.0: Opened after reconstructing Projects 01–05. Recorded migration
  as Arc 01 and the three remaining requested outcomes as subsequent arcs.
- 2026-12-16 v1.1: Duncan authorized Arc 02 execution and local integration.
  Opened one reconciliation slice. Existing local Lykn 0.6.0 is used for focused
  validation; Arc 03's reproducible toolchain/entrypoint adoption remains separate.
- 2026-12-16 v1.2: Arc 02 Slice 01 integrated the complete useful July fix as
  ffd935e, retained local aliases, and accounted for all May experiment/stash
  changes. Final-main tests passed 43/43; changed-test lint is clean. Full
  workspace build and native semantic check remain blocked by existing local
  macro-alias resolution; these checks remain explicit Arc 03 obligations.
  No independent acceptance or full-audit completion is inferred.

- 2026-12-16 v1.3: Duncan authorized Arc 03. Opened the local toolchain slice
  using immutable 0.6.0 source c12e0da7 and project-root testing prefix imports.
  Applied the requested co-author instructions before new commits. No upstream
  compiler patch is needed for this supported Mycelium configuration.
- 2026-12-16 v1.4: Arc 03 Slice 01 integrated e47f09e and resolved the Arc 02
  native build/check gaps through matching local macro-prefix inputs. Actual
  source bootstrap and full normal checks pass: eight authored files and 43
  tests, plus clean-output HTML tests and dist staging. CI/manual setup shares
  the immutable source pin; no external CI/publication was run. Arc 04 remains
  the full audit; source and planning commits now include both co-author trailers.

- 2026-12-16 v1.5: Duncan authorized diagnosis-only Arc 04 with actual CDC+CC
  contributor work, plus concurrent CDC Arc 05 research/planning. Preserve
  findings before fixes. Htmx library work remains separate; Project 07 owns
  the book/demo/feedback deliverables and its active untracked records remain
  protected from this chat's mutations.

- 2026-12-16 v1.6: Recorded the full Arc 04 diagnosis before repairs and Arc 05
  historical/primary-source assessment plus isolated native-cell interoperability
  experiment. Proposed Arcs 06–09 as future work with open ledgers, no issued
  implementation prompts. Current source remains e47f09e. License intent,
  upstream generator corrections and reactive API adoption remain explicit gates.

## Arc 02 findings carried forward

The local release binary already exists at
`/Users/oubiwann/lab/lykn/lang/.worktrees/0.6.x/bin/lykn` and reports 0.6.0;
its clean owner checkout is c12e0da7. Arc 02 used its recorded hash and a real
Deno 2.9.6 executable for focused validation without changing either owner
checkout. Existing consumer macro aliases still point at sibling lang/main;
that mixture is not the completed Arc 03 dependency setup.

At the Arc 02 source state, `lykn build` and changed-test `lykn check` both failed on the existing local
testing alias being interpreted relative to the importing source. All five
runtime modules compiled explicitly through the real CLI; the complete existing
suite then passed using the preserved self-package key. Arc 03 must establish
supported local aliases/linking and normal entrypoints, then demonstrate full
workspace build, semantic checks and tests without that workaround. Existing
Makefile/CI 0.5.x/output assumptions are still present and belong to that arc.
Arc 04 should assess the observed unused-binding warnings as part of its full
code/toolchain review. Details and raw observations are in Arc 02's slice
artifacts; no unrelated compiler fix or audit was performed there.

Arc 03 subsequently resolved these concrete gaps in e47f09e. Both native paths
and the full test suite pass through normal Make commands. It stages matching
0.6.0 macros from the same immutable source as the locally built binary and
uses the project-root prefix resolver. This is a Mycelium configuration fix,
not an upstream bare-alias compiler patch. New source/CI entrypoints have no
0.5.x installation fallback. Arc 03's report records external CI/publication
limits and the dist tree's inclusion of compiled tests for Arc 04 to assess.
