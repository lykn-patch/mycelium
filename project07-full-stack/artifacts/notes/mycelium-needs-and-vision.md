# Mycelium: keep the reactive library small and make it useful in an app

## Source checkpoints

This assessment distinguishes three things: Duncan's current statement of
intent, preserved architecture claims, and behavior present in source.

- Duncan describes the original goal as a tiny implementation of a useful
  subset of React for Lykn developers. That statement is the current product
  intent. We did not locate an older separate specification proving more detail.
- The preserved April architecture is in
  [Project01 framework design](../../../project01-framework-foundations/framework-design.md)
  and its precursor. It says server-first/islands, fine-grained signals, no
  VDOM, Hiccup, routes as data and a10KB target, then expands into eight packages,
  specialized compilation, streaming/SSE, broad state APIs, REPL/HMR and testing.
  Draft metadata and a Decided heading coexist; preservation is not fresh
  ratification of each decision or its historical ecosystem/security assertions.
- Mycelium source consumed here is `e47f09e12cfde87594ed41c98645cc7bd3d8248a`:
  an umbrella placeholder and the real HTML renderer. The four renderer source
  files copied into the PoC match those source bytes in the preservation check.
  The graph, computed/effect APIs, client DOM renderer, islands and router are
  not established by that implementation.
- Project06 initially stood at planning `4616a53`: recovery/toolchain checks
  delivered, full audit not yet opened. During this pass it advanced to
  `9dd97c4`, plan v1.5: Arc04 diagnosis authorized and Arc05 reactive-vision
  inquiry opened. Its untracked Arc05 plan reserves the book/demo to Project07
  and htmx implementation to a separate library. We read these live records;
  they are not a read of the other chat's hidden reasoning or a completed audit.

At the final read its live v1.6 had progressed further. Arc04's CC diagnosis
and CDC reconciliation accept11 findings for follow-up (six Medium, five Low,
no High/Blocker). Arc05 has a passing12-assertion accessor-cell experiment and
a recorded roadmap proposal. We read those actual files; their source commits
and adoption must be reconciled once the other writer finishes. Diagnosis
acceptance is distinct from fixing the findings or accepting prior recovery.

## How much of the original vision survived?

The small reactive UI-library idea survived in Hiccup components, explicit
state, computed values/effects and targeted DOM updates. The architecture
changed the technical means from a React-like render model to fine-grained
reactivity and extended the product into a much larger server framework.

That wider vision contains useful ideas, but it is not a prerequisite for a
good first reactive application. The PoC demonstrates HTTP, forms, SQL and
server rendering using platform APIs and today's renderer. The implementation
gap is much larger than a missing database adapter: there is not yet an accepted
client reactive graph or component lifetime contract.

## Proposed minimum useful contract

| Capability | Observable acceptance in the reference app |
| --- | --- |
| State interoperability | Supported Lykn reads/reset!/swap! work with the selected library cell representation; ordinary cells retain documented semantics |
| Computed values | Dependencies propagate once with diamonds, dynamic branches, batching and equality behavior explicitly tested |
| Effects and disposal | Mount creates owned subscriptions; unmount removes effects, listeners, timers and network work exactly once; errors cannot strand the graph |
| DOM bindings | Text, attributes, conditional regions and keyed lists update predictably; unrelated edits preserve input focus/selection and local DOM state |
| Async actions and queries | Pending/error/success is represented in data; stale responses cannot overwrite newer state; cancellation and optimistic rollback have explicit semantics |
| Progressive enhancement | A server-rendered form works before an island mounts; events are not attached twice; initial state/props have a bounded, validated serialization contract |
| Optional server push | Application invalidation can trigger a refresh; subscriber cleanup is tested; durability/replay is a separate optional transport contract |
| Browser evidence | Real browser interactions, reload persistence, errors, mount/dispose and keyboard/form behavior are exercised; HTTP-only tests are labelled accordingly |

The plain-cell control in our log establishes only that an eager value is not
magically recomputed. Project06's actual 12-assertion probe now establishes that
library-owned accessors can receive express/reset!/swap! operations. That is a
plausible library-only path and complements our control. It does not turn native
plain cells or eager Hiccup snapshots into a reactive graph. Constructor naming,
dynamic binding sites, scheduling and disposal remain explicit design choices.

## Product boundary recommendation

Keep a dependency-free Mycelium reactive/DOM core. Provide a small server
adapter using Request/Response and Hiccup, plus an explicit mount/dispose island
boundary. Keep Turso, database migration tooling, session providers, app
configuration and development process supervision optional and separately owned.

Use native URL dispatch for the first app; a bidirectional route ADT may be a
later valuable feature. Do not require its historical DSL before the starter
works. Likewise template specialization, a custom REPL bridge and HMR should
earn their place through measured needs after correctness/lifetime behavior is
accepted. Revalidate size and browser/platform targets on the real chosen
implementation; do not present old numeric budgets as measured results.

For htmx interoperability, one region must have one DOM owner. Mycelium needs
to expose mount/dispose and externally initiated replacement cleanup; the
separate htmx library owns its transport/swap integration. Our native SSE/form
PoC is application evidence, not a competing htmx library or an adopted protocol.

## Work to coordinate with Project06

Read its actual Arc04 report and Arc05 interop/vision results before adopting
an API. Ask for the smallest accepted source/API input we can consume, not
closure of the entire recovery project. Cross-reference
[the feedback packet](../coordination/project06-feedback.md) and agree the
implementation owner for each runtime capability. Project07 owns consumer
evidence, tutorial progression and the integrated app; it must not silently
duplicate runtime work proposed by the other chat.

The other chat's recorded recommendation is now concrete: Project06 Arc06
repairs accepted renderer/package contracts; Arc07 delivers the first owned
reactive browser UI; Arc08 adds keyed/conditional identity, forms and async
lifetimes; Arc09 composes SSR/client/consumer workflow. Project07's corresponding
arcs consume those accepted inputs and supply practical acceptance pressure.
The kernel/DOM implementation should remain in that proposed library scope.

Relevant recorded audit dependencies:

| Upstream diagnosis | Full-stack impact and gate |
| --- | --- |
| LYKN-001 mixed-case void elements; LYKN-002 initial textarea newline | Current lowercase input/text rendering does not test those contexts. Accept upstream regression fixes before a general renderer/textarea teaching promise. |
| LYKN-003 quadratic attribute copying; LYKN-004 format drift | Let Project06 own focused repair and regression/format evidence; no local renderer fork or unsupported performance claim. |
| TOOL-001 MIT text versus Apache metadata | Preserve input provenance; Duncan must choose intent before publication. The vendored renderer retains its existing LICENSE; this pass does not relicense Mycelium. |
| TOOL-002 declarations; TOOL-003 package README; TOOL-004 repository metadata; TOOL-005 package population | App/tutorial cannot infer typed, documented or clean published consumption from a local import. Consume accepted generator/package fixes and clean consumer proof. |
| TOOL-006 masked Make Git failures; TOOL-007 stale status/version prose | Keep failures visible and capability/status claims precise in the reference workflow and chapter. |

The full primary register is Project06's
`arc04-lykn-code-audit/slice01-full-surface-audit/artifacts/cdc-reconciliation.md`.
This note consumes the audit's recorded diagnosis; it is not another audit.

The other context subsequently committed these actual audit/vision records as
`67c9b97`. This is the final pinned planning checkpoint consumed by Project07;
it does not mean the proposed runtime APIs or source repairs have been adopted.

No user-controlled event-attribute/URL scheme/raw-HTML security guarantee is
inferred from our successful text-escaping test. That contract belongs in the
renderer audit and the eventual DOM binding design. Authentication/session
and public deployment readiness remain later app/system acceptance work.
