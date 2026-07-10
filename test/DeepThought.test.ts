import { expect } from "./setup.js";
import hre from "hardhat";
import { keccak256, AbiCoder, ZeroHash, parseEther } from "ethers";

describe("DeepThought", function () {
    async function deployFixture() {
        const { ethers, networkHelpers } = await hre.network.connect();
        const [owner, user, other] = await ethers.getSigners();

        const svgRenderer = await ethers.deployContract("SVGRenderer");
        await svgRenderer.waitForDeployment();

        const metadataRenderer = await ethers.deployContract(
            "MetadataRenderer",
            [await svgRenderer.getAddress()]
        );
        await metadataRenderer.waitForDeployment();

        const deepThought = await ethers.deployContract("DeepThought");
        await deepThought.waitForDeployment();

        const nft = await ethers.deployContract("FortyTwoNFT", [
            await deepThought.getAddress(),
            await metadataRenderer.getAddress(),
        ]);
        await nft.waitForDeployment();

        return {
            owner,
            user,
            other,
            deepThought,
            nft,
            svgRenderer,
            metadataRenderer,
            ethers,
            networkHelpers,
        };
    }

    async function initializeContracts(fixture: Awaited<ReturnType<typeof deployFixture>>) {
        await fixture.deepThought.setContracts(
            await fixture.nft.getAddress(),
            await fixture.svgRenderer.getAddress()
        );
    }

    function mappingSlot(address: string, slot: bigint): string {
        const coder = AbiCoder.defaultAbiCoder();
        return keccak256(coder.encode(["address", "uint256"], [address, slot]));
    }

    async function setFreeQuestions(
        fixture: Awaited<ReturnType<typeof deployFixture>>,
        userAddress: string,
        count: bigint
    ) {
        const deepThoughtAddress = await fixture.deepThought.getAddress();
        const storageSlot = mappingSlot(userAddress, 3n);
        const value = fixture.ethers.zeroPadValue(fixture.ethers.toBeHex(count), 32);

        await fixture.networkHelpers.setStorageAt(deepThoughtAddress, storageSlot, value);
    }

    describe("setContracts", function () {
        it("initializes NFT and renderer addresses once", async function () {
            const fixture = await deployFixture();

            await expect(
                fixture.deepThought.setContracts(
                    await fixture.nft.getAddress(),
                    await fixture.svgRenderer.getAddress()
                )
            )
                .to.emit(fixture.deepThought, "ContractsInitialized")
                .withArgs(await fixture.nft.getAddress(), await fixture.svgRenderer.getAddress());

            expect(await fixture.deepThought.nftContract()).to.equal(await fixture.nft.getAddress());
            expect(await fixture.deepThought.svgRenderer()).to.equal(await fixture.svgRenderer.getAddress());
            expect(await fixture.deepThought.initialized()).to.equal(true);
        });

        it("rejects non-owner initialization", async function () {
            const fixture = await deployFixture();

            await expect(
                fixture.deepThought
                    .connect(fixture.user)
                    .setContracts(await fixture.nft.getAddress(), await fixture.svgRenderer.getAddress())
            ).to.be.revertedWithCustomError(fixture.deepThought, "OnlyOwner");
        });

        it("rejects zero addresses", async function () {
            const fixture = await deployFixture();

            await expect(
                fixture.deepThought.setContracts(ZeroHash.slice(0, 42), await fixture.svgRenderer.getAddress())
            ).to.be.revertedWithCustomError(fixture.deepThought, "ZeroAddress");
        });

        it("cannot be called twice", async function () {
            const fixture = await deployFixture();
            await initializeContracts(fixture);

            await expect(
                fixture.deepThought.setContracts(
                    await fixture.nft.getAddress(),
                    await fixture.svgRenderer.getAddress()
                )
            ).to.be.revertedWithCustomError(fixture.deepThought, "AlreadyInitialized");
        });
    });

    describe("ask", function () {
        it("reverts when not enough ETH is sent and no free asks are available", async function () {
            const fixture = await deployFixture();

            await expect(
                fixture.deepThought.connect(fixture.user).ask("Should I panic?", {
                    value: parseEther("0.01"),
                })
            ).to.be.revertedWithCustomError(fixture.deepThought, "NotEnoughETH");
        });

        it("stores the question, generates an answer, collects ETH and mints an NFT", async function () {
            const fixture = await deployFixture();
            await initializeContracts(fixture);

            const question = "Should I buy Bitcoin?";

            await expect(
                fixture.deepThought.connect(fixture.user).ask(question, {
                    value: parseEther("0.042"),
                })
            )
                .to.emit(fixture.deepThought, "Asked")
                .withArgs(fixture.user.address, 0n);

            const [storedQuestion, timestamp, asker] = await fixture.deepThought.getQuestion(0);
            expect(storedQuestion).to.equal(question);
            expect(timestamp).to.be.gt(0n);
            expect(asker).to.equal(fixture.user.address);

            const answer = await fixture.deepThought.getAnswer(0);
            expect(answer.length).to.be.gt(0);

            const details = await fixture.deepThought.questionDetails(0);
            expect(details[3]).to.be.gte(0n);
            expect(details[4]).to.be.gte(0n);

            expect(await fixture.ethers.provider.getBalance(await fixture.deepThought.getAddress())).to.equal(
                parseEther("0.042")
            );

            expect(await fixture.nft.ownerOf(0)).to.equal(fixture.user.address);
            expect(await fixture.nft.questionOfToken(0)).to.equal(0n);
            expect(await fixture.nft.questionMinted(0)).to.equal(true);
        });

        it("uses a free question without charging ETH", async function () {
            const fixture = await deployFixture();
            await initializeContracts(fixture);

            await setFreeQuestions(fixture, fixture.user.address, 1n);

            await expect(
                fixture.deepThought.connect(fixture.user).ask("A free one?", { value: 0 })
            )
                .to.emit(fixture.deepThought, "FreeQuestionUsed")
                .withArgs(fixture.user.address, 0n);

            expect(await fixture.deepThought.freeQuestions(fixture.user.address)).to.equal(0n);
            expect(await fixture.ethers.provider.getBalance(await fixture.deepThought.getAddress())).to.equal(0n);
            expect(await fixture.nft.ownerOf(0)).to.equal(fixture.user.address);
        });

        it("allows asking without NFT initialization and does not mint", async function () {
            const fixture = await deployFixture();

            await fixture.deepThought.connect(fixture.user).ask("No NFT yet", {
                value: parseEther("0.042"),
            });

            expect(await fixture.deepThought.nextQuestionId()).to.equal(1n);
            await expect(fixture.nft.ownerOf(0)).to.be.rejected;
        });
    });

    describe("NFT metadata", function () {
        it("returns an on-chain tokenURI with expanded attributes", async function () {
            const fixture = await deployFixture();
            await initializeContracts(fixture);

            await fixture.deepThought.connect(fixture.user).ask("What is the answer?", {
                value: parseEther("0.042"),
            });

            const uri = await fixture.nft.tokenURI(0);
            expect(uri.startsWith("data:application/json;base64,")).to.equal(true);

            const encoded = uri.split(",")[1];
            const json = Buffer.from(encoded, "base64").toString("utf8");

            expect(json).to.contain('"name":"The Ultimate Answer #0"');
            expect(json).to.contain('"trait_type":"Question ID"');
            expect(json).to.contain('"trait_type":"Rarity"');
            expect(json).to.contain('"trait_type":"Block"');
            expect(json).to.contain('"trait_type":"Timestamp"');
            expect(json).to.contain('"trait_type":"Galaxy Seed"');
            expect(json).to.contain('"trait_type":"Protocol","value":"42 Protocol"');
            expect(json).to.contain("data:image/svg+xml;base64,");
        });

        it("renders preview SVG after initialization", async function () {
            const fixture = await deployFixture();
            await initializeContracts(fixture);

            await fixture.deepThought.connect(fixture.user).ask("Show me the stars", {
                value: parseEther("0.042"),
            });

            const svg = await fixture.deepThought.previewSVG(0);
            expect(svg).to.contain("<svg");
            expect(svg).to.contain("THE ULTIMATE ANSWER");
            expect(svg).to.contain("QUESTION");
        });

        it("reverts previewSVG when renderer is not configured", async function () {
            const fixture = await deployFixture();

            await fixture.deepThought.connect(fixture.user).ask("No renderer yet", {
                value: parseEther("0.042"),
            });

            await expect(fixture.deepThought.previewSVG(0)).to.be.revertedWithCustomError(
                fixture.deepThought,
                "SVGRendererNotSet"
            );
        });
    });

    describe("answerText and internal answer generation", function () {
        it("returns text for every answer variant", async function () {
            const fixture = await deployFixture();

            expect(await fixture.deepThought.answerText(0)).to.equal("42");
            expect(await fixture.deepThought.answerText(1)).to.equal("DON'T PANIC");
            expect(await fixture.deepThought.answerText(2)).to.equal("Bring a Towel");
            expect(await fixture.deepThought.answerText(3)).to.equal("Heart of Gold");
            expect(await fixture.deepThought.answerText(4)).to.equal("Infinite Improbability");
            expect(await fixture.deepThought.answerText(5)).to.equal("The Question");
        });

        it("panics if corrupted storage contains an invalid enum value", async function () {
            const fixture = await deployFixture();

            await fixture.deepThought.connect(fixture.user).ask("Corrupt me", {
                value: parseEther("0.042"),
            });

            const baseSlot = BigInt(
                keccak256(
                    AbiCoder.defaultAbiCoder().encode(["uint256", "uint256"], [0, 4])
                )
            );
            const answerSlot = `0x${(baseSlot + 6n).toString(16)}`;
            const value = fixture.ethers.zeroPadValue(fixture.ethers.toBeHex(99), 32);

            await fixture.networkHelpers.setStorageAt(
                await fixture.deepThought.getAddress(),
                answerSlot,
                value
            );

            await expect(fixture.deepThought.getAnswer(0)).to.be.rejectedWith(
                "panic code 0x21"
            );
        });

        it("maps seed modulo ranges to the correct answer enum", async function () {
            const { ethers } = await hre.network.connect();
            const harness = await ethers.deployContract("DeepThoughtHarness");
            await harness.waitForDeployment();

            expect(await harness.exposedGenerateAnswer(0)).to.equal(5n);
            expect(await harness.exposedGenerateAnswer(1)).to.equal(4n);
            expect(await harness.exposedGenerateAnswer(4)).to.equal(3n);
            expect(await harness.exposedGenerateAnswer(9)).to.equal(2n);
            expect(await harness.exposedGenerateAnswer(49)).to.equal(1n);
            expect(await harness.exposedGenerateAnswer(50)).to.equal(0n);
        });
    });

    describe("withdraw", function () {
        it("allows the owner to withdraw accumulated ETH", async function () {
            const fixture = await deployFixture();

            await fixture.deepThought.connect(fixture.user).ask("Fund the protocol", {
                value: parseEther("0.042"),
            });

            await expect(fixture.deepThought.withdraw())
                .to.emit(fixture.deepThought, "Withdraw")
                .withArgs(fixture.owner.address, parseEther("0.042"));

            expect(await fixture.ethers.provider.getBalance(await fixture.deepThought.getAddress())).to.equal(0n);
        });

        it("rejects non-owner withdraw attempts", async function () {
            const fixture = await deployFixture();

            await expect(
                fixture.deepThought.connect(fixture.user).withdraw()
            ).to.be.revertedWithCustomError(fixture.deepThought, "OnlyOwner");
        });

        it("rejects withdraw when balance is empty", async function () {
            const fixture = await deployFixture();

            await expect(fixture.deepThought.withdraw()).to.be.revertedWithCustomError(
                fixture.deepThought,
                "NoFundsAvailable"
            );
        });
    });
});
