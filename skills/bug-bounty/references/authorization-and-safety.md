# Authorization, Scope, and Evidence

## Scope decision

Classify each proposed action before performing it.

| Condition | Decision |
|---|---|
| Asset, action, and environment are named as allowed | Proceed within stated limits. |
| Asset is in scope but the action is prohibited or ambiguous | Do not perform it; request clarification or use a non-invasive alternative. |
| Asset is not listed, is a third party, or is production-only without safe harbor | Treat it as out of scope. |
| A suspected issue requires harmful validation | Stop at the lowest-impact evidence and request a controlled test path. |

Authorization should cover more than a domain name. Check environment, account role, testing window, automation, data handling, denial-of-service limits, smart-contract forks/testnets, and disclosure conditions.

## Safe proof hierarchy

Use the first adequate level:

1. Source/configuration review.
2. Passive observation and supplied artifacts.
3. A local deployment or isolated test fixture.
4. Program-provided sandbox, test account, or testnet.
5. Pinned fork/simulation without broadcasting transactions.
6. A narrowly approved production validation using synthetic data.

Do not move to a higher level merely to make a PoC more dramatic.

## Evidence log

For every material test, record:

- UTC timestamp and researcher/test-account identifier.
- Asset URL, repository commit, contract address, or chain plus block number.
- Authorization reference and applicable rate limit.
- Request, command, test case, or transaction simulation with secrets removed.
- Expected result, observed result, and supporting artifact hash or file path.
- Any data touched and the redaction/deletion decision.

Keep raw evidence private and encrypted where practical. Store only the minimum personal data needed for the report. Remove copied secrets from notes and rotate or report them through the designated channel instead of testing them.

## Stop conditions

Stop and notify the program when testing could cause availability impact, affects a non-test user, reveals material secrets, changes financial or security state, or expands into a third-party system. Preserve what is already sufficient, including timestamps and a sanitized trace.

## Researcher conduct

Use separate authorized test accounts. Respect rate limits and `robots.txt` only as a crawling signal; the program policy remains the authority. Do not use social engineering, credential stuffing, malware, persistence, destructive payloads, bulk downloading, data resale, or public disclosure before authorization.
