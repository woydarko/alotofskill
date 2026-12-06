# Vulnerability Reporting and Triage

## Report structure

```markdown
# [Severity] [vulnerability class] in [component] allows [concrete impact]

## Summary
State the defect, affected scoped asset, and demonstrated consequence in two or three sentences.

## Affected asset and environment
- Asset/version/commit/address:
- Test date (UTC):
- Authorized test environment and account role:

## Severity and impact
Use the program rubric first. State prerequisites, attacker capability, affected users/assets, and what was demonstrated. Include a CVSS vector only if the program accepts it.

## Steps to reproduce
1. Prerequisite/setup
2. Minimal action
3. Observed result

## Evidence
Attach sanitized request/response, logs, screenshots, trace, or deterministic test.

## Root cause
Explain the faulty authorization, validation, state transition, or code path.

## Remediation
Propose the smallest durable fix and a regression test.

## Notes
List assumptions, redactions, and any safe cleanup performed.
```

## Severity discipline

Base severity on observed impact, not a worst-case chain. State separately: confirmed capabilities, required conditions, and unverified escalation paths. For Web3, quantify risk only when grounded in program-defined impact, current protocol state, and testable assumptions. Do not present a hypothetical fund drain, RCE, or account takeover as proven without a safe end-to-end demonstration or program confirmation.

## Triage responses

- Answer questions with a clarified reproduction, source location, or sanitized evidence.
- If a report is marked duplicate, ask courteously whether the root cause and impact overlap; do not reveal details publicly.
- If severity differs, map each disputed prerequisite and impact claim to evidence or accept the correction.
- Supply a regression test or patch validation when asked, without modifying the program's systems unless invited.
- Observe embargoes and coordinated-disclosure timelines.

## Quality check

- Is the asset explicitly in scope?
- Can an independent reviewer reproduce the exact observed behavior?
- Are all secrets and personal data removed?
- Is the claimed impact no broader than the evidence?
- Does remediation fix the cause rather than a single input?
