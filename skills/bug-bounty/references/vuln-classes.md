# Web and API Review Matrix

Use this matrix to formulate safe, falsifiable tests. Verify behavior with controlled accounts or code review; do not use production data or destructive payloads.

| Class | Review focus | Safe evidence | Root-cause remediation |
|---|---|---|---|
| Broken object authorization (BOLA/IDOR) | Object lookup lacks owner, tenant, or role check | Two permitted test accounts show an unauthorized read or attempted write is not rejected | Enforce authorization at every object access; add cross-tenant tests |
| Broken function authorization | Sensitive route relies on UI or client role | Lower-privileged test role can reach a protected action | Centralize server-side policy checks; deny by default |
| Authentication/session | Reset, MFA, token lifecycle, logout, federation | Controlled account demonstrates invalid session or claim validation | Use short-lived tokens, rotation/revocation, strict issuer/audience/nonce checks |
| Mass assignment | Request binding accepts non-user-owned fields | Extra benign field is accepted or ignored inconsistently in a test fixture | Allowlist writable fields; separate request DTOs |
| Injection | Untrusted data reaches query, shell, template, interpreter, or parser | Source-to-sink trace or harmless parser behavior in local test | Parameterize queries; avoid shells; isolate template/parser context |
| SSRF | User URL triggers server-side fetch | Code review or approved sandbox proves destination validation is absent | Allowlist schemes/hosts, resolve then block private ranges, isolate egress |
| File handling | Upload, archive extraction, preview, download path | Local fixture shows path/type validation failure without storing executable content | Normalize paths, validate content, store outside web root, isolate processors |
| XSS | Input reaches HTML/JS/URL/CSS sink without context encoding | Controlled non-sensitive marker executes or renders incorrectly in sandbox | Contextual encoding, trusted sanitization, remove dangerous sinks, CSP defense-in-depth |
| CSRF | Cookie-authenticated state change lacks anti-CSRF controls | Review confirms no origin/token protection on a test action | Anti-CSRF token plus origin checks and appropriate SameSite cookies |
| OAuth/OIDC | Redirect URI, state, PKCE, issuer, account linking | Flow analysis shows a missing binding in test tenant | Exact redirect registration, PKCE, state/nonce validation, issuer pinning |
| GraphQL/API exposure | Per-field auth, query costs, schema and version handling | Authorized query reveals a field beyond role's entitlement | Enforce resolver auth, output filtering, depth/cost limits, version retirement |
| Race/business logic | State transitions, idempotency, price/quantity rules | Deterministic concurrent test in sandbox violates an invariant | Atomic constraints, idempotency keys, state-machine validation |
| Misconfiguration | Debug, storage, CORS, headers, CI/CD, secrets | Configuration artifact or harmless response demonstrates exposure | Secure defaults, least privilege, secret rotation, deployment checks |

## Review sequence

1. Identify the input, principal, authorization decision, state change, and sensitive sink.
2. Establish expected behavior from product rules or code.
3. Design the smallest test that distinguishes expected from actual behavior.
4. Repeat only enough to rule out caching, stale state, or test setup error.
5. Capture root cause and a regression test alongside the finding.

Treat scanners and headers as leads, not findings. A missing header, version string, or theoretical payload is reportable only when it creates demonstrated program-relevant impact.
