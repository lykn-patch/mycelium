# Firebase authentication: lykn adts

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 3.1 The `firebase-admin` API is Class-Heavy and Mutation-Heavy

The Admin SDK's `Auth` interface is an object-oriented API with class instances, method chaining, and mutable state. This is architecturally mismatched with lykn's design principles:

- **`admin.auth()` returns a singleton Auth instance** — lykn prefers pure functions, not method calls on stateful objects
- **`UserRecord` is a mutable class** — lykn prefers immutable data (`obj`, `assoc`)
- **Custom claims are set via `setCustomUserClaims(uid, claims)` which mutates server state** — this is fine (it's a side effect), but the pattern of "get mutable object → mutate → save" doesn't map to lykn idioms

However, since we're recommending replacing the Admin SDK entirely (see Section 4), this mismatch is actually resolved by the replacement architecture.

### 3.2 Async Wrapping is Straightforward

Every Admin SDK call is Promise-based. Lykn handles async cleanly:

```lykn
;; Current TS
const { uid } = await admin.auth().verifySessionCookie(cookie, true);

;; Lykn equivalent (if SDK worked)
(bind (object uid) (await (-> (admin:auth) (:verify-session-cookie cookie true))))
```

The `async`/`await` mapping is 1:1. `Promise:all` for parallel calls works identically. This is not a challenge.

### 3.3 The `npm:` Specifier Tension

Lykn's no-Node boundary (guide 14) establishes `npm:` specifiers as CONSIDER-AVOIDING. Using `npm:firebase-admin` — even if it worked — would violate the project's own conventions. A pure-Deno solution is strongly preferred.

### 3.4 JWT Handling

The replacement architecture (Section 4) requires JWT creation, verification, and signing. Lykn on Deno has access to:

- **`crypto.subtle`** — Web Crypto API, available in Deno natively. Supports RS256, HMAC-SHA256, and all required algorithms.
- **`jose` (JSR package)** — A popular JWT library available via `jsr:` specifier. Deno-native, no Node dependencies.

Both are fully aligned with lykn's Deno-first, ESM-only constraints. No `npm:` needed.

### 3.5 Type Modeling

Firebase's `DecodedIdToken`, `UserRecord`, and custom claims map naturally to lykn ADTs:

```lykn
;; Custom claims as a type
(type ClaimType (UserClaim) (AppClaim))

(type PortalClaims
  (PortalClaims
    :string uid
    :number partner-id
    :string partner-type
    :number role
    :boolean is-banyan
    :string claim-type))

;; Session verification result
(type SessionResult
  (ValidSession :object claims :string cookies)
  (InvalidSession :string reason)
  (ExpiredSession))

;; User management result
(type UserResult
  (UserFound :object record)
  (UserNotFound)
  (UserError :string message))
```

This is a strict improvement over the TypeScript approach, where `DecodedIdToken` is a bag of optional fields and custom claims are accessed via untyped `customClaims` property.

---


### Phase F: Lykn ADT Layer

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| F.1 | Auth ADTs | Define `SessionResult`, `UserResult`, `PortalClaims`, `ClaimType`, `Role`, `PartnerType` as lykn types with exhaustive match patterns | — | Small |
| F.2 | Error ADTs | Define `AuthError` variants: `(InvalidToken reason)`, `(ExpiredToken)`, `(RevokedToken)`, `(InsufficientPermissions)`, `(NetworkError cause)` | — | Small |
| F.3 | Typed API response wrappers | Wrap all REST responses in Result-type ADTs so callers use `match` not try/catch | F.1, F.2 | Small |

---


