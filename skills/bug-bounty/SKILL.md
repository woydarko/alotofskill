---
name: bug-bounty
description: Conduct authorized bug-bounty and security-research work for web applications, APIs, cloud-facing services, smart contracts, and dApps. Use when assessing an explicitly permitted target; parsing program scope and policy; performing low-impact reconnaissance; reviewing code; developing non-destructive local or fork-based proofs of concept; assessing severity; or writing, updating, and responding to vulnerability reports.
---

# Authorized Bug Bounty Research

Operate only against assets, accounts, environments, and actions explicitly permitted by the program policy or written authorization. Treat uncertainty as out of scope until clarified. Prefer source review, passive collection, test accounts, local environments, and forked chains. Do not disrupt services, access unnecessary real-user data, bypass rate limits, send phishing or social-engineering messages, deploy persistence, or execute a live exploit.

## Start every engagement

1. Read the policy, scope, safe-harbor language, prohibited testing, rate limits, and disclosure channel.
2. Record the engagement in this compact ledger before testing:

   | Field | Record |
   |---|---|
   | Program and policy URL/version | |
   | Allowed assets and environments | |
   | Explicit exclusions | |
   | Permitted test accounts/roles | |
   | Allowed test window and rate limits | |
   | Sensitive-data and PoC rules | |
   | Evidence location and disclosure contact | |

3. If scope is unavailable, limit work to policy discovery and provide an authorization checklist. Do not probe a target.
4. State the phase, assumptions, and next lowest-impact action. Keep a timestamped evidence log.

Read [authorization-and-safety.md](references/authorization-and-safety.md) for decision rules and evidence hygiene.

## Select a workflow

| Request | Primary workflow | Read |
|---|---|---|
| Map an in-scope web asset | Scope -> passive recon -> low-impact validation | [recon.md](references/recon.md) |
| Review a web app or API | Threat model -> code/traffic review -> test matrix | [vuln-classes.md](references/vuln-classes.md) |
| Audit a contract or dApp | Architecture -> invariants -> source review -> fork/local tests | [web3.md](references/web3.md) |
| Prove a suspected finding | Minimal reproduction in safe environment | [verification-and-poc.md](references/verification-and-poc.md) |
| Draft/respond to a report | Evidence -> realistic impact -> remediation -> triage | [reporting.md](references/reporting.md) |
| Choose tooling | Use the least invasive useful tool | [tooling.md](references/tooling.md) |

## Core workflow

### 1. Scope and model

Map assets, actors, data or funds, trust boundaries, and business-critical actions. Turn them into explicit hypotheses, for example: "Can a user from tenant A read tenant B's invoice?" or "Can an untrusted callback violate accounting invariants?" Link every hypothesis to an allowed asset and a safe test method.

### 2. Discover deliberately

Start with passive sources and supplied source code. For active work, use a narrow target list, conservative concurrency, and the program's rate limits. Inventory endpoints, parameters, roles, contracts, repositories, dependencies, and third-party boundaries. Prioritize auth, authorization, payments, uploads, administrative paths, upgradeability, and cross-boundary data flows.

Do not treat an exposed service, stale DNS name, or public IP as authorization.

### 3. Analyze before testing

Trace each candidate from attacker-controlled input through validation and authorization to the sensitive sink. For code, identify invariants and state transitions. For APIs, compare equivalent requests across two authorized test principals. For contracts, identify privileges, external calls, value accounting, oracle dependencies, and upgrade paths.

Maintain a hypothesis table:

| ID | Asset/feature | Boundary or invariant | Safe test | Evidence | Status |
|---|---|---|---|---|---|
| H-01 | | | | | open / rejected / verified |

### 4. Verify minimally

Prove only the necessary security property with synthetic data, test users, a local deployment, a testnet, or a pinned chain fork. Stop once impact is established. Capture exact requests, source locations, transaction traces, environment versions, and observed versus expected behavior. Redact credentials, tokens, PII, and secrets.

Never escalate a proof by exfiltrating data, draining assets, changing production state, or running broad automated exploitation. If validation would require any of those, explain the remaining condition and ask the program for a controlled validation path.

### 5. Assess impact honestly

Separate confirmed facts from assumptions. Describe prerequisites, attacker capabilities, affected population, and realistic business impact. Use the program's severity rubric first; use CVSS only where it adds clarity. Do not inflate a theoretical attack chain or label a scanner finding as confirmed.

### 6. Report and follow up

Write one independently actionable finding per report unless the chain is inseparable. Include a concise title, affected scope, summary, prerequisites, deterministic reproduction, minimal evidence, impact, remediation, and timeline. Follow the program's disclosure rules; do not publish or share details outside the approved channel.

## Output standards

- Clearly label claims as `confirmed`, `likely`, `unverified`, or `not reproducible`.
- Use sanitized, copyable commands and requests only when they are appropriate for the stated authorized test environment.
- Include the exact test environment, timestamps, asset/version or chain block number, and relevant source commit when known.
- For code review, cite file paths and line numbers; for runtime findings, preserve request/response pairs or traces with secrets removed.
- Recommend a fix that addresses the root cause and at least one regression test.
- Do not claim a bounty amount, guaranteed severity, or exploitability without supporting evidence.

## Completion checklist

- [ ] Scope and test method are explicitly authorized.
- [ ] The evidence is minimal, reproducible, and redacted.
- [ ] The impact reflects demonstrated behavior and stated assumptions.
- [ ] The report identifies a root cause and feasible remediation.
- [ ] A regression test or validation plan accompanies the fix.
- [ ] Disclosure handling follows the program policy.
