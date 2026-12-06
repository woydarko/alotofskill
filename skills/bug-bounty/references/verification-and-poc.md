# Verification and Minimal Proofs of Concept

## Proof standard

A finding is confirmed when a reviewer can reproduce the security-relevant behavior under the stated authorized conditions. A PoC should show the smallest complete sequence: setup, trigger, observed result, and assertion. It should not retrieve unnecessary data, alter production state, or conceal its actions.

## Reproduction record

Include:

1. Environment: target version/commit, URL or contract address, chain and block if applicable.
2. Authorization: permitted test accounts, sandbox, fork, or program instruction.
3. Preconditions: role, object ownership, balances, feature flags, and fixtures.
4. Exact sanitized steps or test code.
5. Expected and actual outcomes.
6. Minimal evidence: response metadata, sanitized body fragment, log, trace, or failing assertion.
7. Cleanup and the point at which testing stopped.

## Web/API pattern

Use two named test principals and synthetic objects. Capture a baseline request from the owning account, then the equivalent request from the non-owning account. The proof is the authorization decision difference, not a bulk export of data. For write paths, prefer a harmless no-op, a rejected dry run, or a disposable test object.

## Smart-contract pattern

Use a unit test, local chain, testnet, or pinned fork. Pin the block, construct only the needed state, assert the invariant before and after the call, and avoid broadcast. Include compiler/tool versions and deterministic setup. A trace or event log can support the result; never include private RPC credentials.

## Example assertion skeleton

```text
given: a permitted test fixture with clearly named principals
when: the non-authorized principal performs the minimal candidate action
then: assert the security invariant is violated (or the request succeeds unexpectedly)
and: preserve only sanitized output needed to establish that result
```

## Inconclusive results

Say `unverified` when the behavior depends on unavailable configuration, third-party state, timing, or prohibited production validation. Report the evidence, missing prerequisite, and the exact safe validation the program could perform. Do not manufacture impact or call an inconclusive result exploitable.
