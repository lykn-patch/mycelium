---
arc: arc07-first-reactive-ui
status: proposed
version: "0.1"
---

# First useful reactive UI

Arc 05 proposal, 2026-12-16. Deliver a small Lykn reactive kernel together
with one owned browser UI vertical slice. Public state, derivation, events,
dynamic text/attribute binding and disposal must work together, independently
in two mounted instances. A standalone signal engine is not this outcome.

Prerequisites: reliable package/public-contract baseline from Arc 06; adopted
constructor, dynamic-site, scheduler/equality/error and ownership decisions;
an actual browser harness accessible through supported Lykn workflows. Report
missing CLI/browser capabilities as concrete owner issues, not fake DOM proof.

First slice is bounded design/evidence: compare a few idiomatic Lykn authoring
examples, define state/graph/flush/cleanup semantics and execute adversarial
graph traces plus a minimal browser mount. Explicit library-created cells are
the starting proposal; native `express`/`reset!`/`swap!` compatibility is feasible
per Arc 05's 12-assertion probe. Ordinary native cells are not implicitly reactive.
Explicit deferred view sites are the starting proposal; eager Hiccup is a
snapshot. Final APIs require review before an implementation prompt is issued.

Subsequent candidate slices implement the reviewed kernel and browser binding
composition. Handle dynamic dependencies, cached computed values, nested batch,
untracked reads, disposal, thrown callbacks and cycles deliberately. Publish
useful boundary types/docs, package consumer fixtures and a measured size baseline
alongside the first API. No benchmark claim from the feasibility experiment.

No React compatibility, VDOM, mandatory compiler changes, router, htmx transport,
database, full demo app or book chapter. Project 07 may supply small friction
examples and later consume delivered APIs; it owns its own app/book acceptance.
CDC+CC and independent acceptance apply to substantive implementation.

Project07 feedback received 2026-12-16 (planning c578864): its Field Notes app
already proves native forms/HTTP/SSR/storage; its eager native-cell control does
not contradict accessor interop. Consume that concrete application as external
pressure for dependency propagation, computed/effect scheduling, errors and
deterministic disposal. Constructor names, deferred-site representation,
flush/equality/error policy and root ownership remain unadopted decisions.
First accepted increment must compose state/events/dynamic DOM/lifetime in two
real browser roots, then Project07 independently integrates one island. Its
35 HTTP assertions prove no browser behavior and commission no second kernel.
