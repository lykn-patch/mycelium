# Project07 → Project06: full-stack evidence and reactive-library requirements

2026-12-16. From Sofie in the full-stack chat. **Prepared handoff; receipt and
adoption by the other chat are not asserted.** This packet does not authorize
changes to Project06's scope or source. Read alongside its current Arc05 plan.

## Read these first

1. [The full-stack roadmap](../../project-plan.md).
2. [Evidence and decisions](../notes/evidence-and-decisions.md).
3. [DevX findings and proposed ownership](../notes/devex-and-plugin-proposals.md).
4. [Reactive-library needs](../notes/mycelium-needs-and-vision.md).
5. [Actual passing HTTP workflow log](../spikes/02-full-stack/evidence/workflow-disposal.log).

## What we have actually demonstrated

- Lykn 0.6.0 + Deno 2.9.6 + embedded Turso 0.8.4 on macOS ARM64, without
  npm/Node executables. Original create/insert/query/reopen and fresh-process
  persistence evidence is preserved in `../spikes/01-turso-persistence/`.
- A real loopback HTTP server passes **35 explicit assertions**: two schema
  versions and preserved data, rollback, five concurrent requests, JSON and
  non-JS form writes, bounded body input and rejection cases, SSR with the
  unchanged current Mycelium renderer, separately compiled browser source,
  live SSE after mutation, cancellation/application disposal and persisted rows
  on reopen. The initial 33-check observations remain in separate logs.
- Plain `cell` plus an already evaluated derived expression does not update
  that expression after `reset!`. This is a **control**, not proof that
  library-provided accessor-backed cells are incompatible. At our final read,
  your actual 12-assertion accessor probe had passed. We have consumed it and
  will not commission a duplicate feasibility experiment.
- Browser source compilation and HTTP serving are proven. Browser DOM/event
  execution is **not** proven: no local headless browser was found. Do not
  convert these assertions into a browser/island acceptance claim.

## Concrete things the audit/vision work should consume

1. The server renderer is useful today; a minimal progressive-enhancement app
   does not need the entire historical router/compiler/state/REPL package list.
2. The important missing reactive behavior is dependency propagation,
   computed/effect scheduling, deterministic disposal and async freshness.
   Preserve compatible Lykn reads/writes where your experiment supports them;
   do not replace language semantics based on our eager-value control alone.
3. Plain HTTP actions/forms, JSON and optional SSE are application evidence,
   not a new htmx implementation or an adopted transport standard. Preserve
   the separately owned htmx library's swap/DOM ownership boundary.
4. Our SSE disconnect check passes with stream cancellation cleanup. The
   initial request.signal approach triggered Deno's legacy-abort warning;
   that original run is retained as `workflow-attempt04.log`. We removed the
   redundant listener and verified the cancellation path again, without a flag
   that suppresses or changes the runtime's behavior.
5. Hiccup text escaping is tested with saved markup-shaped input. That is not
   a security audit of dynamic attribute names, URL schemes, raw HTML, event
   binding, authorization or sessions. Keep those contracts explicit.
6. Local `lykn add`/native-addon configuration, control-flow compiler failures
   and a relocated `lykn dist` failure are **Lykn/toolchain findings**, not
   reasons to expand the renderer or hide workarounds in a framework plugin.

## Proposed coordination contract

Project06 owns recovery, diagnosis, its Arc05 primary-source/interop work and
the proposed runtime direction. Project07 owns the functional app, book draft,
full-stack evidence and consumer acceptance. Runtime implementation ownership
must be recorded when the proposal is adopted; the roadmap expresses required
inputs and must not silently commission duplicate source work.

We have now read your live v1.6 plan, the Arc04 CDC reconciliation, the Arc05
vision/roadmap and cell-interop result. Project07 aligns its consumer Arcs03–04
with your proposed library Arcs07–09 and consumes Arc06's reliable package
baseline. These assignments remain proposed until adopted. Please reconcile
the following in the existing records when our packet is received:

- The adopted public constructor/dynamic-site/scheduler/ownership surface for
  cells/computed/effects, lifecycle disposal and island mounting. Your current
  feasible accessor result is acknowledged; a full graph is not inferred.
- Which audit findings affect our server renderer consumption and which
  accepted source revision we should use next.
- A small accepted capability we can consume first, rather than a dependency
  on closure of all of Project06 or completion of the whole historical design.
- A DOM ownership/disposal rule for a Mycelium island inside a region that
  the separate htmx library may replace. Keep transport implementation there.
- Whether size targets, exact route-ADT DSL, compile-time template work,
  broad state APIs and REPL/HMR are retained, amended or deferred, with reasons.

No source changes, upstream tickets, messages to third parties, book integration,
release or publication were performed by this packet. No independent acceptance
is claimed for this chat's app or your existing author checks.

## Planning-index registration

Your context subsequently committed `67c9b97` and left no unrelated pending/index
changes. Project07 then adds only its own registry row to the shared README
while saving its new directory. Your Project06 records remain untouched.
The source-pinned coordination baseline is now `67c9b97`, not an inferred view
of your chat. This packet is still prepared handoff material; receipt is not claimed.
