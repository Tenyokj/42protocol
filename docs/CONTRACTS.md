# Contracts

## Table Of Contents

1. [Overview](#overview)
2. [DeepThought](#deepthought)
3. [FortyTwoNFT](#fortytwonft)
4. [MetadataRenderer](#metadatarenderer)
5. [SVGRenderer](#svgrenderer)
6. [Mock And Harness Contracts](#mock-and-harness-contracts)
7. [Inter-Contract Relationships](#inter-contract-relationships)

## Overview

The protocol is composed of four production contracts and a few test-only helper contracts.

Production contracts:

- `DeepThought.sol`
- `FortyTwoNFT.sol`
- `MetadataRenderer.sol`
- `SVGRenderer.sol`

Test helpers:

- `contracts/mocks/MockSVGRenderer.sol`
- `contracts/mocks/DeepThoughtHarness.sol`

## DeepThought

### Role

`DeepThought` is the main protocol contract.

If someone asks “where does the actual protocol live?”, the answer is here.

### Responsibilities

- collects question payments
- manages free-question credits
- generates deterministic seeds
- maps seed to answer type
- stores canonical question records
- triggers NFT minting
- exposes read methods for frontends and NFT metadata
- allows owner withdrawals

### Main state

- `PRICE`
- `nextQuestionId`
- `owner`
- `nftContract`
- `svgRenderer`
- `initialized`
- `freeQuestions`
- `_questions`

### Question struct

Each question stores:

- `asker`
- `question`
- `timestamp`
- `blockNumber`
- `id`
- `seed`
- `answer`

### Errors

Custom errors are used to save gas and make failure modes clearer:

- `NotEnoughETH()`
- `OnlyOwner()`
- `AlreadyInitialized()`
- `ZeroAddress()`
- `UnknownAnswer()`
- `NoFundsAvailable()`
- `TransferFailed()`
- `SVGRendererNotSet()`

### Events

- `Asked`
- `Answered`
- `ContractsInitialized`
- `Withdraw`
- `FreeQuestionAwarded`
- `FreeQuestionUsed`

### Important functions

#### `setContracts(address nftContractAddress, address svgRendererAddress)`

One-time initialization method for linking:

- the NFT contract
- the SVG renderer contract

Once this is called successfully, those addresses are locked.

#### `ask(string memory q)`

Core user entrypoint.

Behavior:

1. checks free credit or payment
2. creates question id
3. derives seed
4. derives answer
5. stores full question record
6. emits events
7. awards free question if answer is `The Question`
8. mints NFT if contracts are initialized

#### `answerText(AnswerType answer)`

Maps enum values to display strings.

#### `previewSVG(uint256 id)`

Useful for frontends and debugging.

It allows retrieving the raw SVG for a stored question without needing to go through `tokenURI`.

#### `questionDetails(uint256 id)`

Returns the data needed by `FortyTwoNFT` and renderers.

### Notes

- `DeepThought` is intentionally not an ERC-721 contract
- `DeepThought` is the single source of truth for question data
- random seed is deterministic but not cryptographically secure

## FortyTwoNFT

### Role

`FortyTwoNFT` is the ownership layer of the protocol.

### Responsibilities

- manages ERC-721 ownership
- mints exactly one NFT per question
- maps token ids to question ids
- resolves `tokenURI`

### Main state

- `nextTokenId`
- `deepThought`
- `metadataRenderer`
- `questionOfToken`
- `questionMinted`

### Important behavior

Minting is restricted by `onlyDeepThought`.

That means:

- users cannot mint directly
- third parties cannot mint arbitrary NFTs
- every NFT is guaranteed to correspond to a protocol question

### Important functions

#### `mintForQuestion(address to, uint256 questionId)`

Called by `DeepThought` after a successful ask.

#### `tokenURI(uint256 tokenId)`

Reads question data from `DeepThought` and delegates formatting to `MetadataRenderer`.

### Design note

This contract intentionally does **not** duplicate question text or answer text in storage.

That keeps NFT ownership logic lightweight.

## MetadataRenderer

### Role

`MetadataRenderer` turns protocol data into ERC-721 metadata JSON.

### Responsibilities

- builds `name`
- builds `description`
- builds trait list
- Base64-encodes JSON
- embeds Base64-encoded SVG image
- maps answer type to rarity string
- escapes JSON-sensitive characters

### Output traits

The current metadata includes:

- `Question ID`
- `Answer`
- `Rarity`
- `Edition`
- `Block`
- `Timestamp`
- `Galaxy Seed`
- `Protocol`

### Important functions

#### `generateTokenURI(...)`

This is the main external entrypoint used by `FortyTwoNFT`.

#### `_rarityText(uint8 answerType)`

Maps answer types into human-readable rarity labels:

- `Common`
- `Uncommon`
- `Rare`
- `Epic`
- `Mythic`
- `Legendary`

#### `_escapeJSON(string memory value)`

Escapes characters that would break JSON string values.

## SVGRenderer

### Role

`SVGRenderer` is the visual engine for the NFTs.

### Responsibilities

- maps answer type to display text
- maps answer type to visual theme
- generates deterministic stars from seed
- renders rare answer decorations
- escapes XML-sensitive text
- outputs complete SVG string

### Visual branches

Different answer types affect the art:

- `42`
  default golden-accent deep space card
- `DON'T PANIC`
  calm badge and yellow warning styling
- `Bring a Towel`
  teal towel-like accent bars
- `Heart of Gold`
  gold route / ship-like motif
- `Infinite Improbability`
  chaotic circles and brighter color mix
- `The Question`
  oversized translucent question mark

### Important functions

#### `generateSVG(string memory question, uint8 answerType, uint256 seed)`

Main external rendering function.

#### `answerText(uint8 answerType)`

Public helper for answer display text.

### Design note

This contract is pure and stateless.

That is valuable because it keeps rendering deterministic and easy to test independently.

## Mock And Harness Contracts

### `MockSVGRenderer`

Used in tests to validate metadata escaping and formatting without depending on the real SVG output.

### `DeepThoughtHarness`

Used in tests to expose internal logic like `_generateAnswer(...)`.

This helps coverage and lets tests stay deterministic without distorting production contract design.

## Inter-Contract Relationships

### `DeepThought -> FortyTwoNFT`

`DeepThought` mints NFTs through `FortyTwoNFT`.

### `FortyTwoNFT -> DeepThought`

`FortyTwoNFT` reads question data from `DeepThought` when building `tokenURI`.

### `FortyTwoNFT -> MetadataRenderer`

`FortyTwoNFT` delegates metadata formatting.

### `MetadataRenderer -> SVGRenderer`

`MetadataRenderer` delegates image generation.

This creates a clean dependency chain:

```text
DeepThought -> FortyTwoNFT -> MetadataRenderer -> SVGRenderer
```

With `FortyTwoNFT` also reading back from `DeepThought` for metadata assembly.
