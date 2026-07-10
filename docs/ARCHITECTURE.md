# Architecture

## Table Of Contents

1. [Purpose](#purpose)
2. [Why The Protocol Is Split Into Four Contracts](#why-the-protocol-is-split-into-four-contracts)
3. [High-Level System Diagram](#high-level-system-diagram)
4. [Responsibility By Contract](#responsibility-by-contract)
5. [Primary Data Flow](#primary-data-flow)
6. [Question Lifecycle](#question-lifecycle)
7. [NFT Lifecycle](#nft-lifecycle)
8. [Seed And Determinism](#seed-and-determinism)
9. [Rendering Pipeline](#rendering-pipeline)
10. [Storage Design](#storage-design)
11. [Why This Architecture Is Good](#why-this-architecture-is-good)
12. [Known Tradeoffs](#known-tradeoffs)

## Purpose

42 Protocol is not just an ERC-721 contract with a random image attached.

It is a small protocol made of four layers:

- user interaction and payment
- answer generation and storage
- NFT ownership
- visual and metadata rendering

The architecture matters because each of those concerns has different requirements:

- payment logic should stay simple and auditable
- NFT logic should stay ERC-721 focused
- metadata logic should stay formatting-focused
- SVG generation should stay pure and isolated

Splitting those concerns keeps the code easier to understand and easier to test.

## Why The Protocol Is Split Into Four Contracts

If all logic lived inside one contract, the result would quickly become difficult to maintain:

- pricing logic mixed with rendering logic
- answer generation mixed with Base64 metadata assembly
- ERC-721 ownership mixed with XML escaping
- question storage mixed with visual themes

Instead, the system is separated like this:

- `DeepThought`
  Protocol state, payments, answer generation, free-question mechanic, initialization.
- `FortyTwoNFT`
  Ownership and `tokenURI`.
- `MetadataRenderer`
  JSON assembly and trait generation.
- `SVGRenderer`
  Pure SVG image generation.

This is a good tradeoff because it avoids a giant monolith without over-fragmenting the system into too many contracts.

## High-Level System Diagram

```text
User
  |
  | ask(question) + 0.042 ETH
  v
DeepThought
  |
  | mintForQuestion(...)
  v
FortyTwoNFT
  |
  | generateTokenURI(...)
  v
MetadataRenderer
  |
  | generateSVG(...)
  v
SVGRenderer
```

There is one important design rule in this system:

`DeepThought` is the source of truth for question records.

Everything else references it.

## Responsibility By Contract

### `DeepThought`

This is the protocol core.

It is responsible for:

- charging `0.042 ETH`
- consuming `freeQuestions` credits
- generating the deterministic seed
- converting the seed into an answer type
- storing question data
- awarding a free future ask on `The Question`
- minting the NFT through `FortyTwoNFT`
- exposing read functions for NFT and frontends

This contract should remain the single canonical record for:

- who asked
- what they asked
- when they asked
- what answer they got
- which deterministic seed was used

### `FortyTwoNFT`

This contract is intentionally narrow in scope.

It is responsible for:

- ERC-721 ownership
- minting one NFT per question
- mapping `tokenId -> questionId`
- serving `tokenURI`

It does **not** try to generate metadata itself.

That is important because NFT ownership logic and metadata formatting logic age differently. Splitting them avoids turning `FortyTwoNFT` into an oversized contract.

### `MetadataRenderer`

This contract takes protocol data and formats it into ERC-721 metadata JSON.

It is responsible for:

- producing a `data:application/json;base64,...` token URI
- deriving rarity text from answer type
- including protocol traits
- embedding the Base64 SVG image
- escaping JSON-sensitive characters

### `SVGRenderer`

This contract is pure rendering logic.

It is responsible for:

- answer text display
- background theme selection
- star generation from deterministic seed
- answer-specific visual effects
- XML escaping of user text

Keeping it pure is useful because:

- it is easy to test
- it has no state
- it is reusable
- it does not affect mint-time storage

## Primary Data Flow

### Protocol write path

The write path starts with a user transaction:

1. user calls `DeepThought.ask(question)`
2. contract checks free credit or ETH payment
3. contract derives seed
4. contract maps seed to `AnswerType`
5. contract stores question record
6. contract optionally awards a free future ask
7. contract mints NFT through `FortyTwoNFT`

### NFT read path

The read path starts with a wallet, marketplace, or frontend:

1. `tokenURI(tokenId)` is called on `FortyTwoNFT`
2. `FortyTwoNFT` loads question data from `DeepThought`
3. `FortyTwoNFT` asks `MetadataRenderer` to build metadata
4. `MetadataRenderer` asks `SVGRenderer` to build the image
5. full on-chain JSON is returned

## Question Lifecycle

### 1. Ask phase

The user submits a string question.

The protocol then decides whether the ask is:

- paid, or
- free because of a previous rare reward

### 2. Seed phase

The contract creates one deterministic seed using:

- caller address
- block number
- block timestamp
- `block.prevrandao`
- question id

That seed is stored permanently and reused later.

This is important because the answer and the NFT art should both derive from the same question event.

### 3. Answer phase

The seed is mapped into one answer branch.

The answer is then stored as `AnswerType`, not as freeform text.

That keeps storage smaller and simplifies renderer logic.

### 4. Mint phase

If contracts are initialized, `DeepThought` mints an NFT for the asker.

The NFT itself does not duplicate all question data in storage. It references `DeepThought`.

## NFT Lifecycle

### Mint

`FortyTwoNFT.mintForQuestion(to, questionId)` is only callable by `DeepThought`.

That prevents arbitrary third parties from minting fake question NFTs.

### Ownership

Ownership is standard ERC-721 behavior via OpenZeppelin.

### Metadata retrieval

When `tokenURI(tokenId)` is called:

- token owner is not needed
- question id is looked up
- question data is fetched from `DeepThought`
- metadata is generated live

This means metadata is not stored redundantly.

## Seed And Determinism

The protocol intentionally stores the seed once.

That solves a common mistake in NFT projects where:

- one random source determines rarity
- a different random source determines visual layout
- the two are no longer tied together

Here the same stored seed influences:

- answer rarity
- star positions
- some visual details
- metadata trait `Galaxy Seed`

This makes every NFT feel like a coherent artifact rather than a loose combination of unrelated values.

## Rendering Pipeline

### SVG rendering

`SVGRenderer` receives:

- `question`
- `answerType`
- `seed`

From those inputs it builds:

- theme color
- background gradient
- deterministic stars
- rare answer decorations
- structured text layout

### Metadata rendering

`MetadataRenderer` receives:

- `tokenId`
- `questionId`
- `question`
- `timestamp`
- `blockNumber`
- `answerType`
- `seed`

It converts that into:

- `name`
- `description`
- `attributes`
- `image`

Then the whole JSON object is Base64-encoded.

## Storage Design

### In `DeepThought`

Question records contain:

- `asker`
- `question`
- `timestamp`
- `blockNumber`
- `id`
- `seed`
- `answer`

### In `FortyTwoNFT`

NFT storage is intentionally small:

- `nextTokenId`
- `questionOfToken`
- `questionMinted`

This is a good design because the protocol avoids storing duplicated strings or duplicated answer metadata in multiple places.

## Why This Architecture Is Good

### Clear ownership of responsibilities

Each contract has a strong identity.

### Better testability

Renderers can be tested independently from payment logic.

### Lower cognitive load

A developer reading `DeepThought` does not need to parse full SVG logic at the same time.

### Better long-term extensibility

Future upgrades or V2 ideas can replace frontend or rendering strategies without rewriting the entire protocol concept.

## Known Tradeoffs

### More deployment steps

Four contracts are more operationally involved than one.

### More cross-contract reads

`tokenURI` pulls data across contracts, which is fine for view calls but means the architecture is more compositional than minimal.

### Not cryptographically secure randomness

This system is good for themed rarity and visual variety.

It is not designed for adversarial onchain gambling.

### `foreignObject` compatibility

The current SVG layout is visually stronger, but some NFT platforms may have inconsistent rendering support.

That is a UX tradeoff, not a protocol-level issue.
