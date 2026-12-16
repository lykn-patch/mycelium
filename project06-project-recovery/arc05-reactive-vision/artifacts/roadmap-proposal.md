# Mycelium reactive application roadmap — proposal

CDC, 2026-12-16. This proposes a product direction and ordered work. It does
not adopt public APIs, authorize fixes/publication or claim the reference app
has passed. The historical eight-package architecture remains preserved.

## Product and first useful increment

Make a small, dependable Lykn library for stateful browser UI that composes
with server-rendered HTML. A developer writes ordinary Lykn functions/data,
declares reactive values and dynamic view sites, and receives predictable
updates and disposal. Keep app state and effects separate; preserve explicit
mutation; integrate directly with platform events and requests. Avoid making
a new application learn a routing DSL, compiler plugin, SSE protocol and
authentication stack just to gain one reactive interaction.

The first useful increment is a mounted component with local state, a derived
value, an event-driven update, one dynamic text/attribute binding and complete
disposal, exercised in a real browser. Two simultaneous instances must remain
independent. This is a library acceptance fixture; Project 07 owns the fully
functional demo and book chapter. It need not wait for the whole framework.

## What “a React subset” should mean here

Recover component composition, local/shared state, declarative updates,
derived values, events, conditional/list UI and lifecycle. Prefer fine-grained
updates and explicit dynamic sites, consistent with surviving Mycelium intent.
Do not implicitly promise React Hooks ordering, render snapshots, JSX, VDOM,
Suspense/server-component protocols or compatibility with React libraries.
Those are distinct product commitments with substantial cost.

The native-cell probe establishes a plausible library-only path: library-owned
`.value` accessors receive existing `express`/`reset!`/`swap!` operations. It
does not make ordinary cells reactive. Propose an explicitly named/qualified
constructor and branded or validated boundaries; settle actual naming and
adaptation before implementation. Do not shadow native `cell` silently.

Eager Hiccup has already evaluated reads. Propose explicit dynamic closures or
binding descriptors for the first runtime. A future optional macro can improve
authoring after behavior is reliable. No implicit “the renderer tracks any
read that occurred before it was called” contract is possible with plain arrays.

## Ordered arcs

The linked arc plans are **proposed**, not issued implementation assignments.
Their ledgers record open acceptance criteria; implementation slices/prompts
will follow adopted decisions and actual prerequisites.

| Arc | Concrete outcome | Prerequisite / exit gate |
| --- | --- | --- |
| [06 — Reliable existing contracts](../../arc06-reliable-contracts/arc-plan.md) | Repair accepted audit defects, align public docs/types/package contents, preserve native CLI entrypoints | Recorded Arc 04 findings and dispositions; resolve license intent and upstream generated-output ownership; fresh installed/staged consumer and full normal checks |
| [07 — First reactive UI](../../arc07-first-reactive-ui/arc-plan.md) | Small reactive kernel plus owned DOM mounting/bindings/events/disposal | Constructor/dynamic-site/scheduler decisions adopted; actual browser harness available; two independent components update and dispose correctly |
| [08 — Stateful applications](../../arc08-stateful-applications/arc-plan.md) | Conditional/keyed identity, useful form/property/event behavior and safe async lifetimes | Arc 07 stable ownership/flush semantics; Project 07 friction examples; real browser identity, focus, cancellation and stale-result checks |
| [09 — Server composition and consumer workflow](../../arc09-server-composition-devex/arc-plan.md) | Minimal SSR-to-client boundary, interoperable ownership and repeatable consumer workflow | Arcs 06–08 contracts; Project 07 feedback; explicit mount/hydration choice, package/browser smoke and documented support matrix |

Every implementation arc carries CLI/check/lint/test, generated declarations,
package-consumer checks, examples and size observations. DevX is a continuous
acceptance criterion, not deferred entirely to Arc 09. Arc 09 addresses their
composition across server/browser/consumer boundaries. No new router/server/
state/compiler/dev/test package is required merely because the old table names it.

### Recorded audit constraints

Arc 04's frozen reports and separate CDC reconciliation are the authority for
the eleven unfixed findings. Proposed Arc 06 retains all of them:

| Finding IDs | Roadmap implication and owner |
| --- | --- |
| LYKN-001/002 | Correct mixed-case void identity and parsed initial-LF preservation before treating SSR/browser behavior as reliable; Mycelium, real browser proof for the latter. |
| LYKN-003/004 | Preserve attribute semantics while removing quadratic copying; format the one test through the CLI and decide on a non-writing gate; Mycelium. |
| TOOL-001 | Duncan settles license/attribution; align source and generated package declarations only after that decision. |
| TOOL-002 | Public declarations must contain/reexport actual symbols and ship/discover correctly; owning Lykn generator/compiler then Mycelium pin adoption. A runtime demo cannot establish this. |
| TOOL-003/004/005 | Preserve package-local docs, correct repository provenance and intentional registry payloads; Lykn config/dist ownership, Mycelium authoritative metadata and adoption. |
| TOOL-006/007 | Propagate Git utility failures and reconcile stale package status docs; Mycelium. No actual remote push is an audit test. |

Audit contract questions feed API design too: node/sequence ambiguity, trusted
structure versus escaped content, raw-text support and dashed attributes need
explicit decisions; bare CLI test defaults, wrapper permission/type flags,
JSR authentication and unrun install/hosted checks remain visible tooling limits.
See Arc 04 CDC's complete LQ/TQ disposition table rather than inventing new
confirmed defects from unresolved policy.

## Behavior-level acceptance

| Area | Required observable behavior | Evidence required before claiming delivery |
| --- | --- | --- |
| State and derivation | Repeated reads cache as specified; changed branches drop old dependencies; diamond graphs do not expose inconsistent state; same-value writes follow a documented equality policy | Public Lykn tests with execution counts, changed-branch and diamond controls; no implementation-mirroring assertions |
| Scheduling | Writes/read-your-writes, nested batching, effect timing, reentrant updates and exceptions follow one explicit contract | Recorded event traces including thrown cleanup/effect and cycle cases; no swallowed failures or timer guessing |
| Ownership | Nested roots/components own subscriptions/listeners/resources; dispose is defined and repeated unmount leaves no live work | Repeat real-browser mount/update/dispose; observable counters/listener behavior after disposal; bounded leak-oriented test |
| DOM bindings | Text, attributes versus properties, boolean values and event functions have explicit semantics; unrelated nodes retain identity | Browser assertions on node identity and event count, not only serialized markup |
| Composition | Ordinary functions/children/props work; dynamic values preserve observation; independent instances isolate state | Public consumer fixture written in Lykn; static-value negative control; no hidden globals |
| Conditionals/lists | Removed branches dispose; reorder preserves keyed item state/focus; duplicate keys have a documented diagnostic | Browser identity/focus/selection and cleanup assertions; insert/remove/reorder operations |
| Forms/accessibility | Input value/checked, labels, keyboard submission and focus behave as native controls; disabled/default prevention semantics documented | Browser interaction tests; focused keyboard/accessibility checks, not a new form framework |
| Async/errors | Loading/success/error are explicit; replaced or disposed work cancels/ignores late results; errors remain visible to the chosen boundary | Controlled out-of-order completions, rejected request, abort and unmount tests; deterministic fake service permitted at the network boundary |
| SSR/client composition | Server imports do not touch DOM; static routes need no Mycelium client payload; island props are validated/escaped; mount/hydrate behavior is honest | Server-only consumer, browser fixture, generated bundle/markup checks; mismatch policy if hydration is implemented |
| Types/packages | Public imports, useful declarations and runtime behavior agree in clean consumers; only intended files ship | Real Lykn build/dist and staged/registry dry-run evidence; separate install/type-check where wrapper support permits; upstream blockers reported |
| Smallness/performance | Zero third-party runtime deps is explicit; browser payload measured with stated entrypoint/options/compressor; unrelated DOM work bounded | Reproducible min+gzip report and traces. Historical ≤10 KB runtime+router and package targets are candidates to ratify, not current measurements |
| Developer loop | First app can be built, checked, run and tested through Lykn; errors identify user's source; examples use exact supported versions | Clean consumer runs, source-map/error probe, copyable commands; Project 07 records friction and teaching clarity |

Use native `Request`/`Response`, `fetch`, `AbortSignal`, `EventTarget` and DOM
behavior where appropriate. Their existence does not eliminate ownership,
race handling, supported-browser decisions or testing. No dependency on a
proposed TC39 browser implementation; no raw-HTML “convenience” API by accident.

## Decisions to settle before issuing Arc 07 slices

| Decision | Proposed starting point | Owner / resolution evidence |
| --- | --- | --- |
| Product semantic scope | React-inspired capabilities with fine-grained library runtime; no React compatibility promise | Duncan product adoption; preserved old/new intent crosswalk |
| Observable cell construction | Explicit library constructor; native read/write forms retained; ordinary cells remain ordinary | CDC design with CC review; interop probe plus constructor/type/error tests |
| Dynamic Hiccup representation | Explicit deferred bindings initially; no mandatory compiler specialization | Small Lykn authoring examples with static/eager controls; assess readability with Project 07 |
| Scheduling/error contract | Separate pure computed derivation from owned effects; define batch/flush order and exception handling before coding | CDC contract and CC adversarial traces; synchronous versus deferred flush remains a design decision |
| Root/component lifetime | Explicit owner/disposer; isolate state per mounted instance | Design traces for nested roots, removed branches and external subtree removal |
| Browser/support/budget | Declare target browsers and measurement fixture; preserve tiny-runtime intent | Actual available browser harness, bundle baseline and Operator budget decision |
| SSR bridge | Decide replace-on-mount versus hydration explicitly; defer generalized streaming protocol | Public API/identity sketch and targeted browser mismatch experiment; no silent destructive mount |
| Plugin/tooling gaps | Library code first; report proven Lykn CLI/compiler defects at their owner | Arc 04 findings; later source-map/declaration/browser evidence; no generated-output patches |

Further research is justified only where it resolves one of these decisions:
graph/scheduler traces, dynamic-site ergonomics, real-browser ownership/identity,
and a minimal SSR/mount experiment. These become bounded first slices in their
owning proposed arc. This Arc 05 pass stops here rather than implementing an
unreviewed framework under the name of research.

## Project 07 feedback contract

2026-12-16 receipt: Project07 packet at planning c578864 and its linked
roadmap, evidence/DevX/needs notes and final35-check HTTP log have been read.
Project06 v1.7 records item-by-item dispositions. Adopt the feedback as planning
requirements and boundary evidence; constructor/deferred-site/scheduler/owner
APIs are still decisions before Arc07. The first consumer input is Arc06's
reviewed SSR package baseline. Browser execution was unrun in Project07;
HTTP/storage/SSE checks do not substitute for library or browser acceptance.
Its dependency/config/abrupt-control/diagnostic/native/plugin/book findings
remain with Lykn and Project07 owners; no competing app/book/htmx work starts.

Project 07's practical outputs remain the new Lykn book chapter, working demo
and optional improvement feedback. It may proceed with measured platform
baselines and clearly labelled temporary app code. Mycelium must not claim
those app-specific implementations as accepted reusable framework APIs.

Useful feedback records contain: source/toolchain identity; smallest Lykn
reproduction; expected versus actual behavior; app/teaching impact; workaround
and its cost; logs/browser evidence; candidate ownership (Mycelium, Lykn,
application or docs); and a link to the originating Project 07 artifact.

CDC classifies received evidence into an existing audit disposition, a public
API requirement, a justified upstream issue, or app-only behavior. Keep a
traceable requirement-to-demo assertion map. Project 07 accepts its own chapter/
demo; Project 06 accepts library work through CDC+CC/Operator gates. Neither
project closes the other's ledger by assertion. A polished chapter is not
library acceptance, and a passing kernel test is not a functional application.

## Htmx and deferred breadth

An eventual integration contract should state which subtree Mycelium owns,
how external code disposes it before replacement, how new roots are mounted,
and how duplicate listeners/state are prevented. The active htmx library owns
its transport and swap behavior. No htmx clone, SSE patch protocol or special
htmx dependency is proposed here.

Keep Canopy conversion/Firebase plans as historical application studies. Do
not add authentication/database adapters, route ADTs, live REPL/HMR, a bespoke
compiler or generalized server-function protocol to the minimum reactive
increment. Reopen any of them from concrete consumer evidence and explicit
design/acceptance, not because it appears in the April architecture.
