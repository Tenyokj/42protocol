# Testing

## Table Of Contents

1. [Overview](#overview)
2. [Current Status](#current-status)
3. [Test Files](#test-files)
4. [What Is Covered](#what-is-covered)
5. [Coverage Goals](#coverage-goals)
6. [How To Run Tests](#how-to-run-tests)
7. [How To Read The Suite](#how-to-read-the-suite)
8. [Suggested Future Tests](#suggested-future-tests)

## Overview

The repository includes unit and integration-style tests for the core protocol flow.

The suite is designed to validate:

- contract initialization
- pricing and payment logic
- free-question behavior
- NFT minting
- metadata generation
- SVG generation
- owner-only behavior
- withdrawal
- deterministic answer range mapping

## Current Status

At the time of writing:

- `29` tests pass
- coverage is above `95%`

That gives strong confidence for a Base Sepolia deployment.

## Test Files

- [test/DeepThought.test.ts](https://github.com/Tenyokj/42protocol/blob/main/test/DeepThought.test.ts)
- [test/MetadataRenderer.test.ts](https://github.com/Tenyokj/42protocol/blob/main/test/MetadataRenderer.test.ts)
- [test/SVGRenderer.test.ts](https://github.com/Tenyokj/42protocol/blob/main/test/SVGRenderer.test.ts)

Helper contracts used by tests:

- [contracts/mocks/MockSVGRenderer.sol](https://github.com/Tenyokj/42protocol/blob/main/contracts/mocks/MockSVGRenderer.sol)
- [contracts/mocks/DeepThoughtHarness.sol](https://github.com/Tenyokj/42protocol/blob/main/contracts/mocks/DeepThoughtHarness.sol)

## What Is Covered

### `DeepThought`

- one-time initialization
- owner-only initialization
- zero-address rejection
- repeat initialization rejection
- insufficient ETH rejection
- successful ask flow
- free-question consumption
- ask flow without NFT initialization
- answer text mapping
- withdrawal

### `FortyTwoNFT`

- minting through `DeepThought`
- question-to-token linking
- `tokenURI`

### `MetadataRenderer`

- rarity mapping
- metadata trait inclusion
- JSON escaping behavior

### `SVGRenderer`

- answer text mapping
- all themed rendering branches
- XML escaping
- invalid answer rejection

## Coverage Goals

The project target was at least `95%` coverage.

That target is now exceeded.

This is useful because the protocol is small enough that very high coverage is realistic and worthwhile.

## How To Run Tests

Run the main suite:

```bash
npm test
```

Run coverage:

```bash
npx hardhat test --coverage
```

Compile before testing if needed:

```bash
npm run compile
```

## How To Read The Suite

### `DeepThought.test.ts`

Read this first.

It describes the protocol lifecycle from the user's perspective.

### `MetadataRenderer.test.ts`

Read this second.

It describes how the NFT metadata is built and what traits are expected.

### `SVGRenderer.test.ts`

Read this third.

It focuses on visual branches and text escaping.

## Suggested Future Tests

If the protocol grows, useful next tests would be:

- end-to-end frontend smoke tests
- marketplace compatibility checks
- gas snapshot comparisons
- deployment-script assertions
- tests for future achievement mechanics
- tests for a fallback SVG path without `foreignObject`
