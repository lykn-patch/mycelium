# Canopy conversion: route tree

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 2.2 Routing — Filesystem Routes → Route ADTs

**Current state:** `flatRoutes()` from `@react-router/fs-routes` generates the route tree from ~60 files in `app/routes/`. Naming convention encodes nesting: `_auth.login.tsx`, `_finx.campaigns.$campaignId.offer.$offerId.edit.tsx`, `admin.partners.$partnerId.edit.partner-access.tsx`. Layout routes (`_auth.tsx`, `_finx.tsx`, `_merchant.tsx`, `admin.tsx`) provide shared UI and permission gating.

**Mycelium target:** A single Route ADT with `defroutes` mapping patterns to loaders/actions.

**The conversion:**

The current route tree collapses into approximately this ADT structure:

```
Route ADT (~25 constructors):
  ;; Auth (no session required)
  Login, Logout, PasswordReset, PasswordResetChange, PasswordResetSuccess

  ;; FinX (requires FinX or MSP role)
  FinXHome, Campaigns, CampaignDetail(id), CampaignAdd,
  CampaignDuplicate(id), OfferAdd(campaignId),
  OfferDetail(campaignId, offerId), OfferEdit(campaignId, offerId),
  OfferDuplicate(campaignId, offerId),
  TransactionLookup, TransactionDetail(txId),
  OfferDiscovery, OfferDiscoveryPartner(partnerId),
  Webhooks

  ;; Merchant (requires Merchant role)
  MerchantHome, Authorizations, AuthorizationPartner(partnerId),
  CustomerConsent, CustomerConsentDetail(consentId),
  Notifications, Reporting

  ;; Admin (requires isAdmin)
  AdminHome, Partners, PartnerDetail(id), PartnerEdit(id),
  PartnerEditAccess(id), PartnerAdd, PartnerAddByType(type),
  UsersApps, UserAppDetail(id), UserAppEdit(id), UserAppAdd,
  Indexer, IndexerLocation(location), PortalInfo

  ;; API (resource routes)
  ApiPing, ApiApps, ApiAppDetail(id), ApiAppCredential(id),
  ApiUsers, ApiUserDetail(id), ApiUserCredential(id),
  ApiTaxonomyKeys(id)

  ;; Entity explorer
  Entity, EntityEndpoint(endpoint, path)
```

**What changes fundamentally:**
- Layout nesting is no longer implicit in filenames. Mycelium needs an explicit mechanism for "these routes share a layout wrapper and permission guard." The design doc does not yet address nested layouts — this is a **framework gap** that the conversion surfaces.
- Dynamic segments (`$campaignId`, `$offerId`) become typed ADT fields — a strict improvement (compile-time typo resistance).
- Catch-all routes (`merchant.$`, `finx.$`) for unknown paths need a wildcard or default match arm.

**What maps cleanly:** Each route's `loader`/`action` functions map directly to Mycelium's `{:loader fn :action fn}` in `defroutes`. The permission checking currently done in layout loaders maps to middleware or route-group guards.

**Effort driver:** The 60 route files don't all need individual attention — many are trivial (redirect or thin loader). The real work is designing the layout nesting mechanism and converting the ~15 routes with complex loaders/actions.


### Phase 4: Route Tree

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 4.1 | Route ADT definition | Define ~25 route constructors with typed parameters | 0.1 | Medium |
| 4.2 | Auth routes | Login, logout, password reset (3 routes + layout) | 1.3, 4.1 | Medium |
| 4.3 | FinX routes | Campaigns, offers, transactions, webhooks, discovery (~15 routes + layout) | 2.1-2.9, 4.1 | Large |
| 4.4 | Merchant routes | Authorizations, consent, notifications, reporting (~6 routes + layout) | 2.1, 2.5, 4.1 | Medium |
| 4.5 | Admin routes | Partners, users/apps, indexer, portal info (~15 routes + layout) | 2.1, 2.4, 2.7, 4.1 | Large |
| 4.6 | API resource routes | Ping, apps, users, taxonomy (~8 routes) | 2.4, 4.1 | Small |
| 4.7 | Entity explorer route | Dynamic endpoint routing with wildcard | 2.9, 4.1 | Small |


