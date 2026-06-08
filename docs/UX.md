# Vestige UX Flows

## UX Goal

Vestige should feel predictable, explicit, and safety-oriented. Users are not interacting with a speculative DeFi primitive; they are configuring long-term succession for self-custodied assets. The user experience should therefore prioritize clarity, lifecycle visibility, and failure explanation.

## Primary User Roles

- vault owner
- heir
- third-party funder
- frontend observer or indexer

## Owner Flow: Create a Vault

### User intent

The user wants to establish an inheritance configuration.

### Inputs

- heir address
- inactivity period
- grace period

### Expected UI steps

1. Present heir entry with validation.
2. Present inactivity and grace configuration in human-readable units.
3. Explain that only one vault may exist at a time.
4. Explain that the vault becomes immutable from the owner side once it is claimable.
5. Submit `createVault(heir, inactivityPeriod, gracePeriod)`.

### User feedback

Display:

- vault created
- last check-in timestamp
- next grace threshold
- next claimable threshold

## Owner Flow: Deposit Assets

### Circle-native USDC deposit

Primary Arc deployment flow:

- approve Arc Testnet USDC at `0x3600000000000000000000000000000000000000`
- call `depositToken(token, amount)`

### Native-asset deposit

Available paths:

- `depositETH()`
- `depositETHFor(owner)` for explicit third-party funding

### ERC20 deposit

Flow:

1. select token
2. approve token spend
3. call `depositToken(token, amount)`
4. display actual credited amount if the token is fee-on-transfer

### UX note

The UI should distinguish:

- requested token deposit amount
- actual credited amount

This is important for taxed or fee-on-transfer tokens.

## Owner Flow: Check In

### User intent

The owner wants to refresh liveness and prevent inheritance activation.

### Flow

1. display the current state
2. show a countdown to grace entry and claimability
3. if the vault is still mutable, show the primary action: `I'm Alive`
4. submit `checkIn()`
5. refresh `lastCheckIn` and all time-derived views

### UX note

This is the most important recurring interaction in Vestige and should be the most prominent action in the interface.

## Owner Flow: Withdraw Assets

Owners may withdraw only while the vault is not claimable.

UI should:

- show available USDC balance first
- show any chain-native asset balance separately when used
- show tracked token balances
- explain that withdrawals are disabled once claimability begins

If a withdrawal fails because the vault is already claimable, the frontend should explain:

- the inactivity and grace windows have fully elapsed
- owner-side withdrawal authority is now frozen

## Heir Flow: Observe a Vault

A heir-facing view should present:

- owner address
- current state
- claimability countdown
- tracked tokens
- USDC balance
- chain-native asset balance if used
- whether inheritance has already been activated

This allows the heir to understand whether:

- no action is possible yet
- the vault is in grace
- inheritance can be activated
- remaining ERC20 balances still need to be drained

## Heir Flow: Activate Inheritance

When the vault becomes claimable, the heir may:

- call `claimInheritance(owner)` to activate inheritance and claim the chain-native asset directly if present
- call `claimETH(owner, receiver)` to direct the chain-native asset to another receiver
- call `claimToken(owner, token, receiver)` for each ERC20 token

### UX note

Frontends should explain that:

- Circle-native USDC claims remain token-based and explicit
- the chain-native asset can be claimed immediately if present
- ERC20 claims are intentionally granular
- multiple token claims may be needed to fully drain the vault

This is not a UX flaw. It is a safety property.

## Cleanup Flow

Once all balances are zero:

- owner may disable their own empty vault
- heir may also disable a claimed and drained vault

UI should present cleanup as:

- an optional maintenance action
- not a prerequisite for inheritance correctness

## Failure Cases and User Explanation

### `VaultClaimable`

Meaning:

- the owner waited too long
- claimability has started
- owner-side mutation is now blocked

Recommended explanation:

"This vault has passed its inactivity and grace windows. Owner-side changes are now locked."

### `VaultNotClaimable`

Meaning:

- the heir is too early

Recommended explanation:

"The owner’s inactivity and grace windows have not both elapsed yet."

### `VaultAlreadyClaimed`

Meaning:

- inheritance activation already happened

Recommended explanation:

"Inheritance has already been activated. Remaining actions are limited to draining balances and optional cleanup."

### `InsufficientBalance`

Meaning:

- the requested withdrawal or claim exceeds the tracked balance
- or the balance was already drained

Recommended explanation:

"The requested asset balance is no longer available in the vault."

### `EthTransferFailed`

Meaning:

- the receiver rejected the chain-native asset or could not accept the transfer

Recommended explanation:

"This receiver cannot accept the chain-native asset. Try claiming to another address with `claimETH(owner, receiver)`."

## Frontend Data Model

A production frontend should combine:

- direct view calls
- indexed events
- countdown rendering

Recommended read surface:

- `getVaultDetails(owner)`
- `getVaultState(owner)`
- `claimableAt(owner)`
- `gracePeriodStartsAt(owner)`
- `timeUntilClaimable(owner)`
- `getTrackedTokens(owner)`
- `ethBalances(owner)`
- `tokenBalances(owner, token)`
- `activeTokenCounts(owner)`

## UX Principle

Vestige should communicate one message clearly:

ownership remains with the user while they remain active; inheritance becomes deterministic only after clearly defined inactivity and grace windows expire.
