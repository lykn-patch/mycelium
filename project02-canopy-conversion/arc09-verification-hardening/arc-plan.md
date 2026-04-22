# Canopy conversion: verification hardening

> Historical reconstruction made 2026-12-16 from `workbench/canopy-to-mycelium-conversion-analysis.md`. The commit date follows the source, not the reconstruction date. Original claims below are retained as historical evidence; implementation, current correctness and independent acceptance are not established.

The following source excerpts retain the original phase scope, work-item IDs and prerequisites. They are a retrospective arc grouping. No slice handoffs, acceptance results or independent reviews are inferred.

### 2.9 Security Headers & CSRF

**Current state:** Security headers set in `root.tsx`'s `headers` export (X-Frame-Options, HSTS, nosniff, Referrer-Policy, Permissions-Policy). No explicit CSRF protection beyond Firebase session cookies with SameSite=Lax.

**Mycelium target:** DD-25 specifies a stronger default: Fetch-Metadata + Origin CSRF gate, `__Host-` cookie prefix, CSP with nonces, `frame-ancestors 'none'`, Trusted Types.

**What changes:**
- Headers move from a per-route export to server-level middleware defaults
- CSRF protection is upgraded from implicit SameSite to explicit Fetch-Metadata checking
- CSP header must be added (not present today)
- Cookie names must be prefixed with `__Host-`
- Trusted Types policy must be established

**This is a security upgrade, not just a translation.** Mycelium's security posture is stricter than Canopy's current setup. The conversion is an opportunity to close gaps.


### Phase 8: Verification & Hardening

| # | Work Item | Description | Depends On | Effort |
|---|---|---|---|---|
| 8.1 | Feature parity audit | Walk every original route, verify equivalent behavior | All | Medium |
| 8.2 | Performance baseline | Measure runtime size (must be ≤10 KB), LCP, INP, CLS | All | Small |
| 8.3 | Security review | CSRF, cookie policy, header audit, server-function signing | All | Medium |
| 8.4 | Accessibility pass | Verify native elements maintain a11y (focus, keyboard, screen reader) | 5.5, 5.6 | Medium |

---


