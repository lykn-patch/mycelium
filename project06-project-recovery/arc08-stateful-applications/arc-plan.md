---
arc: arc08-stateful-applications
status: proposed
version: "0.1"
---

# Stateful application behavior

Arc 05 proposal, 2026-12-16. Extend the accepted small reactive UI into
capabilities real applications require: conditional/keyed ownership, stable
identity, native forms/properties/events and safe asynchronous lifetimes.

Prerequisites: Arc 07's stable graph/owner/flush contract and real-browser
harness; concrete Project 07 app/teaching friction where available. Accept
feedback as evidence, not permission to take over its demo or database layer.

Candidate slices, detailed only after API design and adoption:

1. Conditional branches and keyed collections: insert/remove/reorder, duplicate
   key policy, identity/local-state preservation and disposed child effects.
2. Native form/property/event semantics: text value, checked, selection/focus,
   keyboard submit, disabled/default prevention and event options. Prefer
   platform controls; do not build an entire schema/form framework by default.
3. Async resources and visible errors: explicit loading/success/error data,
   abort/ignore stale work on replacement or disposal, useful ownership and
   error boundaries. Verify out-of-order completion, cancellation and rejection.

Keep pure derivation separate from effects. Model tagged domain states with
Lykn types/match where suitable; public boundary contracts and generated types
must remain useful. Test browser behavior, not only string output or happy-path
counters. Record payload costs before adding helpers to the core.

No auth/database adapters, htmx swaps, broad router/cache/query framework or
React Suspense compatibility. Reassess app-specific helper promotion against
more than one consumer need. CDC+CC/independent acceptance apply; Project 07
retains its own chapter/demo/feedback deliverables and gates.

Received Project07 Field Notes feedback (planning c578864) supplies concrete
future consumer cases: pending/error/success actions, keyed note identity and
focus, cancellation/stale responses and optimistic rollback. Its successful
SSE disconnect/application-disposal checks are server evidence; browser event,
focus and ownership evidence remains to be supplied here and in its consumer
arc. Do not infer replay/reconnect semantics or promote app/database adapters
into core. Generalized helpers need a second consumer and measured size delta.
