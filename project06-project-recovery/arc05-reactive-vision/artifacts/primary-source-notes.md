# Primary-source comparison

Read 2026-12-16 for product/design questions, not framework adoption. These
are bounded paraphrases; API compatibility, benchmark rankings and browser
support matrices are not inferred. Local language evidence is separately pinned.

| Source | Supported observation | Implication for Mycelium (our inference) |
| --- | --- | --- |
| [React: state as a snapshot](https://react.dev/learn/state-as-a-snapshot) | State updates request a new component render; event handlers see the state from their render | Recover declarative state-to-view behavior without implicitly copying render-snapshot or Hook-order semantics |
| [React: preserving/resetting state](https://react.dev/learn/preserving-and-resetting-state) | Tree position, component type and keys govern state identity | A small library still needs explicit identity rules for conditional and reordered UI; a counter alone is insufficient |
| [React: useEffect](https://react.dev/reference/react/useEffect) | External synchronization has setup/cleanup; cleanup runs before replacement and on removal | Ownership and deterministic disposal belong in the initial reactive design, with repeat mount/unmount tests |
| [Solid v1: fine-grained reactivity](https://v1.solidjs.com/advanced-concepts/fine-grained-reactivity) | Signals/observers support targeted updates; dependencies come from synchronous reads, with memos for derived values | Direct bindings fit historical Lykn intent. Dynamic dependency changes and async tracking boundaries require explicit tests |
| [Preact v10: signals](https://preactjs.com/guide/v10/signals/) | Signal identity is stable while `.value` changes; computed values track reads; effects have cleanup; batching groups updates | Native Lykn `.value` forms may be reusable. Specify equality, batching, effect ownership and disposal rather than inventing per-app conventions |
| [TC39 Signals proposal](https://github.com/tc39/proposal-signals) | Current README heading says Stage 1; this is a framework-oriented graph proposal. Effects, scheduling and ownership are not standardized by it | Do not depend on native availability or promise a one-line future migration. Mycelium must own its app-level lifecycle/scheduler contract |
| [MDN: addEventListener](https://developer.mozilla.org/en-US/docs/Web/API/EventTarget/addEventListener) | Listener options accept an AbortSignal; aborting removes the associated listener | Prefer platform event registration and explicit owner cleanup; test the chosen behavior in actual supported browsers |

The TC39 page still contains an old “Stage 0” sentence in its development-plan
section despite its Stage 1 heading. Record that internal drift rather than
treating old prose as a current standards schedule. No proposed signal API is
a settled browser feature or an adopted Mycelium dependency.

The Preact URL explicitly labels itself an older version guide; Solid is read
through its v1 documentation. These are semantic examples, not recommendations
to depend on those versions. We borrow no implementation from either guide.

## Local primary inputs

- `lang` main `7f7da5ab0884b7a981252e0665e2bc699c5973d7`:
  `skills/lykn/SKILL.md`, `docs/guides/09-anti-patterns.md`, `01-core-idioms.md`,
  `02-api-design.md`, `10-project-structure.md`, `00-lykn-surface-forms.md:103–139`.
  Follow actual CLI operations, root-level package source, typed boundaries,
  immutable bindings and controlled cell mutation. No custom project JS runtime.
- Executed compiler: local 0.6.0 from clean source
  `c12e0da7373079be16b7f06a6cf45687a486242c`. That release's
  `test/surface/cell_test.lykn` records plain-object construction and `.value`
  read/write expansion. The experiment inspects actual emitted output as well.
- Historical Mycelium architecture and bootstrap prompt, source modules and
  Git history: the companion vision assessment gives locators and distinctions.
- Project 07 plan v0.1 and AGENTS.md, read in place while untracked/active:
  context only, not a stable completed feedback packet. A later packet can
  refine requirements without assigning ownership of its app/book to this arc.

## Questions these sources do not settle

Explicit dynamic thunks versus compiler-assisted Hiccup specialization; public
cell constructor naming/branding; effect flush timing and cycle policy; exact
Hiccup fragment/attribute/event conventions; supported browser matrix; realistic
bundle budget; SSR hydration versus replace-on-mount behavior. These need local
design evidence and acceptance tests, not a popularity vote among frameworks.
