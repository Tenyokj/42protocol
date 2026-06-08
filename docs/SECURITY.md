# Vestige Security

## Security Posture

Vestige is designed for long-lived asset escrow under succession constraints. That means its security model must account not only for theft, but also for lock-up risk, gas griefing, unexpected token behavior, and ambiguous lifecycle transitions.

The protocol emphasizes bounded execution, immutable behavior, and explicit state transitions.

## Threat Model

Vestige primarily defends against:

- unauthorized inheritance claims
- owner-side withdrawals after claimability
- gas-DoS caused by unbounded token iteration
- accounting mismatches from fee-on-transfer ERC20 tokens
- reentrancy during asset withdrawal or claim execution
- malformed or empty cleanup flows

Vestige does not attempt to solve:

- offchain legal disputes over heir legitimacy
- key compromise before claimability
- malicious token semantics beyond what `SafeERC20` and bounded accounting can reasonably tolerate
- social recovery or guardian arbitration

## Gas Abuse Resistance

### Why Unbounded Claim Loops Were Removed

A common failure mode in inheritance vaults is forcing all deposited tokens to be transferred in one “claim everything” transaction.

That pattern is dangerous because:

- token counts can grow large
- transfer costs vary across ERC20 implementations
- a single transaction can become unexecutable

Vestige avoids this by design.

Inheritance claims are split into:

- `claimInheritance(owner)` for inheritance activation plus native-asset claim
- `claimETH(owner, receiver)` for explicit native-asset payout
- `claimToken(owner, token, receiver)` for one ERC20 at a time

This keeps execution bounded and prevents vaults from becoming unclaimable solely due to token count growth.

### O(1) Empty Vault Checks

Cleanup is also designed to avoid unbounded iteration.

Rather than scanning tracked token arrays, Vestige maintains:

- `activeTokenCounts[owner]`

This allows `disableVault` to determine whether a vault is empty in constant time.

## Fee-On-Transfer Handling

Some ERC20 tokens do not transfer the full requested amount.

Examples:

- taxed tokens
- reflection tokens
- burn-on-transfer tokens

Vestige deposits account for this by crediting the actual amount received:

1. capture pre-transfer contract balance
2. execute `safeTransferFrom`
3. measure post-transfer contract balance
4. credit only the difference

This prevents accounting drift between protocol state and actual token balances.

## Reentrancy Protection

Vestige protects asset-exit paths with `ReentrancyGuard`.

Protected flows include:

- `withdrawETH`
- `withdrawToken`
- `claimInheritance`
- `claimETH`
- `claimToken`

In addition, the contract follows checks-effects-interactions discipline:

- validate conditions
- update internal balances and flags
- perform external token or native-asset transfer

This reduces exposure to callback-based reentrancy patterns.

## Authorization Model

Owner-only flows:

- configuration updates
- owner withdrawals
- owner check-ins
- owner-side vault cleanup before claim activation

Heir-only flows:

- inheritance activation
- chain-native asset claim
- ERC20 token claim
- claimed-vault cleanup after balances are drained

The protocol explicitly blocks owner-side mutation once the vault becomes claimable.

## Pause Controls

Vestige includes a limited emergency pause controlled by the contract owner.

Purpose:

- halt state-changing operations if an operational issue is identified
- provide time for public incident communication and containment

Limits:

- pause does not grant withdrawal rights to the owner
- pause does not enable upgrades
- pause does not change escrow ownership semantics

This is a containment control, not a custodial override.

## Immutable Deployment Rationale

Vestige intentionally avoids upgradeability.

Why this matters for security:

- users can reason about a fixed inheritance surface
- successors are not exposed to future governance logic changes
- proxy admin or implementation compromise risk is eliminated
- audits remain tied to the deployed bytecode

The tradeoff is that fixes require explicit versioned redeployment rather than upgrades.

## Edge Cases

### Claimable Freeze

Once a vault becomes claimable:

- owner cannot withdraw
- owner cannot update heir
- owner cannot update periods
- owner cannot deposit new balances
- owner cannot check in

This prevents post-expiry race conditions where the owner could mutate state after the heir’s rights have matured.

### Smart Contract Heirs

An heir may be a smart contract or multisig. Direct native-asset delivery to that address may fail if the recipient rejects transfers.

Vestige supports:

- `claimETH(owner, receiver)`

This allows the heir to redirect the native asset to a compatible receiver while preserving authorization.

### Claimed but Not Fully Drained

After inheritance activation, the vault is in `Claimed` state even if some ERC20 balances remain.

This is intentional:

- activation irreversibly transfers succession authority to the heir
- token draining can continue over multiple bounded transactions

### Third-Party Native-Asset Funding

Vestige accepts explicit third-party vault funding via:

- `depositETHFor(owner)`

The bare `receive()` path only credits the sender’s own vault. This avoids ambiguity when the chain-native asset is sent by multisigs, routers, or unrelated external accounts.

### Malicious ERC20 Tokens

`SafeERC20` helps normalize many broken token behaviors, but it does not remove all token-level risk. A token may still:

- revert
- consume abnormal gas
- behave unexpectedly around hooks or transfer semantics

Vestige mitigates this operationally through bounded claims and actual-received accounting, but it does not claim universal compatibility with every non-standard token design.

## Audit Focus Areas

An external audit should pay particular attention to:

- state transition correctness
- heir authorization boundaries
- post-claim owner freeze conditions
- cleanup invariants
- native-asset receiver behavior
- long-term timestamp assumptions
- non-standard ERC20 compatibility boundaries
