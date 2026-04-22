---
project: project03-firebase-auth
status: historical-proposal
depends-on: []
blocks: []
related: ["project01-framework-foundations", "project02-canopy-conversion"]
---

# Firebase authentication

> Historical reconstruction made 2026-12-16 from `workbench/firebase-deno-lykn-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

This is a preserved proposal, not evidence of implementation or adoption. The numeric project ID is a stable local identifier, not dependency order. The original phase numbers/letters and work-item IDs are retained below the new arc names. Work-item tables are not automatically promoted to slices: no execution prompts, sized slice contracts or acceptance records survive. No synthetic ledgers or closure records are supplied. Technical claims and estimates are historical and have not been refreshed.

| Arc | Original scope |
| --- | --- |
| [arc01-research-validation](arc01-research-validation/arc-plan.md) | Phase A: Research & Validation (before writing production code) |
| [arc02-core-auth](arc02-core-auth/arc-plan.md) | Phase B: Core Auth Module (the hot path) |
| [arc03-user-management](arc03-user-management/arc-plan.md) | Phase C: User Management Module (admin pages) |
| [arc04-supporting-infrastructure](arc04-supporting-infrastructure/arc-plan.md) | Phase D: Supporting Infrastructure |
| [arc05-testing-validation](arc05-testing-validation/arc-plan.md) | Phase E: Testing & Validation |
| [arc06-lykn-adts](arc06-lykn-adts/arc-plan.md) | Phase F: Lykn ADT Layer |

The excerpts below retain the source context, risk/dependency analysis and estimates. Original references remain unchanged.

# Firebase in Canopy: Deno & Lykn Conversion Analysis

**Date:** 2026-04-22
**Scope:** Exhaustive catalog of Firebase usage in Canopy, Deno compatibility challenges, Lykn-specific challenges, and a recommended migration path.

---

## 1. Complete Firebase Usage Catalog

### 1.1 Client SDK Usage (5 files, 11 API calls)

These run in the browser. The Firebase JS SDK has experimental Deno support, but for Canopy these calls happen client-side — they'll run in the browser regardless of server runtime.

| File | API Call | Purpose |
|---|---|---|
| `root.tsx` | `initializeApp(fbConfig)` | Initialize Firebase app from server-provided config |
| `root.tsx` | `getAuth(app)` | Get auth instance |
| `root.tsx` | `signOut(auth)` | Sign out user when `shouldLogout` flag is set |
| `_auth.login.tsx` | `signInWithEmailAndPassword(auth, email, password)` | Email/password login |
| `_auth.login.tsx` | `user.getIdToken()` | Get ID token after login (both flows) |
| `_auth.login.tsx` | `new GoogleAuthProvider()` | Create Google OAuth provider |
| `_auth.login.tsx` | `signInWithPopup(auth, provider)` | Google popup sign-in |
| `_auth.password-reset.tsx` | `sendPasswordResetEmail(auth, email)` | Trigger password reset email |
| `_auth.password-reset_.change.tsx` | `verifyPasswordResetCode(auth, oobCode)` | Verify reset code validity |
| `_auth.password-reset_.change.tsx` | `confirmPasswordReset(auth, oobCode, newPassword)` | Complete password reset |
| `utils/server.ts` | `initializeApp(fbConfig)` + `getAuth(app)` | Helper for server-side Firebase client init |

**Verdict:** These are all browser-side calls. They work in any web app regardless of server runtime. In Mycelium, these become island code — the login form, password reset form, and root auth initialization are interactive islands. **No Deno challenge here.**

### 1.2 Admin SDK Usage (2 files, 12 API calls)

These run on the server. This is where the Deno compatibility problem lives.

**Session Management (`session.server.ts`):**

| API Call | Purpose | Frequency |
|---|---|---|
| `admin.auth().createSessionCookie(idToken, {expiresIn})` | Convert ID token → httpOnly session cookie (8-hour TTL) | Every login |
| `admin.auth().verifyIdToken(fbAccessToken)` | Verify a Firebase ID token's signature and claims | Every login |
| `admin.auth().verifySessionCookie(byn_session, true)` | Verify session cookie + check revocation | **Every authenticated request** |
| `getAuth().revokeRefreshTokens(sub)` | Revoke all refresh tokens for a user | Every logout |

**User Management (`records.server.ts`):**

| API Call | Purpose | Frequency |
|---|---|---|
| `getAuth().listUsers(1000, nextPageToken)` | Paginated list of all Firebase users | Admin user list page |
| `getAuth().getUserByEmail(email)` | Look up user by email | Admin user lookup |
| `getAuth().getUser(uid)` | Look up user by UID | Admin user lookup |
| `getAuth().createUser({email, displayName, uid, password, disabled})` | Create a new Firebase user | Admin user creation |
| `getAuth().setCustomUserClaims(uid, claims)` | Set custom claims (partner_id, role, is_banyan, claim_type, partner_type) | User creation + updates |
| `getAuth().updateUser(uid, {password, displayName, disabled})` | Update user profile | Admin user editing |
| `getAuth().updateUser(uid, {password})` | Reset a user's password server-side | Admin password reset |
| `sendPasswordResetEmail(auth, email)` | Trigger password reset email (uses client SDK from server context) | Admin-triggered resets |

### 1.3 Firebase Remote Config (1 file)

| File | API Call | Purpose |
|---|---|---|
| `utils/flags.utils.ts` | `configTemplate.load()` + parameter evaluation | Feature flags via Firebase Remote Config |

### 1.4 Firebase Configuration & Secrets

| Item | Source | Content |
|---|---|---|
| `FB_AUTH_DOMAIN` | Environment variable | `{env}.firebaseapp.com` |
| `FB_PROJECT_ID` | Environment variable | Firebase project ID |
| `FB_STORAGE_BUCKET` | Environment variable | `{env}.appspot.com` |
| `GOOGLE_APPLICATION_CREDENTIALS` | Environment variable | Path to service account JSON |
| `firebase-creds-portal` | GCP Secret Manager | `{apiKey, messagingSenderId, appId}` |
| `config/firebase-service-account-dev.json` | Local file | Service account credentials |
| `SESSION_SECRET` | Environment variable | Flash session cookie signing key |
| `SESSION_EXPIRATION` | Environment variable | Session TTL (default: 28800s = 8 hours) |

### 1.5 Custom Claims Schema

Every Firebase user in Canopy carries these custom claims, set via `setCustomUserClaims`:

```typescript
{
  claim_type: "user" | "app",
  is_banyan: boolean,
  partner_id: number,
  partner_type: "finx" | "merchant" | "msp" | "banyan" | "testing",
  role: 0 | 1 | 2 | 3 | 4 | 5 | 6  // NoRole through PartnerRW
}
```

These claims are embedded in ID tokens and session cookies as JWT claims. They are the foundation of Canopy's authorization model.

---


## 7. Summary and Recommendation

### The Bottom Line

Firebase Admin SDK does not work on Deno and is unlikely to in the near future. But this is not a blocker — it's actually an opportunity. The Admin SDK is a convenience wrapper around REST APIs and JWT verification, both of which are well-documented and straightforward to implement in Deno.

### Why the Pure-Deno Approach is Better

1. **Zero dependencies.** No `npm:` specifier needed. No Node.js compatibility layer. Fully aligned with lykn's design principles.
2. **Faster hot path.** `verifySessionCookie` on the Admin SDK makes an internal call through the SDK's abstraction layers. The pure-Deno approach does local JWT verification with Web Crypto — this is faster.
3. **Smaller attack surface.** No transitive dependency tree from `firebase-admin` (which pulls in `google-auth-library`, `@grpc/grpc-js`, and dozens of other packages).
4. **ADT-typed error handling.** Instead of the Admin SDK's thrown `FirebaseAuthError` objects with string codes, you get exhaustive `match` on `AuthError` variants.
5. **Auditable.** The entire Firebase auth layer is ~300-500 lines of lykn, all readable, all in the project.

### The Critical Path

```
A.1 (read token-verifier.ts) → B.2 (key fetcher) → B.3 (verify-id-token) → B.4 (verify-session-cookie)
A.3 (test REST createSessionCookie) → B.1 (GCP token exchange) → B.6 (create-session-cookie)
                                                                  ↘ B.7 (verify-session integration)
```

Start with Phase A (research/validation) — it's 1-2 days of work and eliminates all remaining uncertainty. If A.2 reveals that `npm:firebase-admin` works on Deno for Auth, you have a bridge option for incremental migration. If it doesn't (likely), you proceed directly to Phase B with full confidence.

### Estimated Total Effort

| Phase | Effort |
|---|---|
| A. Research & Validation | 1-2 days |
| B. Core Auth Module | 3-5 days |
| C. User Management | 2-3 days |
| D. Supporting Infrastructure | 2-3 days |
| E. Testing & Validation | 2-3 days |
| F. Lykn ADT Layer | 1 day |
| **Total** | **~2-3 weeks** |

This is a well-scoped, low-risk project with a clear validation gate (Phase A) before committing to the full implementation.


## Reconstruction history

- 2026-12-16: Split the source study into a project overview and its explicitly named phases. No new scope or historical execution status was added.
