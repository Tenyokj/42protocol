# Vestige Deployment

## Overview

Vestige is deployed with Hardhat using a single production-focused script:

- `scripts/deploy.ts`

The deployment flow is intentionally simple:

1. connect to the target network
2. deploy `InheritanceVault`
3. print deployment metadata
4. optionally verify on supported explorers if configuration is present

The repository is currently profiled for Arc Testnet with Circle-native USDC as the primary asset address:

- Arc Testnet chain ID: `5042002`
- Arc Testnet RPC: `https://rpc.testnet.arc.network`
- Circle-native USDC on Arc Testnet: `0x3600000000000000000000000000000000000000`

## Prerequisites

- Node.js `>= 22.10`
- npm dependencies installed
- `.env` configured when deploying outside local development

## Environment Variables

Common variables used by the current repository:

- `DEPLOYER_KEY`
  Private key used for testnet or mainnet deployment.
- `LOCAL_RPC_URL`
  RPC endpoint for local Hardhat or local node execution.
- `ARC_TESTNET_RPC_URL`
  RPC endpoint for Arc Testnet deployment.
- `ARC_TESTNET_USDC_ADDRESS`
  Circle-native USDC contract address used by frontend and ops tooling.
- `ETHERSCAN_API_KEY`
  Optional explorer verification key used only if a supported verifier is configured later.

Example `.env` snippet:

```bash
DEPLOYER_KEY=0xYOUR_PRIVATE_KEY
LOCAL_RPC_URL=http://127.0.0.1:8545
ARC_TESTNET_RPC_URL=https://rpc.testnet.arc.network
ARC_TESTNET_USDC_ADDRESS=0x3600000000000000000000000000000000000000
ETHERSCAN_API_KEY=YOUR_ETHERSCAN_KEY
```

## Supported Networks

Current Hardhat configuration includes:

- `hardhat`
- `localhost`
- `arcTestnet` when `ARC_TESTNET_RPC_URL` is configured

Mainnet deployment can be added later with an Arc mainnet profile once Circle publishes or grants the required production network details for your environment.

## Deployment Commands

### Local ephemeral deployment

```bash
npm run deploy
```

### Local RPC deployment

```bash
npm run deploy:localhost
```

### Arc Testnet deployment

```bash
npm run deploy:arc
```

## Deployment Script Behavior

`scripts/deploy.ts` performs:

- runtime network connection through Hardhat 3
- signer discovery
- chain id detection
- contract deployment
- deployment address logging
- deployment transaction and block metadata logging
- optional explorer verification

Verification is attempted only when:

- the network is not the in-memory Hardhat network
- `ETHERSCAN_API_KEY` is configured

## Hardhat Deployment Walkthrough

Typical Arc Testnet sequence:

```bash
npm install
npm run compile
npm test
npm run deploy:arc
```

Expected console output includes:

- protocol name
- target network name
- deployer address
- chain id
- deployed contract address
- deployment transaction hash
- block number
- verification status when enabled

## Verification

The deployment script currently skips verification on Arc Testnet because this repository does not yet ship an Arc explorer verifier integration for Hardhat.

Equivalent manual fallback:

```bash
npx hardhat verify --network arcTestnet <DEPLOYED_ADDRESS>
```

Use the manual command only after adding a supported Arc verification configuration.

## Post-Deployment Checklist

After deployment:

1. confirm the deployed address in explorer and local records
2. confirm ownership is assigned to the intended deployer
3. call read-only helpers:
   - `MIN_INACTIVITY_PERIOD`
   - `MAX_INACTIVITY_PERIOD`
   - `MIN_GRACE_PERIOD`
   - `MAX_GRACE_PERIOD`
4. create a test vault on the target network
5. test:
   - Circle-native USDC deposit through `depositToken`
   - optional native-asset deposit if your flow uses it
   - ERC20 deposit
   - check-in
   - claimability countdown
6. verify explorer source if supported in your environment
7. record the address in protocol documentation and frontend configuration

## Operational Notes

- Vestige is immutable. Deployment review matters.
- Pause authority exists, so deployment ownership should be handled with the same care as other protocol admin keys.
- For production environments, consider transferring ownership of the deployed contract to a secure multisig after deployment.
- Frontend and monitoring infrastructure should be updated only after the deployment address is confirmed.
- Circle’s docs for Arc Testnet note that the network uses Circle-native USDC as the primary application asset, but onchain transactions may still require the separate native gas token depending on your execution path.
