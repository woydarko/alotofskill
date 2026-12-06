# Smart Contract and dApp Review

## Establish context

Record chain, contract addresses, verified source status, implementation and proxy addresses, deployment block, compiler settings, relevant commits, privileged roles, token assumptions, and program rules for forks/testnets. Resolve proxy and upgrade relationships before judging implementation code.

## Map value and authority

For each contract, list:

- Assets held or accounted for, including non-standard token behavior.
- Entrypoints, callers, modifiers, role admins, and upgrade authority.
- State variables that encode balances, shares, debt, collateral, prices, and permissions.
- External calls, callbacks, hooks, delegatecalls, bridges, oracles, and off-chain signers.
- Invariants: conservation of value, solvency, authorization, replay resistance, one-time initialization, and accounting consistency.

## Review checklist

| Surface | Questions | Safer validation |
|---|---|---|
| Initialization/proxy | Can implementation or proxy be initialized twice? Are admin and storage layouts correct? | Unit test initialization order and inspect storage layout |
| Access control | Are role grants, ownership transfers, signatures, and timelocks bound correctly? | Negative tests from unauthorized addresses |
| Accounting | Are shares, decimals, fees, rounding, and transfer side effects consistent? | Property/invariant tests across edge values |
| External calls | Does a callback occur before state is finalized? Are return values handled? | Malicious mock in a local unit test |
| Oracles | Is price freshness, scale, source, and manipulation resistance appropriate? | Mock stale/incorrect values and assert safe rejection |
| Signatures | Are nonce, deadline, chain ID, contract, signer, and action bound? | Replay/altered-message tests in local environment |
| Upgrades | Can an upgrade bypass authorization or corrupt storage? | Upgrade simulation and storage-layout comparison |
| Cross-chain | Are origin, receiver, message ID, finality, and replay checks complete? | Mock duplicate/forged messages in a test harness |
| dApp/API boundary | Does the frontend hide a privileged endpoint or trust client values? | Call documented backend/contract interfaces with test principals |

## Testing order

1. Compile and run the existing test suite.
2. Add unit tests for each invariant and access-control negative case.
3. Use fuzzing/property tests for arithmetic, state transitions, and input ranges.
4. Use a pinned fork only to reproduce real state safely; do not broadcast or manipulate public markets.
5. Capture the block number, fork URL type (without credential), token balances before/after, and trace.

## Findings

Show the violated invariant and a deterministic test assertion. Distinguish a code defect from an economically exploitable issue: document liquidity, prerequisites, privileges, timing, and guardrails. Follow the program's Web3 impact rubric rather than forcing web CVSS labels onto financial-risk findings.
