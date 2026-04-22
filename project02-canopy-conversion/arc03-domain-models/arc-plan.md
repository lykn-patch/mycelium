# Canopy conversion: domain models

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### Phase 2: Domain Models (10 modules)

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 2.1 | `partners.server` → `partners.lykn` | Partner CRUD, type filtering, access management, egress config | 1.4, 1.5 | Medium |
| 2.2 | `campaigns.server` → `campaigns.lykn` | Campaign CRUD, metadata | 1.4, 1.5 | Small |
| 2.3 | `offers.server` → `offers.lykn` | Offer CRUD, timezone handling, expression parsing, activation windows | 1.4, 1.5 | Large (most complex model) |
| 2.4 | `records.server` → `records.lykn` | Firebase user/app management, custom claims, credential generation | 1.2, 1.4 | Medium |
| 2.5 | `consent.server` → `consent.lykn` | Vault consent API, search, append | 1.4 | Small |
| 2.6 | `webhooks.server` → `webhooks.lykn` | Svix integration, dashboard access | 1.4, 1.6 | Small |
| 2.7 | `indexer.server` → `indexer.lykn` | Admin indexer queries, schema/observations/summary | 1.4 | Small |
| 2.8 | `taxonomy.server` → `taxonomy.lykn` | Taxonomy key/value management | 1.4 | Small |
| 2.9 | `api-explorer.server` → `api-explorer.lykn` | Endpoint mapping, dynamic API calls | 1.4 | Small |
| 2.10 | `troubleshooter` → `troubleshooter.lykn` | Diagnostic tool logic | 1.4 | Small |


