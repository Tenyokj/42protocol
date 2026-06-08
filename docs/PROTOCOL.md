# Vestige Protocol

## Protocol Definition

Vestige is a decentralized inheritance protocol currently targeted at Arc Testnet with Circle-native USDC as the primary asset profile. It defines a trust-minimized framework in which a wallet owner can escrow Circle-native USDC and other ERC20 balances, define a successor, and establish deterministic rules for when that successor may assume control over the escrowed assets.

Vestige is a protocol, not merely a contract artifact. Its behavior is defined by:

- the vault lifecycle
- the actor model
- the balance accounting model
- the claim activation rules
- the operational assumptions around liveness and succession

## Protocol Goal

Vestige exists to preserve asset continuity in self-custody environments.

Its goal is not to approximate legal probate. Its goal is to provide a transparent and enforceable onchain succession path when the original owner no longer demonstrates liveness within a pre-committed window.

## Actor Model

### Owner

The owner is the address that creates and manages a vault.

The owner can:

- create a vault
- set the heir
- configure inactivity and grace windows
- deposit Circle-native USDC and other ERC20 assets
- withdraw while the vault is not claimable
- refresh liveness via `checkIn()`
- disable an empty vault

The owner cannot:

- mutate the vault once it becomes claimable
- reclaim control after inheritance activation

### Heir

The heir is the address designated by the owner to activate inheritance once the claim conditions are satisfied.

The heir can:

- activate inheritance after inactivity and grace expiry
- claim the chain-native asset if present
- claim ERC20 balances one token at a time
- clean up an empty claimed vault

The heir cannot:

- claim before the vault is claimable
- mutate owner configuration
- bypass tracked balance accounting

### External Callers

External callers include wallets, relayers, contract wallets, multisigs, indexers, and frontend operators.

They may:

- fund a vault using `depositETHFor(owner)` when the deployment uses the chain-native asset
- observe protocol state
- index events

They may not:

- claim inheritance unless they are the configured heir
- disable another user’s vault without authorization

## Inheritance Lifecycle

Vestige models inheritance as a deterministic liveness lifecycle.

### Phase 1: Vault Initialization

The owner creates a vault with:

- heir
- inactivity period
- grace period

The vault is now active and `lastCheckIn` is initialized to the creation timestamp.

### Phase 2: Funding

The owner or third parties may fund the vault with:

- Circle-native USDC
- ERC20 balances

These balances remain associated with the vault owner inside protocol accounting.

### Phase 3: Liveness Maintenance

The owner periodically calls `checkIn()`.

This refreshes `lastCheckIn` and resets the inactivity countdown.

### Phase 4: Grace Entry

If the inactivity period expires without a new check-in, the vault enters `GracePeriod`.

At this stage:

- the heir still cannot claim
- the owner can still recover liveness by checking in

### Phase 5: Claimability

If the grace period also expires, the vault becomes `Claimable`.

At this point:

- owner-side mutation paths freeze
- the heir can activate inheritance

### Phase 6: Inheritance Activation

The heir calls a claim function.

Activation:

- marks the vault as claimed
- prevents the owner from regaining control
- moves the system into post-activation payout flows

### Phase 7: Asset Draining and Cleanup

The chain-native asset is claimed directly if present.
ERC20 balances are claimed token-by-token.

Once all tracked balances are zero:

- the vault may be disabled
- the owner may later create a fresh vault lifecycle

## Trust Assumptions

Vestige is trust-minimized, but not assumption-free.

Users still rely on:

- Arc Testnet consensus and timestamp behavior
- correct heir selection by the owner
- safe ERC20 behavior within the tolerated model
- operational liveness discipline by the owner

Users do not need to trust:

- a custodian
- a bank
- an administrator to release funds
- an offchain scheduler to execute claims

## Core Protocol Invariants

Vestige is designed around several invariants:

1. A user may have at most one active vault at a time.
2. Native-asset and ERC20 balances are tracked per vault owner.
3. Owner-side withdrawals and configuration changes are blocked once a vault becomes claimable.
4. Inheritance activation is available only to the configured heir.
5. ERC20 inheritance claims are bounded and token-specific.
6. Vault cleanup is allowed only when tracked balances are empty.
7. Claim execution does not depend on iterating an unbounded token list.

## Protocol Surface

Important user-facing surfaces:

- `createVault`
- `updateHeir`
- `updateInactivityPeriod`
- `updateGracePeriod`
- `checkIn`
- `depositETH`
- `depositETHFor`
- `withdrawETH`
- `depositToken`
- `withdrawToken`
- `claimInheritance`
- `claimETH`
- `claimToken`
- `disableVault`
- state helper views

## Protocol Posture

Vestige is intentionally narrow in scope. It aims to be:

- legible to auditors
- predictable for frontends
- robust under long-term inactivity assumptions
- conservative in gas-sensitive execution paths

Its current design is a foundation for inheritance, not a generalized estate management framework.
