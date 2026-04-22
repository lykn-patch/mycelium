# Canopy conversion: components

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 2.5 Templates — JSX → Hiccup

**Current state:** ~40 React components using JSX with Tailwind utility classes. Components range from simple (Spinner: 15 lines) to complex (OfferForm: ~500 lines with 20+ state variables).

**Mycelium target:** Hiccup vectors (`[:tag.class {:attr val} children]`).

**The mechanical translation:**

JSX to Hiccup is largely syntactic:

```jsx
// Current (JSX)
<article className="post">
  <h1>{post.title}</h1>
  {post.status === "draft" && <span className="draft">Draft</span>}
</article>

;; Target (Hiccup)
[:article.post
  [:h1 (:title post)]
  (when (= (:status post) "draft")
    [:span.draft "Draft"])]
```

**What changes fundamentally:**
- Conditional rendering: JSX's `{condition && <El/>}` / ternary → lykn's `when`/`if`/`match` expressions returning vectors or `nil`. This is a strict improvement when combined with ADTs (exhaustive matching replaces boolean flag soup).
- List rendering: `.map()` → `(map fn coll)`. Direct equivalent.
- Event handlers: `onClick={() => setState(...)}` → Hiccup event binding (syntax TBD in DD-27). The framework must define how island-side event handlers attach.
- `className` string concatenation with `twMerge()` → keyword + vector class syntax. Tailwind classes themselves are unchanged.
- HeadlessUI components (`Menu`, `Dialog`, `Switch`, `Transition`) → replaced by native platform APIs (Popover, `<dialog>`, CSS transitions) per Mycelium's platform-first policy. This is the single largest component-level change.

**HeadlessUI replacement map:**

| HeadlessUI Component | Platform Replacement | Notes |
|---|---|---|
| `Dialog` / `DialogPanel` | `<dialog>` element | Native modal with `showModal()`/`close()`, backdrop via `::backdrop` |
| `Menu` / `MenuButton` / `MenuItems` | Popover API | `popover` attribute + `popovertarget`, light-dismiss for free |
| `Switch` | `<input type="checkbox">` + CSS | Custom toggle styling via `:checked` pseudo-class |
| `Transition` / `TransitionChild` | CSS View Transitions or `@starting-style` | Native animation on element show/hide |

**Effort driver:** The template conversion is the highest-volume work (all 40 components). Most is mechanical, but the HeadlessUI replacement requires careful interaction design to ensure equivalent UX (focus management, keyboard navigation, transitions).

### 2.6 State Management — React Hooks + Context → Cells + Derived

**Current state:**
- `PortalContext` (React Context) provides global user, partners, query string
- `OfferContext` provides campaign name to offer form subcomponents
- `useState` for all local state (~100+ instances across codebase)
- `useEffect` for side effects (timezone sync, data loading, form validation)
- `useNavigation()` / `useSubmit()` from React Router for form state

**Mycelium target:** `cell` for local state, `computed` for derived values, `effect` for side effects, server-loaded data via loaders (no client-side fetching).

**What changes:**
- `useState(initialValue)` → `(cell initialValue)`. Direct 1:1 mapping.
- `useContext(PortalContext)` → Server-injected context via loader data. The global PortalContext pattern is actually an anti-pattern in a server-first architecture — most of its data (user, partners) should come from loaders, not client-side context. This is a **design improvement**, not just a translation.
- `useEffect(() => {...}, [deps])` → `(effect (fn [] ...))`. The dependency tracking is automatic (signal-based), which eliminates the dependency array — a common source of React bugs.
- `useNavigation().state` for form submission loading → Mycelium's `form-state` primitive (`Pending|Success|FormErrors` ADT). Another strict improvement.
- Offer form's ~20 `useState` calls managing interconnected fields → A single `cell` containing an immutable map, updated via `swap!` with pure transformation functions. This is the Clojure-atom idiom and dramatically simplifies the state model.

**What requires rethinking:**
- The admin "act-as" feature uses URL query parameters (`?acting_as=123`) preserved across navigation. In Mycelium, this maps to `url-state` — a first-class primitive. But the framework must ensure `url-state` persists across route transitions without requiring every link to manually append it.
- Form state serialization: Current code serializes arrays as pipe-delimited strings (`":|:"`) in hidden form fields. In Mycelium, forms should work without JS (progressive enhancement), so this pattern is valid — but lykn needs a clean way to declare form field serialization rules.

### 2.7 Forms & Mutations — React Router Forms → Mycelium Actions

**Current state:** All mutations use React Router `<Form method="post">` with hidden inputs. Actions parse `formData`, route by a `user-action` discriminator string, call model functions, and return redirects or error data. No form validation library — native HTML validation via `checkValidity()`.

**Mycelium target:** Per-route `action` functions with `form-state` ADT. Progressive enhancement (forms work without JS).

**What maps cleanly:** This is the highest-fidelity mapping in the entire conversion. React Router's loader/action pattern is exactly Mycelium's loader/action pattern. The `user-action` discriminator string becomes a proper ADT:

```
;; Current: formData.get("user-action") === "actAs"
;; Target:
(type UserAction (ActAs partnerId) (UpdateCampaign data) (DeleteOffer id))

(match (parse-action formData)
  (ActAs id)           (handle-act-as id)
  (UpdateCampaign d)   (update-campaign d)
  (DeleteOffer id)     (delete-offer id))
```

The `formData.get("user-action")` string-switching pattern used throughout Canopy is literally the motivating example for ADTs in UI state from the research doc.

**Effort:** Low. The pattern is already aligned. The work is syntactic translation + replacing string discrimination with ADT matching.


### 2.10 Third-Party Library Replacements

| Current Library | Role | Mycelium Replacement | Effort |
|---|---|---|---|
| `react` + `react-dom` | UI framework | Mycelium Hiccup renderer | Core conversion work |
| `react-router` | Routing + SSR | `@lykn/mycl-router` + `@lykn/mycl-server` | Core conversion work |
| `@headlessui/react` | Menu, Dialog, Switch, Transition | Native Popover, `<dialog>`, CSS | Medium — interaction parity |
| `firebase` (client) | Auth UI | Firebase REST API or Deno SDK | High risk — Deno compat |
| `firebase-admin` | Session/auth server | Firebase REST API or Deno SDK | **Highest risk item** |
| `express` | HTTP server | Deno native HTTP | Medium |
| `axios` | HTTP client (unused in main code?) | `fetch` (already used via portalFetch) | None |
| `moment` + `moment-timezone` | Date formatting | `Temporal` API (Stage 3) or Deno `date-fns` | Medium |
| `d3` | Charts | D3 works in Deno/browser — keep | Low |
| `@json2csv/plainjs` | CSV export | Pure function — port or keep | Low |
| `@uiw/react-json-view` | JSON display | Hiccup-based JSON tree component | Low |
| `tailwind-merge` | Class merging | Port or compile-time merge | Low |
| `bunyan` + GCP logging | Structured logging | Deno-native logging + GCP adapter | Medium |
| `@google-cloud/secret-manager` | Secrets | GCP REST API or Deno adapter | Medium |
| `@google-cloud/opentelemetry-*` | Observability | Deno OpenTelemetry support | Medium |
| `svix` | Webhooks | Svix REST API (platform-agnostic) | Low |
| `jsonwebtoken` | JWT signing | Deno `jose` library or `crypto.subtle` | Low |
| `marked` | Markdown rendering | Keep or use Deno equivalent | Low |
| `msw` | Test mocking | Deno-native test mocking | Medium |
| `cypress` | E2E tests | Keep (browser-based, framework-agnostic) | Low |
| `vitest` | Unit tests | `Deno.test` + `@lykn/testing` | Medium |


### Phase 5: Components (server-rendered + islands)

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 5.1 | Layout components | DefaultLayout, AppLayout, InfoLayout, ErrorLayout → Hiccup | 0.4 | Medium |
| 5.2 | Navigation components | NavPanel, Sidebar, Breadcrumbs, AuthDropdown | 5.1 | Medium |
| 5.3 | Base UI primitives | Buttons, Tag, Spinner, NoData, AlertMessage, CopyToClipboard → Hiccup (server-only, no JS) | — | Small |
| 5.4 | Table component (island) | Sortable table with CSV export — requires client interactivity | 0.6 | Medium |
| 5.5 | Modal → `<dialog>` | Replace HeadlessUI Dialog with native `<dialog>` | — | Medium |
| 5.6 | Dropdown → Popover | Replace HeadlessUI Menu with native Popover API | — | Medium |
| 5.7 | Toggle → checkbox | Replace HeadlessUI Switch with styled checkbox | — | Small |
| 5.8 | Filter & DateTimeFilter (island) | Interactive filtering with cell state | 0.6 | Medium |
| 5.9 | OfferForm (island) | Most complex component — ~20 state cells, timezone handling, expression builder | 0.6, 5.5, 5.6, 5.7 | **X-Large** |
| 5.10 | IncludeExclude (island) | Tag expression builder with AND/OR logic | 0.6 | Large |
| 5.11 | ActivationsTable (island) | Inline CRUD table with card management | 5.4 | Large |
| 5.12 | Admin forms | RecordForm, PartnerForm, Search | 5.5, 5.6 | Medium |
| 5.13 | Merchant forms | ConsentForm | 5.7 | Small |
| 5.14 | Partner management | List, BulkUpdate | 5.4 | Medium |
| 5.15 | D3 visualizations (island) | FunnelChart, BulletChart — D3 requires DOM | 0.6 | Medium |
| 5.16 | API Explorer (island) | Form + JSON viewer | 0.6 | Medium |
| 5.17 | Providers → context elimination | Replace PortalContext with loader-injected data | 4.1 | Small |


