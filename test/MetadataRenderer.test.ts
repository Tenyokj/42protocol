import { expect } from "./setup.js";
import hre from "hardhat";

function decodeBase64Json(uri: string) {
    const encoded = uri.split(",")[1];
    return Buffer.from(encoded, "base64").toString("utf8");
}

describe("MetadataRenderer", function () {
    async function deployRealFixture() {
        const { ethers } = await hre.network.connect();
        const svgRenderer = await ethers.deployContract("SVGRenderer");
        await svgRenderer.waitForDeployment();

        const metadataRenderer = await ethers.deployContract("MetadataRenderer", [
            await svgRenderer.getAddress(),
        ]);
        await metadataRenderer.waitForDeployment();

        return { metadataRenderer };
    }

    async function deployMockFixture() {
        const { ethers } = await hre.network.connect();
        const mockRenderer = await ethers.deployContract("MockSVGRenderer");
        await mockRenderer.waitForDeployment();

        const metadataRenderer = await ethers.deployContract("MetadataRenderer", [
            await mockRenderer.getAddress(),
        ]);
        await metadataRenderer.waitForDeployment();

        return { metadataRenderer };
    }

    it("maps every answer type to the expected rarity", async function () {
        const { metadataRenderer } = await deployRealFixture();

        const expected = [
            "Common",
            "Uncommon",
            "Rare",
            "Epic",
            "Mythic",
            "Legendary",
        ];

        for (const [answerType, rarity] of expected.entries()) {
            const uri = await metadataRenderer.generateTokenURI(
                7,
                42,
                "Question",
                1_700_000_000,
                123456,
                answerType,
                987654321n
            );
            const json = decodeBase64Json(uri);
            expect(json).to.contain(`"trait_type":"Rarity","value":"${rarity}"`);
        }
    });

    it("includes edition, block, timestamp and seed traits", async function () {
        const { metadataRenderer } = await deployRealFixture();

        const uri = await metadataRenderer.generateTokenURI(
            12,
            99,
            "Question",
            1_700_000_123,
            777777,
            0,
            123456789n
        );
        const json = decodeBase64Json(uri);

        expect(json).to.contain('"trait_type":"Edition","value":"#12"');
        expect(json).to.contain('"trait_type":"Block","value":"777777"');
        expect(json).to.contain('"trait_type":"Timestamp","value":"1700000123"');
        expect(json).to.contain('"trait_type":"Galaxy Seed","value":"123456789"');
        expect(json).to.contain("data:image/svg+xml;base64,");
    });

    it("escapes quote and slash characters in JSON values", async function () {
        const { metadataRenderer } = await deployMockFixture();

        const uri = await metadataRenderer.generateTokenURI(
            1,
            2,
            "ignored",
            123,
            456,
            0,
            789
        );
        const json = decodeBase64Json(uri);

        expect(json).to.contain('Quote \\" and slash \\\\');
    });
});
