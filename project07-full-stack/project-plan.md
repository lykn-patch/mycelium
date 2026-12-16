---
project: project07-full-stack
status: active
version: "1.0"
depends-on: []
blocks: []
related: [project06-project-recovery, project01-framework-foundations, lykn-language-toolchain, lykn-book, lykn-htmx-library]
---

# Full-stack Lykn applications

## Current assignment and authority

On 2026-12-16 Duncan selected embedded Turso after a passing Lykn smoke test
and requested preservation, useful additional full-stack evidence, readable
notes, a Chapter39 direction, developer-experience/plugin analysis, Project06
coordination and a complete arc roadmap. This pass performs that research and
planning assignment, including bounded application PoCs. It does not implement
the entire future framework or claim that candidate APIs are adopted.

The existing planning layout is established by the parent AGENTS.md; the
Operator explicitly selects project-level `artifacts/` for this work. Current
experiments remain isolated there or in ignored runtime directories. The
concrete limit is one small end-to-end reference app plus focused transaction,
migration, browser/build and plugin checks needed to assess the roadmap. Stop
each check at demonstrated behavior or a reproducible blocker; record gaps
instead of starting upstream repair projects. No numeric budget was supplied
or inferred. Future substantive implementation retains the default
Two-Contributor workflow and independent acceptance; this chat's work is
author-attested. No independent contributor is invented.

## Outcome

Deliver an approachable, reproducible full-stack Lykn reference application,
the supporting Mycelium reactive primitives and developer workflow, and a new
full-stack project chapter in Part VIII of the Lykn Book. Start with useful
platform-native behavior and add framework ergonomics against measured needs.

The reference application is **Field Notes**: a small, durable collection of
observations. The current PoC creates/lists notes, progressively enhances a
native form, and streams mutation notifications. The integrated application
will add editing/completion/deletion, robust asynchronous states and an accepted
Mycelium island. The small app is the consumer that makes library/tooling
decisions concrete; database and transport choices remain adapters.

The sibling ledger records every requested planning outcome and eventual
delivery criterion. Passing spikes are design evidence, not a claim of final
framework, chapter integration, deployment or independent acceptance.

## Evidence and current status

- Original Turso experiment preserved with its source/configuration, successful
  and negative-control logs, generated-output evidence and database/WAL.
  The Lykn verifier checks 22 matching files and the configuration symlink.
- The full-stack PoC's initial 33 checks passed real HTTP, SSR, SQL migration,
  rollback, concurrent writes, form/JSON paths, bounded body handling, escaping,
  browser-module serving and SSE. A final 35-check run additionally proves
  disposal of a still-open SSE connection. See the evidence index.
- Actual browser execution remains unrun. Source compilation/HTTP asset checks
  are not a substitute for DOM/event/island tests.
- Local plugin create/build/add/inspect/dispatch passed with scoped grants.
  A full dev server, watcher or general-purpose db command was not implemented.
- Native compiler control-flow failures have minimal repros. Root-only Turso
  dependency addition plus successful dist does **not** produce a relocatable
  app in this configuration. These are owned prerequisites, not normalized UX.
- Project06 advanced during this pass: planning `4616a53` at initial inspection,
  then `9dd97c4`/v1.5 commissioning Arc04 audit and Arc05 vision work. Its actual
  saved conclusions and ownership boundaries supersede assumptions based on
  the earlier recovery-only state. At the final source reading, its live v1.6
  records 11 diagnosis findings and a passing 12-assertion accessor-cell probe,
  and proposes Arcs06–09 for reliable contracts, first reactive UI, stateful
  applications and server composition. These are source-grounded upstream
  proposals, not delivered runtime code. Those records were subsequently
  committed by their owner as `67c9b97`; API adoption and source implementation
  still remain separate decisions.

Current delivery is this research/plan package, runnable artifact app and
Chapter39 draft. There is no issued implementation CC prompt or fabricated
independent acceptance. Future source changes need their normal dedicated task
branch/worktree and reviewer; this planning branch never merges into source.

## Definition of done

1. A fresh developer can create, run, check and stage a full-stack Lykn app
   through supported Lykn commands, consuming registry dependencies without
   npm/Node executables or Elixir.
2. The app demonstrates browser/server/data separation, persistent CRUD,
   schema evolution, native forms and reactive enhancements, meaningful errors,
   cancellation/disposal and reload/restart persistence.
3. Mycelium's adopted reactive contract is implemented in its designated source
   home and independently accepted; the app demonstrates it in real browsers.
4. Useful repeated workflow operations are delivered as a tested optional
   Lykn plugin, with explicit capabilities and no hidden compiler/resolver.
5. Part VIII Chapter39 is integrated in the book, navigable, built and checked
   against the exact reference app/toolchain. Its production boundaries are
   clear. The current chapter files are a draft in artifacts, not book delivery.
6. Authentication/authorization, local-to-deployed configuration, packaging,
   migrations, backup/restore and system acceptance are demonstrated within an
   explicitly selected deployment scope. No cloud/provider is assumed now.
7. Evidence, unresolved findings, ownership and independent/Operator acceptance
   compose at project scale, including a second consumer of generalized APIs.

## Arc roadmap

Numeric order is a reading order; the prerequisite column defines the actual
dependency graph. Each arc delivers a usable capability with its own docs and
tests. Later arc/slice internals are intentionally planned when near.

| Arc | Usable increment and delivery home | Actual inputs / acceptance | Status |
| --- | --- | --- | --- |
| [01 — Reproducible starter](arc01-reproducible-starter/arc-plan.md) | A supported Lykn/Turso starter can be installed, checked and staged without undocumented configuration rescue; changes land in owning Lykn toolchain and accepted starter source | Preserved original and PoC; reconcile DX01–05 with Lykn owner; clean add/native setup and relocated-dependency proof on accepted revision | Next detailed arc; research evidence delivered, upstream fixes/replay not accepted |
| 02 — Functional full-stack reference app | Field Notes lands in an agreed supported source/example home with persistent CRUD, two migrations, validation, native forms, separate browser graph and real-browser tests | Accepted bounded Arc01 tooling input; renderer revision/dispositions from Project06 Arc04; no dependency on completion of all Project06 | Planned; first broadly useful application increment |
| 03 — A reactive Mycelium island | The app gains an accepted reactive component using state/computed/effects and deterministic mount/dispose; Project07 owns app integration, while the runtime is consumed from Project06's proposed Arc07 | Project06 Arc05 proposal adopted and Arc07 bounded graph/DOM/lifetime input independently accepted; its12-assertion accessor probe already supplies feasibility evidence | Planned; no duplicate reactive-kernel assignment |
| 04 — Reactive data and live workflows | Forms/actions/queries show pending/error/success; keyed identity/focus, cancellation, stale-response prevention, optimistic rollback and optional invalidation work in the app | Arc02/03 plus accepted inputs from Project06 proposed Arc08 stateful behavior and Arc09 server composition; htmx boundary agreed with its library owner | Planned; consumer integration and feedback, no competing htmx transport |
| 05 — Reusable Lykn development commands | Optional doctor/template/dev/check/stage commands support the app and another consumer; database status/migrate belongs to an optional adapter | Arc01 stable core contracts and Arc02 runnable app; exact capability grants, watcher/build/process ownership and cancellation tests; may progress before Arcs03–04 | Planned; local plugin-host feasibility already demonstrated |
| 06 — Identity and application correctness | Reference app has an explicitly chosen session/identity approach, handler-level authorization, CSRF protection, safe serialization/DOM sinks and tested failure boundaries | Arc02 app; approved identity scope/provider or local-session design; Arc03/04 accepted surfaces where used; do not adopt historical Firebase proposal automatically | Planned; required before a public authenticated-app claim |
| 07 — Chapter39 delivered | Full-stack chapter lands under book `src/part8/chapter39/`, navigation/PartVIII introduction updated and examples/fences plus book build verified | Arc02 teachable app first; Arcs03–05 for advanced material/commands actually taught; coordinate language-owned book arc16 and current fences | Draft now in artifacts; book integration pending |
| 08 — Portable deployment and data recovery | Locked browser/server artifacts run outside the source checkout; runtime config/secrets, schema startup, graceful shutdown, DB/WAL backup/restore and upgrade/rollback runbook are proven | Arc01 staging fix, chosen app/plugin contracts and selected target; Arc06 where the deployment is public/authenticated | Planned; current relocated-dist failure is a concrete entry issue |
| 09 — Consumer adoption and composition | A second small app uses the public APIs/commands; fresh-checkout end-to-end acceptance ties source, chapter and deployed/staged artifacts to the same revisions | Accepted bounded outputs from Arcs01–08; independent reviewer and Operator acceptance; explicit compatibility/size/package evidence | Planned; release-ready result is separate from publication authority |

The existing PoC is the first immediately runnable research increment. Arc02
is the first integrated full-stack teaching application; it need not wait for
the entire historic framework. Arc03 makes that application reactive through
the public library. Arc07 can integrate the baseline chapter once that baseline
is accepted and add advanced sections with their actual prerequisites.

## Cross-project ownership and coordination

| Boundary | Owner / required exchange |
| --- | --- |
| Recovery, code diagnosis, reactive vision/interop proposal | Project06; consume its actual Arc04 report/Arc05 results. Do not write into that chat's files or claim an audit verdict early. |
| Runtime graph, DOM binding and island implementation | Project06's proposed Arcs06–09 now provide the intended library implementation home upon adoption. Project07's Arcs03–04 own consumer integration/acceptance and return friction; no parallel graph or DOM-engine implementation is commissioned here. |
| Htmx transport and swaps | Separate active Lykn htmx library. Project07 demonstrates an optional adapter after its accepted contract; Mycelium supplies mount/dispose hooks, not a competing swap engine. |
| Compiler, dependency scopes, native setup and dist metadata | Lykn toolchain owner. Minimal repros and app replay are supplied by Project07; plugin code cannot conceal core defects. |
| Full-stack app, Chapter39 and consumer feedback | Project07. Book content lands in the existing book repository; language arc16 retains edition/release coordination. No parallel book planning tree. |
| Shared planning worktree/index | Project06 owns its records. Its writer committed67c9b97 and left no unrelated pending/index changes before Project07's final save. Project07 changes its directory and only its new project row in the shared index; explicit-path commits preserve other work. |

Read [the concrete feedback packet](artifacts/coordination/project06-feedback.md).
It is prepared for the other chat; receipt/adoption remain unconfirmed. Before
runtime implementation, agree the accepted API/source pin, the implementation
owner and the consumer test. An entire upstream project is not a blocker when
one accepted bounded output suffices.

## Decisions and open choices

- **Selected:** Lykn-authored application/helpers; Deno runtime; Turso as first
  reference database; npm registry consumption through Lykn is allowed;
  npm/Node executables and Elixir are excluded. Browser/server isolation is a
  build graph requirement. Native Node-API compatibility inside Deno is explicit.
- **Proposed:** server-first native forms plus small reactive islands; library
  core independent of database/session/transport vendors; optional plugin
  orchestration after core fixes. This does not ratify every April package/API.
- **Needs adoption:** Project06 public cell/graph/lifecycle/DOM API and runtime
  implementation owner; exact plugin namespace; supported app source home;
  identity scope; deployment target; version/compatibility and size budgets.
- **Not established:** production readiness, actual browser/island execution,
  portable native packaging, backups after crash, remote publication, hosted CI
  or independent acceptance. Explicit owned arcs retain every one of these.

## Request-to-delivery crosswalk

| Duncan's request | Concrete output now | Eventual owning arcs |
| --- | --- | --- |
| Save all work and new notes in project artifacts | Snapshot, logs, DB/WAL, manifest/verifier, evidence/DevX/vision notes |01,09 |
| Prove useful remaining workflow questions | HTTP/storage/SSE PoC, plugin feasibility, minimal compiler repros, relocated-dist failure and unrun-browser limit |01–06,08 |
| New full-stack book chapter | Chapter39 draft and exact integration plan |07 |
| Evaluate Lykn/tooling and general commands | DX01–10; scoped plugin command proposal and real host exercise |01,05 |
| Inspect Project06 and exchange feedback | Two planning checkpoints, vision crosswalk and handoff packet |03,04 and Project06 Arc04/05 |
| Make Mycelium a great reactive-app solution | Behavior-level graph/lifecycle/DOM/async criteria and ownership contract |03,04,09 |
| Plan the complete project | This dependency-bearing roadmap, first arc plan and per-scale ledgers |All |

## Artifact map

- `artifacts/spikes/01-turso-persistence/`: original app, configuration, observed
  database/WAL, generated-output evidence and original command logs.
- `artifacts/spikes/02-full-stack/`: bounded server/browser/database PoC.
- `artifacts/notes/`: evidence interpretation, DevX and framework analysis.
- `artifacts/book/chapter39/`: draft teaching material and integration recipe.
- `artifacts/coordination/`: source-grounded handoff for Project06.

## Version history

- 2026-12-16 v0.1: Opened under Duncan's explicit full-stack planning assignment;
  preserve prior evidence before further spikes; full roadmap follows findings.
- 2026-12-16 v1.0: Preserved original bytes and completed bounded HTTP, schema,
  concurrency, streaming and plugin checks; recorded browser/relocated-dist
  gaps and minimal compiler repros. Added chapter draft, DevX/vision synthesis,
  Project06 ownership handoff and nine usable-increment arcs. These are current
  planning/research outputs, not source integration or independent acceptance.
  Reconciled the other chat's live v1.6 audit/vision delivery and proposed
  library Arcs06–09 before finalizing the consumer dependency graph.
