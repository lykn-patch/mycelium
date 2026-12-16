---
arc: arc06-reliable-contracts
status: active
version: "1.0"
---

# Reliable renderer and delivery contracts

Duncan adopted Arc06 for execution on2026-12-16: full arc with CDC+CC in
Autonomous Mode, audit repairs, owning upstream Lykn fixes, renderer/package/
types/normal entrypoint verification. Stop at Arc06; Arcs07–09 stay proposed.
Preserve Arc04 diagnosis before repairs. No package publication/release/push.

Outcome: existing public renderer and delivered package shape are dependable
before reactive-runtime work. Every accepted audit finding gets a concrete
fix/deferred/upstream disposition. Never patch generated output to pass checks.

## Compact Autonomous preflight

- Source codex/project06-arc06-contracts, .worktrees/arc06-contracts, starts
  e47f09e12cfde87594ed41c98645cc7bd3d8248a. CC exclusively owns source mutation,
  index and output until review handoff; CDC then owns review/output.
- Planning existing orphan planning/.worktrees/planning; CDC owns Project06
  only. Preserve Project07 records and all unrelated work.
- Explicit selected dispatch: CDC gpt-6.1-sol High; CC gpt-6-luna High with
  fresh context. Requested settings observable; backend identity not known.
  One implementer and CDC independent reviewer. Root/Operator higher-scale gate.
- Native appCLI, upstream contributor Cargo/Deno/Make allowed. No bypass flags,
  no owner/release mutation/integration, remoteCI, publication, pushes or release.
- Dedicated upstream candidate may start at c12e0da7; reviewed immutable pin
  can be consumed locally. Preserve stash54425c81f3d24b3b3fe7af065e5ddd5755dd32c7.
- License decision from Duncan: restore Apache-2.0 and keep existing attribution
  2026 Lykn Patch unless later corrected. This resolves TOOL-001 Operator gate.
- Five numbered repair iterations maximum per slice. Preserve issued prompts.
  CDC verification/closing report/retrospective at slice close; composition gate
  and retrospective at arc close. Self checks never independent acceptance.

## Sequential slice plan

1. slice01-renderer-contracts: LYKN-001–004; case-insensitive void identity,
   browser LF preservation, linear attr transformation, real source formatting.
2. slice02-delivery-contracts: TOOL-002–005 upstream generator/declarations,
   reviewed Mycelium pin adoption, package source metadata and Apache consistency,
   clean installed consumers/types and permitted publication dry-runs.
3. slice03-normal-entrypoints: TOOL-006/007, Make failure propagation, normal
   format/check/CI coverage, truthful docs and integrated final checks.

Initial issued prompt: slice01-renderer-contracts/cc-prompt.md. Ledger rows
R01–R04 retain all original meanings. Artifacts default to owning slices.
Project07 feedback is received; its 35HTTP assertions and toolchain friction
inform Project06 plans, never imply browser/library acceptance. Project07 owns
book/demo/consumer acceptance; separate htmx library owns transport/swaps.
No reactive API, router/database/auth/htmx implementation in this arc.
