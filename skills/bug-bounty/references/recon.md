# Reconnaissance and Attack-Surface Mapping

## Goal

Build a small, accurate inventory that connects each in-scope asset to a business function and test hypothesis. Collection volume is not a result; validated, scoped candidates are.

## Passive-first inventory

Collect only from allowed public sources and program-supplied material:

- Scope list, policy history, public documentation, changelogs, and security contacts.
- Public repositories, package manifests, release artifacts, and source maps when explicitly public.
- Certificate transparency and passive DNS for candidate names; validate scope before visiting or probing.
- Archived URLs and public API documentation to identify deprecated paths and parameters.
- Public contract verification pages, deployment manifests, and governance documentation.

Record source, observation date, confidence, and scope status for every candidate.

## Low-impact active validation

Only after confirming permission, verify a short list with conservative rate and concurrency settings. Prefer normal browser or API behavior using test accounts. Observe redirects, authentication boundaries, content types, response codes, and documented API schemas. Avoid broad port sweeps, recursive content discovery, and unbounded crawling unless expressly permitted.

## Map trust boundaries

Capture the following for each feature:

| Area | Questions |
|---|---|
| Identity | Who can authenticate? How are sessions, recovery, MFA, and federation handled? |
| Authorization | Which role or tenant owns each object and action? |
| Data | Where do PII, credentials, files, and payment data enter and leave? |
| Integrations | Which webhooks, OAuth clients, cloud services, bridges, or oracles cross trust zones? |
| Change control | Who can deploy, upgrade, configure, or administer the asset? |

## Prioritize

Prioritize a candidate when it has high-value state, a role or tenant boundary, complex parsing, an external callback, an upload, an approval/transfer flow, an administrative operation, or recently changed code. Translate it to one falsifiable hypothesis and choose a safe test.

## Deliverable

Return an inventory table and a short ranked queue:

| Asset | Scope proof | Function | Boundary | Candidate hypothesis | Safe next step |
|---|---|---|---|---|---|

Mark unknown ownership and potentially third-party assets as excluded, not as targets.
