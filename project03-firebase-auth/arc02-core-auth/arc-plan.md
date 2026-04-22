# Firebase authentication: core auth

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

## 4. Recommended Solution: Pure-Deno Firebase Auth Layer

### 4.1 Architecture Overview

Replace `firebase-admin` with a **purpose-built lykn module** (`@lykn/mycl-firebase` or project-local `firebase-auth.lykn`) that directly calls the Identity Platform REST API and performs JWT verification using Web Crypto.

```
┌─────────────────────────────────────────────────────┐
│  Current: firebase-admin (Node.js)                  │
│                                                     │
│  verifySessionCookie() → Admin SDK → Google servers  │
│  createSessionCookie() → Admin SDK → Google servers  │
│  verifyIdToken()       → Admin SDK → Google servers  │
│  listUsers()           → Admin SDK → Google servers  │
└─────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────┐
│  Target: lykn firebase-auth module (Deno)           │
│                                                     │
│  verify-session-cookie() → JWT verify (Web Crypto)  │
│  create-session-cookie() → Identity Platform REST   │
│  verify-id-token()       → JWT verify (Web Crypto)  │
│  list-users()            → Identity Platform REST   │
│  ... etc                                            │
└─────────────────────────────────────────────────────┘
```

### 4.2 Solution for Each API

#### `createSessionCookie(idToken, {expiresIn})` → Identity Platform REST API

**REST endpoint:** `POST https://identitytoolkit.googleapis.com/v1/projects/{projectId}:createSessionCookie`

```lykn
(async (func create-session-cookie
  :args (:string id-token :number expires-in)
  :returns :promise
  :body
  (bind url (template
    "https://identitytoolkit.googleapis.com/v1/projects/"
    (Deno:env:get "FB_PROJECT_ID")
    ":createSessionCookie"))
  (bind response (await (fetch url
    (obj
      :method "POST"
      :headers (obj
        :content-type "application/json"
        :authorization (template "Bearer " (await (get-access-token))))
      :body (JSON:stringify (obj
        :idToken id-token
        :validDuration (Math:floor (/ expires-in 1000))))))))
  (if (not response:ok)
    (throw (new Error (template "createSessionCookie failed: " response:status))))
  (bind data (await (response:json)))
  data:sessionCookie))
```

**Status:** Fully supported REST endpoint. Documented at [Google Cloud Identity Platform](https://cloud.google.com/identity-platform/docs/reference/rest/v1/projects/createSessionCookie).

#### `verifySessionCookie(cookie, checkRevoked)` → Manual JWT Verification

There is **no REST equivalent** for `verifySessionCookie`. However, Firebase session cookies are JWTs signed with Google's private keys. The verification can be done manually:

1. **Fetch Google's public keys** from `https://www.googleapis.com/identitytoolkit/v3/relyingparty/publicKeys` (session cookie keys differ from ID token keys)
2. **Verify the JWT signature** using RS256 + the matching public key (selected by `kid` header)
3. **Validate standard claims**: `iss`, `aud`, `exp`, `iat`, `sub`, `auth_time`
4. **Extract custom claims** from the JWT payload
5. **Optionally check revocation** by calling the Identity Platform REST API to verify the user's `tokensValidAfterTime`

```lykn
(async (func verify-session-cookie
  :args (:string cookie :boolean check-revoked)
  :returns :promise
  :body
  (bind keys (await (get-session-cookie-public-keys)))
  (bind payload (await (verify-jwt cookie keys
    (obj
      :issuer (template "https://session.firebase.google.com/"
                (Deno:env:get "FB_PROJECT_ID"))
      :audience (Deno:env:get "FB_PROJECT_ID")))))
  (if check-revoked
    (await (check-token-revocation payload:sub payload:iat)))
  payload))
```

**Status:** Requires implementation, but the JWT format is well-documented. The `jose` library on JSR handles RS256 verification natively.

#### `verifyIdToken(idToken)` → Manual JWT Verification

Same pattern as session cookie verification, but with different public keys and issuer:

- **Public keys:** `https://www.googleapis.com/robot/v1/metadata/x509/securetoken@system.gserviceaccount.com`
- **Issuer:** `https://securetoken.google.com/{projectId}`
- **Audience:** `{projectId}`

This is [explicitly documented by Firebase](https://firebase.google.com/docs/auth/admin/verify-id-tokens) as the official approach for servers without an Admin SDK.

#### `revokeRefreshTokens(uid)` → Identity Platform REST API

**REST endpoint:** `POST https://identitytoolkit.googleapis.com/v1/projects/{projectId}/accounts:revokeToken`

Or: use the `accounts:update` endpoint to set `validSince` to current timestamp, which invalidates all existing tokens.


### 4.3 Google Cloud Authentication from Deno

All Identity Platform REST calls require a Google Cloud access token. In the current Node.js setup, `GOOGLE_APPLICATION_CREDENTIALS` points to a service account JSON file, and the Admin SDK handles token exchange automatically.

In Deno, you need to implement the service account token exchange:

1. Read the service account JSON (contains `client_email`, `private_key`, `token_uri`)
2. Create a signed JWT assertion using the private key (RS256 via Web Crypto / `jose`)
3. Exchange the JWT for an access token via `POST https://oauth2.googleapis.com/token`
4. Cache the access token (they last 3600 seconds) and refresh before expiry

This is a well-understood pattern. The `google-auth-library` npm package does this, but a ~50-line lykn implementation using `jose` + `fetch` is cleaner and has zero dependencies.

### 4.4 Public Key Caching

Both `verifyIdToken` and `verifySessionCookie` fetch Google's public keys. These keys rotate, but infrequently (the response includes a `Cache-Control: max-age` header, typically 6-12 hours). The implementation should:

1. Cache the keys in a module-level `cell`
2. Respect the `max-age` directive
3. Refresh on cache miss (unknown `kid` in JWT header)

```lykn
(bind key-cache (cell (obj :keys null :expires-at 0)))

(async (func get-public-keys
  :args (:string url)
  :returns :promise
  :body
  (bind cache (express key-cache))
  (if (and cache:keys (> cache:expires-at (Date:now)))
    cache:keys
    (block
      (bind response (await (fetch url)))
      (bind max-age (parse-max-age (response:headers:get "cache-control")))
      (bind keys (await (response:json)))
      (reset! key-cache (obj
        :keys keys
        :expires-at (+ (Date:now) (* max-age 1000))))
      keys))))
```

---


### Phase B: Core Auth Module (the hot path)

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| B.1 | GCP service account token exchange | Implement `get-access-token` — read service account JSON, create signed JWT, exchange for access token, cache with TTL | A.3 | Medium |
| B.2 | Public key fetcher with caching | Implement `get-public-keys` for both ID token and session cookie key endpoints, with `Cache-Control` TTL and `kid`-miss refresh | A.1 | Small |
| B.3 | `verify-id-token` | JWT verification using Web Crypto / `jose`: signature check, issuer/audience validation, expiry check, claim extraction | A.1, A.4, B.2 | Medium |
| B.4 | `verify-session-cookie` | Same as B.3 but with session cookie-specific issuer and key endpoint | A.1, A.4, B.2 | Small (shares 90% of B.3) |
| B.5 | Revocation check | Fetch user record via REST, compare `validSince` against `iat` | A.5, B.1 | Small |
| B.6 | `create-session-cookie` | Call Identity Platform REST endpoint, return session cookie string | A.3, B.1 | Small |
| B.7 | `verify-session` integration function | Port Canopy's `verifySession()` — combines cookie extraction, verification, claims parsing, and acting-as logic into one function | B.3, B.4, B.5, B.6 | Medium |


