# What remains of the original vision

CDC assessment, 2026-12-16. Source baseline: Mycelium
`e47f09e12cfde87594ed41c98645cc7bd3d8248a`; historical records on `planning`.
This is a new interpretation of preserved evidence, not a rewritten history
or an adopted replacement architecture.

## Finding

The desire to write small, composable reactive applications in Lykn survives
strongly in the architecture, but not as a small React implementation. The
surviving design explicitly rejects React-style component re-execution/VDOM
and instead promises signals, direct DOM bindings and server-rendered islands.
It also expands the project into eight packages, routing, streaming, state,
compiler specialization and live development tooling. Actual source delivers
an SSR string renderer and a version-only umbrella; there is no reactive
application runtime yet.

Duncan's description of the original tiny React-subset goal is first-person
historical evidence from this conversation. The inspected surviving documents
do not independently establish an earlier React-compatible API or runtime.
We should recover the small application-building goal without pretending to
have recovered a lost detailed specification.

## Evidence crosswalk

Paths below are relative to the planning worktree unless marked source.

| Intent / capability | Surviving evidence | Actual implementation / implication |
| --- | --- | --- |
| Minimal, composable application building | Duncan's current recollection; `project01-framework-foundations/framework-design.md:24–28`, library/platform-first intent | Current HTML renderer is a useful small building block, not an app framework |
| Tiny delivery | Architecture `:40–57`: core ≤1.5 KB, HTML ≤3 KB, runtime+router ≤10 KB min+gz | Historical targets, no measured production reactive bundle or size gate; retain smallness as a measured design constraint, revalidate exact numbers |
| Stateful reactive UI | Architecture `:96–125`: read tracking, computed/effect/untrack/batch; explicit rejection of coarse re-render | No core package or reactive subscriptions in tracked runtime code |
| Functions and Hiccup data | Architecture `:127–178`; initial prompt's minimal renderer assignment | Source `packages/mycl-html/render.lykn:41–80` recursively renders arrays to strings; ordinary function composition works, live bindings do not |
| Native Lykn cells | Architecture `:113–118` promises the same cell and native mutation forms; `:277–279` acknowledges plain-object emission | Tension: ordinary cells have no tracking. The isolated interoperability probe establishes a library-owned accessor object can preserve mutation/read forms, not that every native cell is reactive |
| SSR first, opt-in browser behavior | Architecture `:66–94`, `:171–178`, `:398` | String rendering exists; streaming, island serialization, browser mounting and hydration do not |
| Routes and app state | Architecture `:180–221`, package table; Canopy conversion's application needs | No router/state packages; historical studies do not authorize implementing Canopy/Firebase or replacing Project 07's app |
| Excellent Lykn development loop | Architecture `:283–310`, REPL and specialization ambitions | Local compiler/check/build/test now work; no Mycelium HMR, live REPL or template compiler implementation |
| React compatibility | Architecture `:123–125` rejects the execution model; no surviving Hooks contract | Transfer useful capabilities—state, composition, events, lifecycle and derived values—without promising React library/Hook compatibility |

The architecture's YAML says Draft while its body says Decided (`:8`, `:17`).
Future DD-26–DD-32 and a later implementation plan are explicitly unwritten
there (`:415–425`). Treating all these promises as settled would manufacture
decisions that the migration deliberately preserved as uncertain.

## What Git adds

`d5b946e` introduces the tracked design on April 24. `5007b09` bootstraps the
two packages later that day. `31dcb9b`, `9b5bc64`, and `80d3ebd` address versions,
publishing and source layout; they do not implement a browser reactive runtime.
May's `1daaa1e` is an explicitly transient registry smoke experiment. July's
`e60af9d` tests built-package imports. Arc 02 retains the useful test change as
`ffd935e`; Arc 03 `e47f09e` repairs local toolchain/entrypoints. Commit messages
are evidence of recorded work, not proof of registry delivery or acceptance.

The original bootstrap prompt, `project01-framework-foundations/arc01-package-bootstrap/
slice01-initial-workspaces/cc-prompt.md:5–17`, intentionally assigns an umbrella
placeholder and a minimal SSR renderer. The limited delivered runtime matches
that narrow first assignment; it does not fulfill the much broader architecture.

Source `packages/mycl-html/README.md:6–7,22–28` explicitly excludes reactivity
and client rendering. Root `README.md:3–5` advertises islands/routes as framework
identity, while its package table (`:9–12`) lists only the placeholder and SSR
renderer. Future documentation needs a capability/status boundary readers can trust.

## Proposed product center

A developer should be able to express state, derived values and a view in
idiomatic Lykn, mount a small interactive part of a page, and trust that events,
updates and cleanup behave predictably. Framework plumbing should stay visible
and proportional to the application. The developer should not have to write
a custom signal engine, DOM lifecycle or stale-request guard for each app.

Keep Hiccup/plain functions, controlled mutation, explicit boundaries, Deno/
web-platform interoperability, ESM and small independent packages. Begin with
one working browser vertical slice. Defer a bespoke compiler, routing DSL,
SSE protocol, HMR bridge and broad state framework until real application
evidence requires them. This sequencing is a proposal, not a retroactive
change to the historical design.

Project 07 supplies the practical application and teaching pressure: its new
chapter and functional demo should consume Mycelium's public APIs and return
specific friction/defect evidence. It owns those deliverables. Htmx remains a
separate library; Mycelium eventually needs a documented boundary for mounting,
disposing and external subtree replacement, without competing swap/transport APIs.

## Limits

The inspected history is this repository's preserved design, prompt, studies
and local Git graph. No missing external research document or private Claude
chat was recovered. Historical assertions about framework consensus, CVEs,
browser Baseline support and future one-line TC39 migration are not adopted
as fresh technical facts. Current comparative sources and the narrow real-CLI
experiment are recorded separately; no production browser app was tested here.
