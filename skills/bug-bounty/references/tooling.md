# Tooling Selection

Choose tools based on authorization, signal quality, and minimal impact. Verify availability and program restrictions before use.

| Goal | Prefer | Guardrails |
|---|---|---|
| Read source and dependencies | Repository tools, lockfile review, static analysis | Pin commit; treat findings as hypotheses |
| Map user flows | Browser devtools, supplied docs, test accounts | Do not capture real-user sessions or secrets |
| Inspect API behavior | Intercepting proxy, API client, contract tests | Use synthetic fixtures and low request rates |
| Test contracts | Foundry/Hardhat local tests, fuzzers, simulations | No broadcast; pin forks and preserve test setup |
| Analyze binaries/config | Offline parsers and local copies | Avoid executing untrusted artifacts outside sandbox |
| Record evidence | Sanitized HAR/request export, logs, test output | Remove cookies, tokens, PII, and private endpoints |

Automated scanners are optional triage aids. Configure a precise scope allowlist, conservative concurrency, authenticated test account only when approved, and explicit stop conditions. Manually confirm every result before reporting it.

Never rely on a tool to determine scope, severity, or authorization.
