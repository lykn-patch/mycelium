---
number: 1
title: "Mycelium Framework Architecture"
author: "default and"
component: All
tags: [change-me]
created: 2026-04-24
updated: 2026-04-24
state: Draft
supersedes: null
superseded-by: null
version: 1.0
---

# Mycelium Framework Architecture

**Status**: Decided
**Date**: 2026-04-24
**Session**: [mycelium naming + architecture foundation]

## Summary

Mycelium (`@lykn/mycl-*`) is lykn's reference web framework: zero-dependency,
server-first with islands, no VDOM, Hiccup-as-data templates, routes-as-ADT,
and a hard ≤10 KB min+gz runtime budget. It is a *library* built on top of
the lykn language, not a modification to it — DD-01 through DD-24 are
unaffected. Mycelium commits to the modern web platform as the primary
runtime and ships only what the platform does not already do.

## Decisions

### Name and package layout

**Decision**: The framework is **mycelium**, shipped as flat packages under
the `@lykn/mycl-*` prefix. `hypha` is reserved for an internal concept
(likely a single live SSE connection or island update channel) and does
not ship as a top-level package name.

**Package layout**:

| Package | Role | Target size (min+gz) |
|---|---|---|
| `@lykn/mycl-core` | Reactive primitives (cell, computed, effect, untrack, batch) | ≤1.5 KB |
| `@lykn/mycl-html` | Hiccup renderer (server string emit + client fine-grained DOM) | ≤3 KB |
| `@lykn/mycl-router` | Pattern-matched routes over Navigation API + URLPattern | ≤2 KB |
| `@lykn/mycl-server` | Streaming Response + SSE patch stream + loader/action dispatch | ≤2 KB |
| `@lykn/mycl-state` | Query/mutation/URL-state/form-state over cells | ≤2 KB |
| `@lykn/mycl-compiler` | lykn-to-JS with source maps, `.d.ts` emission, island specialization, dead-code elimination | N/A (dev-time) |
| `@lykn/mycl-dev` | HMR, REPL bridge, error overlay | N/A (dev-time) |
| `@lykn/mycl-test` | Component/SSR/route test kit over `Deno.test` | N/A (dev-time) |

**Runtime budget**: Runtime + router on a typical page ≤10 KB min+gz.
This is a load-bearing invariant, not a goal. Any PR that pushes a runtime
package over its budget without removing equivalent weight is rejected by
CI.

**Rationale**: Flat naming matches DD-33's three package kinds (runtime,
macro-module, tooling); nested naming (`@lykn/mycl/core`) mixes package
and path semantics in a way npm scoping resists. Hard size budgets are
load-bearing per Miller's Preact doctrine cited in the research doc —
*"without that 3kb line in the sand, it would just be too tempting to add
features without properly weighing their net benefit."*

### Architecture style: server-first with islands

**Decision**: Mycelium renders HTML on the server by default and ships
zero JavaScript for any component not explicitly marked as an island. The
architecture composes three styles from the 2026 consensus:

1. **Streaming SSR** via `ReadableStream` Response bodies.
2. **Islands** via an `^:island` metadata marker on components.
3. **Progressive enhancement** via per-route `loader` (GET) and `action`
   (mutation) functions that work without JS.

A fourth layer — the **SSE patch stream** — is available as a first-class
`Response` ADT variant for live-update UIs (Datastar-style).

**Rejected**: Qwik-style resumability. It fights a Lisp runtime model and
requires deep engineering investment for marginal benefit over islands +
SSE in this ecosystem.

**Rejected**: SPA-by-default. Violates the size budget, violates the
platform-first policy, and the research doc's expert consensus is
unambiguous that it is no longer the right default in 2026.

**Rationale**: Matches Fresh/Astro architecturally; matches Remix in
progressive-enhancement ergonomics; matches Datastar in streaming patches.
Each is independently swappable. None requires reinventing a runtime
lykn/kernel doesn't already provide.

### Reactivity: fine-grained signals, no VDOM

**Decision**: Mycelium has **no virtual DOM**. Reactivity is fine-grained
and signal-based: cells and computed values track dependencies at read
time; effects re-run on change; the HTML renderer binds cell reads
directly to DOM update sites.

**API alignment with TC39 Signals proposal (Stage 1)**:

- `cell` ≈ `Signal.State`
- `computed` ≈ `Signal.Computed`
- `effect` built on `Signal.subtle.Watcher`
- `untrack` ≈ `Signal.subtle.untrack`

The mycelium core does not depend on TC39 Signals (the proposal is still
Stage 1 and moving slowly by design), but keeps API shape compatible so a
future switch to the native implementation is a one-line change.

**Relationship to lykn surface**: `cell` is already a DD-15 surface form.
Mycelium's `cell` is the same cell — the framework reuses the language
primitive rather than introducing a parallel concept. `swap!` / `reset!`
continue to work. Mycelium adds `computed`, `effect`, `untrack`, and
`batch` as new primitives in `@lykn/mycl-core`.

**No CAS retry in `swap!`**: JavaScript is single-threaded; compare-and-set
semantics are vestigial. `swap!` is documented as *"apply pure function to
current value"*. This is a clarification of existing DD-15 semantics, not
a change.

**Rejected**: Proxy-based reactivity (Vue `reactive` style). Deep Proxies
bloat a zero-dep core, leak through destructuring, and fight a Lisp's
persistent-data ethos.

**Rejected**: Coarse-grained reactivity with re-render (React style). VDOM
diffing is exactly the kind of runtime work Harris's compile-time doctrine
rules out, and it makes INP ≤ 200 ms harder to hit.

### Templates: Hiccup as data

**Decision**: Templates are lykn vectors interpreted as Hiccup:
`[:tag attrs? & children]`. Templates are values, not strings, not a
second syntax.

```lisp
;; lykn input
(func post-view ((post :Post) :returns :Hiccup)
  [:article.post
   [:h1 (:title post)]
   (match (:status post)
     (Published date)  [:time {:datetime date} date]
     (Draft)           [:span.draft "Draft"]
     (Archived)        nil)
   [:div.body (:body post)]])
```

```javascript
// expected JS output (conceptual, exact emission deferred to DD-27)
function postView(post) {
  return ["article.post",
    ["h1", post.title],
    (() => { /* match IIFE per DD-20 */ })(),
    ["div.body", post.body]];
}
```

**Two renderer backends** (both ≤ a few hundred lines each):

1. Server backend emits an HTML string via concatenation (fastest possible
   SSR).
2. Client backend for islands binds cell reads to targeted DOM updates
   (fine-grained, no diff).

**Conditional rendering**: A child of `nil` is dropped by both renderers.
This is already idiomatic lykn; it requires no special framework syntax.

**Rejected**: JSX. Requires a second syntax the reader does not own; loses
macroability; fights homoiconicity.

**Rejected**: Tagged template literals (Lit/htm style). Templates become
opaque strings at read time, unreachable by macros.

**Rejected**: Web Components as the component substrate. Per Harris (2024)
and hard-won framework experience, WCs are a poor primitive to build a
framework on. Mycelium uses WCs where they are native (design-system leaf
components, Declarative Shadow DOM for streaming) and nowhere else.

**Deferred to DD-27**: concrete Hiccup interpretation rules
(attribute shorthand, keyword→class, event handler binding, children
flattening, fragment handling).

### Routing: routes as data, not files

**Decision**: Routes are defined as an ADT and matched bidirectionally —
the same definition parses URLs and generates them from constructors.
Routes are not derived from filesystem layout.

```lisp
;; lykn input (shape; exact syntax deferred to DD-28)
(type Route
  (Home)
  (BlogPost :id :int :slug :string)
  (User :name :string)
  (Search :q :string))

(defroutes app
  [[(s "/")                     Home]
   [(s "/blog" / int / string)  BlogPost  {:loader post-loader
                                           :action comment-action}]
   [(s "/user" / string)        User      {:loader user-loader}]
   [(s "/search" ?q)            Search]])
```

**Rejected**: File-based routing (Next, Fresh, Astro, SvelteKit). Hides
logic, duplicates loaders across sibling routes, and wastes lykn's
strongest feature — that routes as data and `match` as primary dispatch
make explicit routing *easier* to write than filesystem routing, not
harder.

**Rationale**: Follows Elm's `Url.Parser` and Clojure's reitit. Route
ADTs compose with `match` naturally; link generation is total (every
constructor produces a valid URL); and typo-resistance is a compile-time
property because unknown variants are unrepresentable.

**Deferred to DD-28**: the `s` parser combinator, segment DSL, query-param
handling, nested routing, 404 semantics.

### Platform-first: embrace, don't polyfill

**Decision**: Mycelium refuses to ship polyfills or framework reimplementations
of any Baseline-shipped platform API. The framework publishes idiomatic
lykn wrappers that bind Hiccup primitives directly to the platform.

**Embrace list** (April 2026 Baseline status):

| Platform API | Role in mycelium |
|---|---|
| Navigation API | Router internals |
| View Transitions (same + cross document) | Built-in page transitions, one-line opt-in |
| Popover API + `<dialog>` | Menu, modal, tooltip primitives (no JS logic) |
| URLPattern | Route parser uses it natively where available |
| Container Queries + `:has()` + `@scope` + `@layer` | Component CSS idioms |
| Declarative Shadow DOM | Streaming custom elements |
| Import Maps | Dev-mode module resolution (Deno-native) |
| Speculation Rules | Near-instant MPA navigation paired with View Transitions |
| Server-Sent Events | Patch stream primitive |
| Form-Associated Custom Elements | Custom input integration |
| Web Streams + streaming `Response` | SSR default render path |

**Not yet baseline, not adopted**: Temporal API (still Stage 3). Mycelium
uses `Date` and cell-wrapped values until Temporal reaches baseline.

**Rationale**: Per the research doc, as much as two-thirds of what older
frameworks had to polyfill is now native. Shipping those polyfills would
violate the size budget and the zero-dependency-in-compiled-output policy
that mycelium inherits from lykn.

### Security posture

**Decision**: Three hard rules, frozen at the architecture layer:

1. **Server-function references are HMAC-signed opaque IDs, never
   reflected module-path strings.** This is the direct lesson of
   CVE-2025-55182 and its four incomplete-fix follow-ups in React Server
   Components. Mycelium designs serialization *out*; it never deserializes
   attacker input into live references.

2. **Authorization enforced in middleware is also enforced at the
   handler.** Per CVE-2025-29927 (Next.js middleware bypass). Internal
   signaling headers are stripped at the entry boundary.

3. **Schema-validated arguments on every server function.** No implicit
   trust in serialized payload shapes.

**Rationale**: These are not defensive nice-to-haves. They are the two
most consequential security failures in the 2025 framework ecosystem,
and ratifying them at the architecture layer prevents re-litigating in
every component DD.

### Dependency policy

**Decision**: Zero runtime dependencies in any `@lykn/mycl-*` runtime
package. Dev-time tooling (compiler, dev server, test kit) may depend on
lykn's existing toolchain (Deno, Biome, astring) but no new third-party
libraries. esbuild is permitted for *production bundling only*, invoked
by `@lykn/mycl-compiler`, and is not part of any runtime.

**Inherits from lykn language policy** (DD-15, DD-20): compiled lykn
emits clean JavaScript with no framework runtime imports. `cell` compiles
to `{ value: x }`. Mycelium respects this.

**Rationale**: A zero-dep runtime is the only way to hit the 10 KB budget
honestly and the only way to stay auditable.

### The lykn-specific bet: REPL + compile-time specialization

**Decision**: Mycelium invests in two lykn-native capabilities that are
unavailable or impractical in mainstream JS frameworks:

1. **Slime/Swank-style REPL with live function redefinition in the
   running server *and* client.** Figwheel and Cursive proved this works
   for Lisp-on-JS. It is the single feature most likely to convert a
   skeptical developer.

2. **Compile-time template specialization.** Because Hiccup templates
   are homoiconic lykn data, the `@lykn/mycl-compiler` can walk them at
   macro-expansion time and emit specialized DOM update code, eliminate
   dead branches, hoist static subtrees, and produce fine-grained
   reactivity bindings without a runtime diff.

**Honest framing**: The research doc asserts *"the Lisp-specific win
isn't macros or parens — it's the REPL."* This DD records a partial
disagreement. The REPL is the most *visible* win. The architecture as a
whole — Hiccup-as-data, route ADTs, pattern-matched responses, compile-time
specialization — depends on homoiconicity in ways that would be impossible
in any non-Lisp host. Macros are load-bearing; they are just invisible to
the end user.

### What mycelium deliberately omits

**Decision**: Mycelium ships no:

- Virtual DOM or diff algorithm
- Global store abstraction (state primitives compose from cells)
- File-based router
- JSX or tagged-template HTML
- CSS-in-JS runtime
- Framework-invented animation library (View Transitions is enough)
- Framework-invented modal or tooltip library (Popover + `<dialog>`)
- Framework-invented form library (FACE + ElementInternals)
- Custom bundler (esbuild for prod, Import Maps for dev)

**Rationale**: Per Abramov, *"instead of adding applied features… find
what is the primitive that empowers everyone to create those specific
abstractions."* Each omission is a deliberate design force, not an
oversight.

## Rejected Alternatives

### SPA-by-default with client-side routing

**What**: Ship a React/Vue-like framework where the default is a
client-rendered SPA and SSR is a bolt-on.

**Why rejected**: Violates the size budget; violates the platform-first
policy; the 2026 expert consensus (Harris, Carniato, Schott, Hevery,
Miller) is unambiguous that it is no longer the right default.

### Qwik-style resumability

**What**: Serialize the full application state into HTML so the client
resumes execution without rehydrating.

**Why rejected**: Deep engineering investment; fights a Lisp runtime
model; provides marginal user benefit over islands + SSE patch streams
in the mycelium architecture.

### React Server Components architecture

**What**: Stream serialized component trees from server to client with
per-component server/client boundaries.

**Why rejected**: The CVE-2025-55182 deserialization RCE chain (and its
four incomplete-fix follow-ups) is the defining security failure of the
2025 framework year. The architecture treats strings as live module
references; mycelium refuses to inherit that threat model. Signed opaque
IDs + schema-validated arguments are the safer substrate.

### File-based routing

**What**: Derive routes from filesystem layout (Next, Fresh, Astro,
SvelteKit style).

**Why rejected**: Hides dispatch logic from the language's strongest
tool (`match`); duplicates loader logic across sibling routes; trades a
language-native capability for a filesystem convention.

### Deep-Proxy reactivity

**What**: Vue-style `reactive()` using Proxies for deep mutation
tracking.

**Why rejected**: Bloats zero-dep core; leaks through destructuring;
fights persistent-data ethos; explicit `cell` wrappers with immutable
values already match lykn's existing DD-15 semantics.

### Web Components as component substrate

**What**: Build mycelium's component model on Custom Elements + Shadow
DOM.

**Why rejected**: Per Harris (2024) and a decade of framework experience,
WCs are a poor primitive to build *on*. Mycelium uses WCs where they are
native primitives (design-system leaf components, Declarative Shadow DOM
for streaming) and not as the component model.

### Custom bundler

**What**: Write a mycelium-specific bundler.

**Why rejected**: esbuild exists, is fast, is stable, and solves the
problem. Import Maps cover dev mode. Writing a bundler would consume
years of engineering effort for no user-visible benefit.

## Edge Cases

| Case | Behavior |
|------|----------|
| A component marked `^:island` inside a non-island parent | Server renders both; client hydrates only the island with a serialized-prop boundary. |
| A `nil` child in a Hiccup vector | Both renderers drop it silently. No warning. |
| A route with no `loader` but a form submission | `action` runs; progressive enhancement works without JS. |
| SSE connection drop during streaming | Client reconnects with `Last-Event-ID`; server replays missed patch events. Details in DD-29 (server runtime). |
| Compile-time specialization fails for a template | Compiler emits an error with source location; no fallback to runtime interpretation. |
| A cell mutated outside any effect | Allowed. Cells are not tied to component lifecycles. |
| A route URL matches multiple patterns | First match wins, order-sensitive in the route vector. Lint warning if two patterns are provably overlapping (deferred to linter). |

## Dependencies

- **Depends on**:
  - DD-15 (surface language architecture — `cell`, `match`, keywords, `type`)
  - DD-17 (type + match — route ADTs)
  - DD-20 (Rust surface compiler — mycelium's compiler extends the existing toolchain)
  - DD-21 (exhaustiveness — route matching uses it)
  - DD-33 (package kinds — mycl packages are `runtime` kind)
- **Affects**:
  - DD-26 through DD-32 (to be written): mycelium component DDs depend on this architecture
  - Implementation plan for mycelium v0.1.0 (to be written after DD-32)

## Open Questions

- [ ] Exact emission strategy for Hiccup templates (DD-27)
- [ ] Route combinator DSL (`s`, `/`, `?q`) syntax (DD-28)
- [ ] SSE patch event ADT and morpher implementation (DD-29)
- [ ] Island boundary serialization format and prop validation (DD-30)
- [ ] State primitives (query, mutation, URL-state, form-state) API (DD-31)
- [ ] REPL/HMR protocol — WebSocket + filesystem watch, signal-preserving component reload (DD-32)
- [ ] Versioning: does mycelium follow lykn's version or its own? (Leaning toward independent `@lykn/mycl-*` versioning with documented lykn-version compatibility ranges.)
- [ ] Do we bless a default authentication/session library, or leave it to users? (Current lean: leave it; provide a documented integration pattern instead.)
