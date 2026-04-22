---
project: project02-canopy-conversion
status: historical-proposal
depends-on: ["project01-framework-foundations", "Firebase/Deno compatibility result"]
blocks: []
related: ["project01-framework-foundations", "project03-firebase-auth"]
---

# Canopy conversion

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

This is a preserved proposal, not evidence of implementation or adoption. The numeric project ID is a stable local identifier, not dependency order. The original phase numbers/letters and work-item IDs are retained below the new arc names. Work-item tables are not automatically promoted to slices: no execution prompts, sized slice contracts or acceptance records survive. No synthetic ledgers or closure records are supplied. Technical claims and estimates are historical and have not been refreshed.

| Arc | Original scope |
| --- | --- |
| [arc01-framework-prerequisites](arc01-framework-prerequisites/arc-plan.md) | Phase 0: Framework Prerequisites (before any conversion) |
| [arc02-foundation](arc02-foundation/arc-plan.md) | Phase 1: Foundation (server, auth, data layer) |
| [arc03-domain-models](arc03-domain-models/arc-plan.md) | Phase 2: Domain Models (10 modules) |
| [arc04-domain-adts](arc04-domain-adts/arc-plan.md) | Phase 3: Types → ADTs |
| [arc05-route-tree](arc05-route-tree/arc-plan.md) | Phase 4: Route Tree |
| [arc06-components](arc06-components/arc-plan.md) | Phase 5: Components (server-rendered + islands) |
| [arc07-styling-assets](arc07-styling-assets/arc-plan.md) | Phase 6: Styling & Assets |
| [arc08-build-test-deploy](arc08-build-test-deploy/arc-plan.md) | Phase 7: Build, Test, Deploy |
| [arc09-verification-hardening](arc09-verification-hardening/arc-plan.md) | Phase 8: Verification & Hardening |

The excerpts below retain the source context, risk/dependency analysis and estimates. Original references remain unchanged.

# Canopy → Mycelium: Full Conversion Analysis & Work Breakdown

**Date:** 2026-04-22
**Scope:** Complete analysis of converting the Canopy portal (banyan-portal) from its current TypeScript/React Router v7/Firebase stack to the Lykn language + Mycelium framework architecture.
**Purpose:** Ground the Mycelium framework design in the reality of a production application, identify every conversion workstream, surface framework requirements that the design docs may not yet address, and produce an actionable breakdown for migration.

---

## 1. Canopy as it Stands Today

### 1.1 Vital Statistics

| Metric | Value |
|---|---|
| Non-test source lines (TS/TSX) | ~28,800 |
| Route files | ~60 (filesystem-based via `flatRoutes`) |
| Server model files | 10 (`.server.ts`) |
| UI components | ~40 (across 7 directories) |
| TypeScript type/interface files | 7 |
| E2E test suites (Cypress) | 6 |
| Unit/integration tests (Vitest) | ~20 files |
| Runtime dependencies | 30 |
| Dev dependencies | 18 |

### 1.2 Architecture Summary

Canopy is a server-side-rendered React application using React Router v7's framework mode. The server runs on Express (Node.js), deployed as a Docker container to GCP Cloud Run. Authentication is Firebase-based: client-side Firebase SDK handles login, then the server converts Firebase ID tokens into httpOnly session cookies via Firebase Admin SDK. All protected routes gate through `verifySession()`, which validates the session cookie and extracts user claims (uid, partner_id, partner_type, role, is_banyan).

Data flows through a centralized `portalFetch()` utility that wraps the native `fetch` API, constructing URLs from environment variables (`DEPLOY_ENV.subdomain.DOMAIN`) and forwarding session cookies or Bearer tokens to Banyan's internal APIs. Ten server model modules handle domain-specific API calls and data transformation.

The UI layer is React 19 with HeadlessUI for interactive primitives (menus, modals, toggles), Tailwind CSS v4 for styling, D3 for data visualization, and moment-timezone for date handling. State management is minimal: React Context (`PortalContext`) provides global user/partner data, and `useState` handles all local component state. There is no Redux, Zustand, or any state management library.

### 1.3 Domain Model

Canopy serves four user roles across a partner ecosystem:

- **Admin** (Banyan internal): Full access, partner management, user/app record CRUD, indexer, "act-as" impersonation
- **FinX** (Financial Institutions): Campaign management, offer creation/editing/duplication, transaction lookup, webhook configuration, offer discovery
- **Merchant**: Authorization management, customer consent, notifications, reporting
- **MSP** (Merchant Service Providers): Similar to FinX with cross-partner visibility

Core domain entities: Partner, Campaign, Offer, Transaction, Receipt, EnrichedTransaction (ETX), Consent, Webhook, Taxonomy.

---

## 2. Subsystem-by-Subsystem Conversion Map


## 5. Critical Path & Risk Summary

### Critical Path

```
Firebase/Deno compat (1.2) → Session mgmt (1.3) → Auth routes (4.2)
                                                  ↘
Framework layout design (0.1) → Route ADT (4.1) → All route phases (4.3-4.7)
                                                  ↘
Island event binding (0.6) → Complex islands (5.9-5.11, 5.15-5.16)
```

The critical path runs through Firebase Deno compatibility, the framework's nested layout design, and the island event binding specification. Everything else can proceed in parallel once these are resolved.

### Risk Register

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Firebase Admin SDK incompatible with Deno | Medium | **Critical** | Prototype early; REST API fallback; consider thin Node sidecar |
| Layout nesting design takes multiple iterations | Medium | High | Design against Canopy's actual route tree, not abstract cases |
| HeadlessUI → native platform gaps (focus traps, transitions) | Low | Medium | Build a small test harness for each replacement; accept minor UX differences initially |
| GCP client libraries (Secret Manager, Logging) unavailable on Deno | Medium | Medium | Use REST APIs with service account credentials |
| `moment-timezone` unavailable on Deno | Low | Low | Use `date-fns-tz` or Deno-native `Intl.DateTimeFormat` |
| Compile-time template specialization insufficient for complex islands | Low | High | The OfferForm is the stress test — prototype it early |

---

## 6. Effort Estimate Summary

| Phase | Items | Estimated Effort |
|---|---|---|
| 0. Framework Prerequisites | 6 | Large |
| 1. Foundation | 8 | Large |
| 2. Domain Models | 10 | Medium |
| 3. Types → ADTs | 4 | Small |
| 4. Route Tree | 7 | Large |
| 5. Components | 17 | **X-Large** |
| 6. Styling | 4 | Small |
| 7. Build/Test/Deploy | 7 | Medium |
| 8. Verification | 4 | Medium |
| **Total** | **67 work items** | |

The component layer (Phase 5) dominates the effort because every UI element must be rewritten in Hiccup and every interactive component must become an island with cell-based state. The OfferForm alone (5.9) is a multi-day effort due to its ~20 interdependent state variables, timezone handling, and complex expression builder.

---

## 7. What This Tells Us About Mycelium

### Validates the Architecture

- **Loaders/actions pattern**: Maps 1:1 from React Router. This was the right call.
- **ADTs for form actions**: The `user-action` string-switching pattern in every Canopy action function is exactly what `match` on an action ADT eliminates.
- **Server-first + islands**: Canopy's route structure reveals that most pages are read-heavy with 1-2 interactive regions. The island model is a natural fit — most components become server-only Hiccup, and only forms/tables/charts need island hydration.
- **Security posture**: Canopy's current security headers are a subset of what DD-25 specifies. The upgrade path is clear.

### Surfaces Missing Pieces

- **Nested layout routing** is the biggest framework gap. DD-28 must address this before any real app can adopt Mycelium.
- **Request context middleware** needs to be a first-class concept, not an afterthought.
- **Firebase (and similar external auth)** integration patterns must be documented even if not shipped as framework code.

### Confirms Platform-First Pays Off

Canopy uses HeadlessUI for three things the platform now does natively (modal, menu, toggle). Removing that dependency in Mycelium saves ~30 KB of client JS and eliminates an entire category of React-specific library code. The Popover API, `<dialog>`, and View Transitions cover the actual use cases.

### Quantifies the "Mostly Mechanical" Claim

Of the 67 work items, roughly 40 are mechanical translation (syntax conversion, API equivalents). The remaining 27 require design thinking (layout nesting, island boundaries, state architecture, platform primitive mapping). This ratio suggests that a well-documented conversion guide + compiler tooling (JSX→Hiccup transpiler, TS interface→lykn type converter) could automate or accelerate about 60% of the work.


## Reconstruction history

- 2026-12-16: Split the source study into a project overview and its explicitly named phases. No new scope or historical execution status was added.
