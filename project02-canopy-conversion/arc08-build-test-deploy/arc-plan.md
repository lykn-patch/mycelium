# Canopy conversion: build test deploy

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 2.11 Testing

**Current state:** Vitest with happy-dom for unit/component tests (~20 test files), Cypress for E2E (~6 suites). Tests cover models, routes, components, and utilities.

**Mycelium target:** `Deno.test` + `@lykn/mycl-test` for unit/SSR/route tests. Cypress remains for E2E.

**What changes:**
- Vitest test files rewritten using `@lykn/testing` macros (`suite`, `test`, `is-equal`, `ok`)
- happy-dom replaced by Mycelium's own SSR test utilities (render Hiccup to string, assert against output)
- React Testing Library patterns (render, screen queries) replaced by Hiccup data assertions (since templates are data, you can assert against the data structure directly without a DOM)
- Cypress E2E tests are framework-agnostic and require minimal changes (CSS selectors may shift)

**Testing advantage:** Because Hiccup templates are plain data, component testing becomes assertion over data structures rather than DOM queries. This is a significant DX improvement — `(is-equal (my-component props) [:div.expected ...])` replaces `expect(screen.getByText("...")).toBeInTheDocument()`.

### 2.12 Build & Deploy — Vite/Docker/GCP → Deno/Docker/GCP

**Current state:** Vite builds via React Router's build command, Tailwind CLI for CSS, Docker multi-stage build, deployed to GCP Cloud Run via `gcloud run deploy`.

**What changes:**
- Vite replaced by `@lykn/mycl-compiler` (lykn → JS) + esbuild (bundling)
- `lykn build` replaces `npm run build`
- Docker base image changes from Node.js to Deno
- GCP Cloud Run deployment is container-agnostic — no change needed
- Makefile targets adapt but structure remains

**Effort:** Medium. Build pipeline changes are well-understood; the risk is in Deno's GCP Cloud Run behavior (cold start time, memory profile).

---


### Phase 7: Build, Test, Deploy

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 7.1 | Build pipeline | `lykn build` → compile + esbuild + Tailwind | All Phase 5 | Medium |
| 7.2 | Unit test port | Convert Vitest tests to `@lykn/testing` / `Deno.test` | All Phase 2-5 | Medium |
| 7.3 | Cypress E2E adaptation | Update selectors if needed, verify all suites pass | All Phase 5 | Medium |
| 7.4 | Docker image | Deno-based Dockerfile, multi-stage build | 7.1 | Small |
| 7.5 | GCP Cloud Run deploy | Adapt Makefile targets for Deno container | 7.4 | Small |
| 7.6 | HMR / Dev experience | WebSocket HMR, signal-preserving reload, error overlay | 7.1 | Medium |
| 7.7 | Security header audit | Verify all DD-25 security headers present, CSP policy, Trusted Types | All | Small |


