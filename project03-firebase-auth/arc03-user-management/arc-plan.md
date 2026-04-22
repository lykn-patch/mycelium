# Firebase authentication: user management

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

#### User Management APIs → Identity Platform REST API

All user management operations have REST equivalents:

| Admin SDK | REST Endpoint |
|---|---|
| `listUsers()` | `GET /v1/projects/{id}/accounts:batchGet` |
| `getUser(uid)` | `POST /v1/projects/{id}/accounts:lookup` with `localId` |
| `getUserByEmail(email)` | `POST /v1/projects/{id}/accounts:lookup` with `email` |
| `createUser(props)` | `POST /v1/projects/{id}/accounts` |
| `updateUser(uid, props)` | `POST /v1/projects/{id}/accounts:update` |
| `setCustomUserClaims(uid, claims)` | `POST /v1/projects/{id}/accounts:update` with `customAttributes` |

All documented at [Identity Platform REST API reference](https://docs.cloud.google.com/identity-platform/docs/reference/rest).


### Phase C: User Management Module (admin pages)

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| C.1 | `list-users` | Paginated user listing via REST `accounts:batchGet` | B.1 | Small |
| C.2 | `get-user` / `get-user-by-email` | User lookup via REST `accounts:lookup` | B.1 | Small |
| C.3 | `create-user` | User creation via REST, including custom claims | B.1 | Medium |
| C.4 | `set-custom-user-claims` | Set claims via REST `accounts:update` with `customAttributes` | B.1 | Small |
| C.5 | `update-user` | Profile updates via REST (password, displayName, disabled) | B.1 | Small |
| C.6 | `revoke-refresh-tokens` | Token revocation via REST | B.1 | Small |


