# Vestige Deployment

## Overview

Vestige is deployed with Hardhat using a single production-focused script:

- `scripts/deploy.ts`

The deployment flow is intentionally simple:

1. connect to the target network
2. deploy `InheritanceVault`
3. print deployment metadata
4. optionally verify on supported explorers if configuration is present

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
- `SEPOLIA_RPC_URL`
  RPC endpoint for Sepolia deployment.
- `ETHERSCAN_API_KEY`
  Explorer verification key used by `hardhat-verify`.

Example `.env` snippet:

```bash
DEPLOYER_KEY=0xYOUR_PRIVATE_KEY
LOCAL_RPC_URL=http://127.0.0.1:8545
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/YOUR_KEY
ETHERSCAN_API_KEY=YOUR_ETHERSCAN_KEY
```

## Supported Networks

Current Hardhat configuration includes:

- `hardhat`
- `localhost`
- `sepolia` when `SEPOLIA_RPC_URL` is configured

Mainnet deployment can be added by extending `hardhat.config.ts` with the same pattern used for Sepolia.

## Deployment Commands

### Local ephemeral deployment

```bash
npm run deploy
```

### Local RPC deployment

```bash
npm run deploy:localhost
```

### Sepolia deployment

```bash
npm run deploy:sepolia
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

Typical sequence:

```bash
npm install
npm run compile
npm test
npm run deploy:sepolia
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

The deployment script attempts explorer verification using Hardhat’s verify task.

Equivalent manual fallback:

```bash
npx hardhat verify --network sepolia <DEPLOYED_ADDRESS>
```

If the contract is already verified, the script treats that as a non-fatal condition and reports it cleanly.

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
   - ETH deposit
   - ERC20 deposit
   - check-in
   - claimability countdown
6. verify explorer source if supported
7. record the address in protocol documentation and frontend configuration

## Operational Notes

- Vestige is immutable. Deployment review matters.
- Pause authority exists, so deployment ownership should be handled with the same care as other protocol admin keys.
- For production environments, consider transferring ownership of the deployed contract to a secure multisig after deployment.
- Frontend and monitoring infrastructure should be updated only after the deployment address is confirmed.
