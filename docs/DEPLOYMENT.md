# Deployment

## Table Of Contents

1. [Target Network](#target-network)
2. [Official Base Sepolia Network Details](#official-base-sepolia-network-details)
3. [Prerequisites](#prerequisites)
4. [Environment Variables](#environment-variables)
5. [Install And Validate](#install-and-validate)
6. [Local Dry Run](#local-dry-run)
7. [Deploy To Base Sepolia](#deploy-to-base-sepolia)
8. [Expected Deployment Order](#expected-deployment-order)
9. [Post-Deploy Checklist](#post-deploy-checklist)
10. [Verification](#verification)
11. [Operational Notes](#operational-notes)

## Target Network

This repository is configured for **Base Sepolia**, not Ethereum Sepolia.

That means:

- the deployment target is the Base testnet
- the explorer is Base Sepolia's explorer
- the RPC endpoint should point to Base Sepolia

## Official Base Sepolia Network Details

Based on Base documentation:

- network name: `Base Sepolia`
- chain id: `84532`
- currency symbol: `ETH`
- public RPC endpoint: `https://sepolia.base.org`
- block explorer: `https://sepolia.basescan.org`

Sources:

- https://docs.base.org/base-chain/quickstart/connecting-to-base
- https://docs.base.org/base-chain/api-reference/rpc-overview

## Prerequisites

Before deploying, make sure you have:

- Node.js `>= 22.10`
- npm installed
- a funded Base Sepolia deployer wallet
- a Base Sepolia RPC endpoint
- optional Basescan API key for verification

## Environment Variables

Create `.env` from `.env.example`.

Required values:

```bash
BASE_SEPOLIA_RPC_URL=https://sepolia.base.org
DEPLOYER_KEY=
BASESCAN_API_KEY=
```

Optional for local development:

```bash
LOCAL_RPC_URL=http://127.0.0.1:8545
```

### Notes

- `DEPLOYER_KEY` may be provided with or without `0x`
- `BASESCAN_API_KEY` is only needed if you plan to verify contracts
- if you use a private RPC provider, replace the public RPC URL

## Install And Validate

Install dependencies:

```bash
npm install
```

Compile:

```bash
npm run compile
```

Run test suite:

```bash
npm test
```

Run coverage if you want a final confidence pass:

```bash
npx hardhat test --coverage
```

## Local Dry Run

Before deploying to Base Sepolia, it is a good idea to run the script locally.

Use:

```bash
npm run deploy
```

This uses Hardhat's default local environment and confirms:

- deployment order is correct
- constructor wiring is correct
- `setContracts(...)` is called correctly

If you want a local node workflow instead:

```bash
npx hardhat node
npm run deploy:localhost
```

## Deploy To Base Sepolia

Once `.env` is populated:

```bash
npm run deploy:base-sepolia
```

The deploy script is:

- [scripts/deploy.ts](https://github.com/Tenyokj/42protocol/blob/main/scripts/deploy.ts)

## Expected Deployment Order

The script deploys in this exact order:

1. `SVGRenderer`
2. `MetadataRenderer(svgRendererAddress)`
3. `DeepThought`
4. `FortyTwoNFT(deepThoughtAddress, metadataRendererAddress)`
5. `DeepThought.setContracts(fortyTwoNFTAddress, svgRendererAddress)`

This order matters because:

- `MetadataRenderer` depends on `SVGRenderer`
- `FortyTwoNFT` depends on `DeepThought` and `MetadataRenderer`
- `DeepThought` is initialized last with the linked contract addresses

## Post-Deploy Checklist

After a successful deploy, record:

- `SVGRenderer` address
- `MetadataRenderer` address
- `DeepThought` address
- `FortyTwoNFT` address

Then confirm:

1. `DeepThought.initialized()` returns `true`
2. `DeepThought.nftContract()` matches the deployed NFT address
3. `DeepThought.svgRenderer()` matches the deployed SVG renderer address
4. `FortyTwoNFT.deepThought()` matches the deployed DeepThought address
5. `FortyTwoNFT.metadataRenderer()` matches the deployed metadata renderer address

Then run a real smoke test on Base Sepolia:

1. ask a question with `0.042 ETH`
2. confirm the transaction succeeds
3. confirm the NFT mints
4. fetch `tokenURI`
5. confirm metadata and SVG render as expected

## Verification

Base Sepolia verification command:

```bash
npm run verify:base-sepolia -- <contract-address> <constructor-args...>
```

### Constructor arguments by contract

#### `SVGRenderer`

- no arguments

#### `MetadataRenderer`

- `svgRendererAddress`

#### `DeepThought`

- no arguments

#### `FortyTwoNFT`

- `deepThoughtAddress`
- `metadataRendererAddress`

## Operational Notes

### Gas

Deployment is straightforward, but `tokenURI` and SVG generation are intentionally richer than barebones NFT projects.

That is fine because:

- metadata generation happens in view calls
- minting does not generate SVG onchain inside the write path

### Initialization safety

`DeepThought.setContracts(...)` can only be called once.

That is good operationally because it prevents the linked NFT and renderer addresses from being changed after deployment.

### Verification caveat

If Basescan verification behavior changes, you may need to adjust API key setup or explorer config. The current project is prepared for the standard Hardhat verify flow.
