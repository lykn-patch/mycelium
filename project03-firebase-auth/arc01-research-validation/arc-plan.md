# Firebase authentication: research validation

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

## 2. Deno Compatibility Challenges

### 2.1 The Core Problem: `firebase-admin` Does Not Run on Deno

The `firebase-admin` npm package depends on Node.js-specific APIs that Deno either doesn't support or shims imperfectly. The open issue ([firebase/firebase-admin-node#1801](https://github.com/firebase/firebase-admin-node/issues/1801)) requesting Edge/Deno runtime support has been open since 2022 and remains unresolved as of April 2026. Firebase's own documentation recommends using the web SDK on Deno, which does not include the Admin SDK's server-side capabilities.

Specific Node.js dependencies in `firebase-admin` that block Deno:

- **`node:http` / `node:https`** — used internally for Google Auth token exchange
- **`node:stream`** — used by the gRPC client (Firestore, RTDB)
- **`node:child_process`** — used by some auth token verification paths
- **`node:crypto`** in legacy patterns — though the relevant parts could use Web Crypto

The `npm:firebase-admin` specifier in Deno *may* partially work for Auth-only use cases (since Auth doesn't use gRPC), but this is undocumented, untested at scale, and fragile. It is not a reliable foundation.

### 2.2 Challenge Breakdown by API

| Admin SDK API | Deno Challenge | Severity |
|---|---|---|
| `createSessionCookie()` | No Deno support. REST API available via Identity Platform. | **Critical** — called on every login |
| `verifySessionCookie()` | No Deno support. **No REST API equivalent exists.** Must be done manually via JWT verification. | **Critical** — called on every request |
| `verifyIdToken()` | No Deno support. Can be done manually via JWT + Google public keys. | **Critical** — called on every login |
| `revokeRefreshTokens()` | No Deno support. REST API available via Identity Platform. | Medium — logout only |
| `listUsers()` | No Deno support. REST API available via Identity Platform. | Low — admin pages only |
| `getUserByEmail()` / `getUser()` | No Deno support. REST API available. | Low — admin pages only |
| `createUser()` | No Deno support. REST API available. | Low — admin pages only |
| `setCustomUserClaims()` | No Deno support. REST API available. | Low — admin pages only |
| `updateUser()` | No Deno support. REST API available. | Low — admin pages only |
| Remote Config `load()` | Unclear Deno support. REST API available. | Low — feature flags |

### 2.3 The Hot Path Problem

The most critical APIs are on the **hot path** — they run on every single request:

1. `verifySessionCookie()` — called by `verifySession()`, which gates every authenticated route
2. `verifyIdToken()` — called on login
3. `createSessionCookie()` — called on login

If these three don't work, nothing works. The user management APIs (listUsers, createUser, etc.) are admin-only and can tolerate a less elegant solution.

---

## 3. Lykn-Specific Challenges


## 5. Areas Requiring Further Research

### 5.1 Session Cookie JWT Format (HIGH PRIORITY)

Firebase session cookies are JWTs, but the exact claims structure and the public key endpoint for session cookies (vs. ID tokens) need verification. The Admin SDK source code ([firebase-admin-node/src/auth/token-verifier.ts](https://github.com/firebase/firebase-admin-node/blob/main/src/auth/token-verifier.ts)) is the definitive reference.

**Research task:** Read the Admin SDK's token-verifier.ts to extract the exact verification logic — issuer format, audience check, public key URL, required claims, and revocation checking method.

### 5.2 `npm:firebase-admin` Partial Compatibility (MEDIUM PRIORITY)

While a pure-Deno solution is recommended, it's worth testing whether `npm:firebase-admin` works on Deno for Auth-only operations. Auth doesn't use gRPC (unlike Firestore/RTDB), so the Node.js compatibility layer might be sufficient. If it works, it could serve as a transitional bridge during migration.

**Research task:** Create a minimal Deno script that imports `npm:firebase-admin` and calls `auth().verifyIdToken()` with a real token. Document what works and what fails.

### 5.3 Token Revocation Checking (MEDIUM PRIORITY)

`verifySessionCookie(cookie, true)` with `checkRevoked=true` requires checking that the token was issued after the user's `tokensValidAfterTime`. The Admin SDK does this by fetching the user record. The REST API equivalent needs to be identified.

**Research task:** Determine whether `accounts:lookup` returns `validSince` / `tokensValidAfterTime` and how to compare it against the JWT's `iat` claim.

### 5.4 Rate Limiting on Identity Platform REST API (LOW PRIORITY)

The Identity Platform REST API has rate limits. Canopy currently makes one `verifySessionCookie()` call per request. If the REST API has lower limits than the Admin SDK's built-in verification (which is local JWT verification, not an API call), the pure-JWT-verification approach is even more important.

**Research task:** Confirm Identity Platform REST API rate limits from GCP documentation.

### 5.5 Client SDK in Mycelium Islands (LOW PRIORITY)

The Firebase JS client SDK has experimental Deno support, but in Mycelium, client-side Firebase code runs in the browser, not Deno. The question is: how does the island hydration mechanism deliver the Firebase config and auth state to the client?

**Research task:** Design the island props boundary for auth state — likely the server passes a serialized `{isAuthenticated, user}` prop, and the island initializes Firebase client-side from config embedded in the page.

---

## 6. Recommended Work Items: Beginning Through Lykn Firebase Solution

### Phase A: Research & Validation (before writing production code)

| # | Work Item | Description | Effort | Output |
|---|---|---|---|---|
| A.1 | Read Admin SDK token-verifier.ts | Extract exact JWT verification logic: issuer, audience, key URLs, claim requirements for both ID tokens and session cookies | Small | Specification doc |
| A.2 | Test `npm:firebase-admin` on Deno | Minimal proof-of-concept: can Deno import and use firebase-admin's Auth module? Document what works/fails | Small | Go/no-go for bridge approach |
| A.3 | Test Identity Platform REST `createSessionCookie` | Call the REST endpoint from Deno with a real ID token and service account. Verify the returned session cookie matches what the Admin SDK produces | Small | Working Deno script |
| A.4 | Test manual JWT verification of session cookie | Take a real session cookie from Canopy, verify it manually using `jose` in Deno with Google's public keys | Small | Working Deno script |
| A.5 | Verify revocation check mechanism | Confirm that `accounts:lookup` returns `validSince` and that comparing it against the JWT's `iat` replicates `checkRevoked=true` behavior | Small | Documented finding |


