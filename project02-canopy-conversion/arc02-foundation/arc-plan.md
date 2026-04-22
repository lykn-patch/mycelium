# Canopy conversion: foundation

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 2.1 Runtime & Server — Express/Node → Deno

**Current state:** Express v5 on Node.js, with `@react-router/express` adapter, `@react-router/node` for streaming, custom `entry.server.tsx` handling SSR with streaming and bot detection.

**Mycelium target:** Deno-native HTTP server, streaming `Response` objects with `ReadableStream` bodies, no Express.

**What changes:**
- Express middleware chain (rate limiting, static files, request ID injection) must be reimplemented as Deno middleware or Mycelium server primitives
- `entry.server.tsx`'s bot-detection streaming logic maps to Mycelium's streaming SSR (this is architecturally aligned — the current code already uses `ReadableStream`)
- Node-specific APIs (`process.env`, `node:stream`) become Deno equivalents (`Deno.env`, web streams)
- The `@react-router/serve` production server is replaced entirely by Mycelium's server runtime

**What maps cleanly:** The streaming SSR pattern is already the Mycelium default. The `Response`-based API is web-standard and Deno-native.

**Risk:** Express rate-limiting middleware (`express-rate-limit`) has no direct Deno equivalent in scope. Mycelium's server runtime (DD-29, not yet written) needs to address this.


### 2.3 Authentication & Session — Firebase → ?

**Current state:**
- Client: Firebase JS SDK for email/password + Google OAuth
- Server: Firebase Admin SDK for token verification, session cookie creation (8-hour expiry), custom claims validation, user management (CRUD, password reset)
- Session: httpOnly cookie (`byn_session`) created via `admin.auth().createSessionCookie()`
- Flash messages: React Router's `createCookieSessionStorage` with signed cookies

**Mycelium target:** Mycelium deliberately does not ship an auth library (DD-25 open question: "Do we bless a default authentication/session library?"). The design doc recommends a "documented integration pattern."

**What this means for conversion:**
- Firebase is an **external dependency** that Mycelium must accommodate, not replace. The Firebase Admin SDK runs on Node.js; its Deno compatibility needs verification or a REST API fallback must be used.
- Session cookie creation/verification via Firebase Admin is the core auth primitive. In Mycelium, this becomes a middleware function that populates a request context — architecturally identical to `verifySession()` today.
- The `byn_session` cookie settings (httpOnly, Secure, SameSite=Lax) already align with Mycelium's DD-25 security posture (`HttpOnly; Secure; SameSite=Lax; __Host-`). Adding the `__Host-` prefix is the only delta.
- Flash session storage needs a Mycelium equivalent. Cookie-based flash is simple enough to build from `cell`-based server state or signed cookies.

**Risk:** Firebase Admin SDK Deno compatibility is the single biggest migration risk in the entire project. If it doesn't work on Deno, the alternatives are: (a) use Firebase's REST API directly, (b) run a thin Node.js auth service, or (c) migrate to a Deno-native auth solution.

**Framework requirement surfaced:** Mycelium needs a session/cookie primitive in `@lykn/mycl-server` — not a full auth library, but signed-cookie helpers and a middleware pattern for request context injection.

### 2.4 Data Fetching — portalFetch + Loaders → Mycelium Loaders + Query Cells

**Current state:** All server-side data fetching flows through `portalFetch()`, which constructs URLs from env vars, attaches auth headers, logs requests/responses, and throws structured errors. Ten model files wrap `portalFetch()` with domain-specific logic. Route loaders call model functions and return data to the component.

**Mycelium target:** Per-route `loader` functions (architecturally identical), with the option of `query` cells for client-side cache/stale-while-revalidate.

**What changes:**
- `portalFetch()` is pure fetch + env vars + logging. It translates almost line-for-line to lykn — `fetch` is a web standard available in Deno.
- The `{data, status, api_request_id}` response shape is a natural ADT: `(type ApiResponse (Ok data requestId) (Err errors status requestId))`. This is a **strict improvement** — the current code uses thrown objects for errors, which is stringly-typed and easy to mishandle.
- Model files become lykn modules with typed functions. The imperative transformation logic (date parsing, expression building) maps to functional pipelines with threading macros.
- `Promise.all()` for parallel fetching in loaders has a direct equivalent in lykn/Deno.

**What maps cleanly:** The loader/action pattern is architecturally identical between React Router and Mycelium. The `portalFetch` wrapper is framework-agnostic. Model files are already separated from UI concerns.

**Effort driver:** This is largely mechanical translation. The effort is proportional to the number of model files (10) and their complexity. The offers model is the most complex (~400 lines with timezone handling and expression parsing).


### Phase 1: Foundation (server, auth, data layer)

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 1.1 | Deno server bootstrap | HTTP server, static files, middleware chain, rate limiting | 0.2 | Medium |
| 1.2 | Firebase integration | Verify/port Firebase Admin SDK to Deno; fall back to REST API if needed | — | Large (high risk) |
| 1.3 | Session management | Port `session.server.ts` — cookie creation, verification, claims extraction | 0.3, 1.2 | Medium |
| 1.4 | `portalFetch` port | Translate HTTP client wrapper to lykn — URL construction, headers, logging, error ADT | — | Small |
| 1.5 | API response ADT | Define `(type ApiResponse (Ok data id) (Err errors status id))` | — | Small |
| 1.6 | Environment config | Port env var handling to Deno.env; GCP Secret Manager integration | — | Small |
| 1.7 | Structured logging | Port bunyan logging to Deno-native + GCP Cloud Logging | — | Medium |
| 1.8 | OpenTelemetry setup | Deno OpenTelemetry with GCP trace/metrics exporters | — | Medium |


