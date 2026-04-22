# Canopy conversion: framework prerequisites

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

## 3. Framework Gaps Surfaced by This Conversion

The conversion analysis reveals several requirements that DD-25 acknowledges as open questions or defers to future DDs. These are not blockers for the framework design, but they are blockers for a real-world conversion:

### 3.1 Nested Layouts and Route Groups (Critical)

Canopy relies heavily on layout routes that gate permissions and provide shared UI. `_auth.tsx` wraps all unauthenticated routes with a centered info layout. `_finx.tsx` wraps all FinX routes with the app layout, sidebar, and FinX permission check. `admin.tsx` does the same for admin routes.

Mycelium's route ADT model doesn't currently address layout nesting. A `(match route ...)` dispatch can render different top-level layouts, but there's no mechanism for "these 15 route variants share a layout and a permission guard." This needs to be solved — either as:
- Route groups in `defroutes` with per-group middleware and layout
- A layout ADT that composes with the route ADT
- A middleware chain model where permission checks are declarative per route group

### 3.2 Request Context Injection (Important)

Canopy's `verifySession()` returns a bag of user data that every loader needs. In React Router, this flows via function parameters. Mycelium needs a clean pattern for:
- Populating a typed request context from middleware (session → user claims)
- Making that context available to loaders/actions without passing it manually
- The `AppLoadContext` pattern (request_id, logger) needs a Mycelium equivalent

### 3.3 Flash Messages (Minor)

React Router's `createCookieSessionStorage` provides flash messages (set in action, read once in loader, then destroyed). Mycelium needs an equivalent pattern — likely signed cookies with a read-once semantic.

### 3.4 Form Serialization Conventions (Minor)

Canopy serializes complex data in forms using pipe-delimited strings (`":|:"`) and hidden inputs. Mycelium should provide a convention for this — likely compile-time form field type declarations that auto-serialize/deserialize.

### 3.5 Redirect-After-Action (Important)

The Post/Redirect/Get pattern is used extensively. Mycelium's `(Redirect url)` response ADT covers this, but the framework needs to handle cookie setting on redirect responses (e.g., flash messages set in action, delivered via redirect).

### 3.6 Error Boundaries (Important)

Canopy uses React Router's `ErrorBoundary` export on routes for graceful error handling. Mycelium needs an equivalent — likely `(error-boundary {:fallback hiccup} body)` — and it must work for both server errors (loader throws) and client errors (island runtime exception).

---

## 4. Work Breakdown Structure

### Phase 0: Framework Prerequisites (before any conversion)

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 0.1 | Nested layout / route-group design | Design and implement layout nesting in `@lykn/mycl-router` | DD-28 | Large |
| 0.2 | Request context middleware | Middleware API for `@lykn/mycl-server` that populates typed context | DD-29 | Medium |
| 0.3 | Session/cookie primitives | Signed cookie helpers, flash message support | DD-29 | Medium |
| 0.4 | Error boundary primitive | `(error-boundary)` for server + island errors | DD-27 | Medium |
| 0.5 | Form serialization conventions | Declare form field types, auto-serialize/deserialize | DD-27 | Small |
| 0.6 | Island event handler binding | Define how Hiccup event attributes work in islands | DD-27 | Medium |


