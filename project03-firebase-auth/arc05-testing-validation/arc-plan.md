# Firebase authentication: testing validation

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### Phase E: Testing & Validation

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| E.1 | Unit tests for JWT verification | Test with real and expired tokens, wrong audience, revoked tokens, rotated keys | B.3, B.4 | Medium |
| E.2 | Unit tests for user management | Test CRUD operations against a Firebase test project | C.1-C.6 | Medium |
| E.3 | Integration test: full auth flow | Login → session cookie creation → cookie verification → protected route → logout → revocation | All Phase B | Medium |
| E.4 | Performance benchmark | Compare JWT verification latency (pure-Deno) vs Admin SDK (Node.js). The pure-Deno approach should be faster since it's local crypto, not an SDK abstraction layer | B.3, B.4 | Small |
| E.5 | Security audit | Verify: no timing attacks in JWT comparison, constant-time signature verification (handled by Web Crypto), proper key rotation, no secret leakage in logs | All | Medium |


