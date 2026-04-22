# Firebase authentication: supporting infrastructure

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

#### Remote Config → REST API

Firebase Remote Config has a REST API: `GET /v1/projects/{id}/remoteConfig`. Alternatively, feature flags could be moved to a simpler system (environment variables, a config file, or a Deno-native feature flag service).


### Phase D: Supporting Infrastructure

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| D.1 | Feature flags migration | Either port Remote Config to REST API, or migrate to simpler system (env vars, config file) | — | Small-Medium |
| D.2 | Client SDK island integration | Design how Firebase client auth works in Mycelium islands — config injection, auth state hydration | B.7 | Medium |
| D.3 | Session cookie middleware | Mycelium middleware that calls `verify-session` and populates request context | B.7 | Medium |
| D.4 | Flash session replacement | Signed cookie helpers for flash messages (replacing React Router's `createCookieSessionStorage`) | — | Small |


