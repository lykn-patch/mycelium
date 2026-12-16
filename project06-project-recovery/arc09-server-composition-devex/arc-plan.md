---
arc: arc09-server-composition-devex
status: proposed
version: "0.1"
---

# Server composition and the consumer workflow

Arc 05 proposal, 2026-12-16. Compose reliable SSR rendering, reactive client
ownership and a repeatable Lykn consumer workflow. Keep static pages free of
Mycelium client payload; add browser behavior only at explicit mounted roots.

Prerequisites: Arcs 06–08 public contracts, installed/staged package checks
and browser harness; practical Project 07 feedback. This arc composes DevX
checks already required throughout implementation, not postpones them all.

First bounded inquiry decides mount-versus-hydration semantics and prop/
serialization ownership. If replace-on-mount is chosen, document its identity
cost and never label it hydration. If hydration is chosen, prove node/state
reuse and define mismatches. Do not introduce a generalized server-function
serialization protocol, SSE morpher or mandatory framework compiler.

Candidate implementation slices after that decision:

- Explicit SSR/client-root composition, validated serialized props and safe
  server-only imports; no DOM access during server module import.
- External DOM ownership boundary: how to dispose before another library
  replaces a subtree, and mount a fresh root without duplicate work. Htmx
  implementation belongs to the separate active Lykn library.
- Clean Lykn consumer workflow: build/run/check/test/package commands, useful
  declarations/source maps/error locations, exact examples, supported-browser
  matrix and measured production payload. File concrete upstream issues where
  evidence proves tooling gaps; do not patch generated output.
- Receive Project 07 chapter/demo feedback and map each accepted library
  requirement to evidence and ownership. Its chapter/app remain its deliverables.

No live REPL/HMR bridge, bespoke bundler/compiler or router is required absent
new evidence. CDC+CC, independent acceptance and the normal no-push/no-release
boundary apply. Operator adoption precedes issued implementation slices.

Received Project07 feedback (planning c578864) sharpens the replacement
contract: one DOM owner per region; dispose Mycelium subscriptions/listeners/
timers/network work before htmx removes it; mount a fresh root once after
replacement. This is a proposed boundary to design/prove, not an installed hook
or adoption of htmx transport/SSE. Project07's browser assets compile and serve
but have no browser execution acceptance yet. Its DX01–05 native configuration,
root-only dependency relocation and abrupt-control/diagnostic repros belong to
Lykn; keep them explicit prerequisites where relevant, never hide generator
defects in a plugin. Its app/chapter can first consume Arc06's accepted SSR
package independently of completion of all reactive arcs. Old size numbers,
route DSL, custom compiler, broad state framework and HMR remain deferred
until measured consumer need justifies adoption.
