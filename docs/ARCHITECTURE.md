# Vestige Architecture

## Overview

Vestige is an immutable inheritance protocol currently profiled for Arc Testnet and Circle-native USDC-first asset flows. The system is intentionally compact: one core vault contract, deterministic state transitions, explicit accounting, and bounded claim execution.

The current implementation is centered on:

- `contracts/InheritanceVault.sol`

This architecture favors auditability and operational predictability over feature breadth.

## System Model

Vestige models inheritance as a vault lifecycle attached to a wallet owner. Each owner may maintain a single vault at any moment. The vault holds configuration, liveness metadata, and escrow balances.

Core storage surfaces:

- `vaults`
  Stores vault ownership, heir, inactivity and grace windows, latest check-in, and claim activation status.
- `ethBalances`
  Tracks the chain-native asset escrowed for each owner when the deployment uses it.
- `tokenBalances`
  Tracks ERC20 escrowed for each owner and token.
- `activeTokenCounts`
  Tracks how many ERC20 contracts still have non-zero balances for each owner.
- tracked token metadata
  Supports frontend discovery and historical vault lifecycle bookkeeping without being part of critical claim execution.

## Vault Model

Each vault contains:

- owner
- heir
- inactivity period
- grace period
- last check-in timestamp
- existence flag
- inheritance activation flag

The contract allows only one vault per owner at a time. A vault may be disabled and recreated once it is empty.

## Finite State Machine

Vestige uses a four-state vault lifecycle:

1. `Active`
   `block.timestamp <= lastCheckIn + inactivityPeriod`
2. `GracePeriod`
   `block.timestamp > lastCheckIn + inactivityPeriod`
   and
   `block.timestamp <= lastCheckIn + inactivityPeriod + gracePeriod`
3. `Claimable`
   `block.timestamp > lastCheckIn + inactivityPeriod + gracePeriod`
   and inheritance has not yet been activated
4. `Claimed`
   The heir has activated inheritance. The chain-native asset may already be claimed and ERC20 balances may remain until they are drained token-by-token.

This model keeps frontend state derivation straightforward and lets the protocol expose a simple logical lifecycle without background jobs or scheduled execution.

## Native Asset Accounting

The chain-native asset is tracked in `ethBalances[owner]`.

In the Arc Testnet deployment profile used by this repository, Circle-native USDC is the primary protocol asset and is expected to flow through `depositToken()` using Circle’s Arc Testnet USDC contract at `0x3600000000000000000000000000000000000000`. The `ethBalances` mapping remains part of the immutable EVM vault design for generic native-asset support.

Funding paths:

- `depositETH()`
- `depositETHFor(owner)`
- `receive()`

Owner withdrawals are allowed only while the vault is not claimable. Once inheritance is activated, native-asset claims move exclusively through heir-side inheritance functions.

## ERC20 Accounting

ERC20 balances are tracked in `tokenBalances[owner][token]`.

Deposits use the actual amount received by the contract:

1. record `balanceBefore`
2. execute `safeTransferFrom`
3. compute `receivedAmount = balanceAfter - balanceBefore`
4. credit the vault with `receivedAmount`

This protects accounting against fee-on-transfer, reflection, and taxed token mechanics where the requested amount differs from the effective amount delivered.

## Why Granular Claims Exist

Vestige intentionally does not implement “claim all ERC20 balances in one transaction.”

Reasons:

- unbounded loops create gas-DoS risk
- a vault with many tokens can become unclaimable if all claims are forced into one path
- production inheritance flows must remain executable even with large or unusual token inventories

Instead:

- the chain-native asset can be claimed directly if present
- ERC20 balances are claimed one token at a time with `claimToken(owner, token, receiver)`

This keeps each claim bounded and operationally predictable.

## Token Discovery Model

Tracked token lists exist for discovery, not execution.

Vestige records token addresses in `_trackedTokens[owner]` for the current vault lifecycle so that frontends and indexers can present the asset surface. However, the protocol never depends on iterating this list during critical claim execution.

When a vault is disabled:

- tracked tokens are cleared
- the epoch counter increments
- future deposits start a fresh lifecycle

This keeps the accounting surface clean without reintroducing unbounded claim loops.

## Disable and Cleanup Model

A vault can be removed only when:

- `ethBalances[owner] == 0`
- `activeTokenCounts[owner] == 0`

This ensures cleanup is constant-time and does not require iterating over all tracked token addresses.

Before inheritance activation:

- only the owner may disable an empty vault

After inheritance activation:

- the owner or heir may perform cleanup once assets are fully drained

## Pause Model

Vestige includes a limited emergency pause.

Purpose:

- contain newly discovered operational issues
- halt state-changing flows while an incident is assessed

Non-purpose:

- administrator access to user funds
- asset migration
- upgrade orchestration

Pause is an operational safety control, not a custodial override.

## Why Vestige Is Not Upgradeable

Vestige is designed as an immutable protocol because inheritance systems depend on long-lived user expectations.

Reasons to avoid upgradeability here:

- successor rights should not depend on future admin decisions
- escrow semantics should remain stable over multi-year horizons
- auditability is improved when the deployed logic is fixed
- governance and upgrade risk can become a protocol-level trust assumption

Vestige chooses immutability and explicit versioning over a mutable proxy architecture.

## Architectural Tradeoffs

Intentional exclusions in the current version:

- no NFT inheritance
- no multiple heirs
- no split ratios
- no social recovery
- no offchain secret storage
- no guardian arbitration

These exclusions reduce moving parts and keep the current system suitable for audit and deterministic operation.
