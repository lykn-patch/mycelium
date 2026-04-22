# Canopy conversion: domain adts

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### Phase 3: Types → ADTs

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 3.1 | Domain type ADTs | Convert 7 type files to lykn `type` definitions with variants | — | Medium |
| 3.2 | Form action ADTs | Define per-route action discriminators as ADTs | — | Small |
| 3.3 | Permission ADTs | `(type Role (Admin) (FinX) (Merchant) (MSP) (ReadOnly))` etc. | — | Small |
| 3.4 | API error ADTs | `(type ApiError (NotFound msg) (Unauthorized) (ValidationError fields) (ServerError msg id))` | — | Small |


