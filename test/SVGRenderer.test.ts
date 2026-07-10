import { expect } from "./setup.js";
import hre from "hardhat";

describe("SVGRenderer", function () {
    async function deployFixture() {
        const { ethers } = await hre.network.connect();
        const renderer = await ethers.deployContract("SVGRenderer");
        await renderer.waitForDeployment();

        return { ethers, renderer };
    }

    it("returns display text for every supported answer type", async function () {
        const { renderer } = await deployFixture();

        expect(await renderer.answerText(0)).to.equal("42");
        expect(await renderer.answerText(1)).to.equal("DON'T PANIC");
        expect(await renderer.answerText(2)).to.equal("Bring a Towel");
        expect(await renderer.answerText(3)).to.equal("Heart of Gold");
        expect(await renderer.answerText(4)).to.equal("Infinite Improbability");
        expect(await renderer.answerText(5)).to.equal("The Question");
    });

    it("reverts on an unknown answer type", async function () {
        const { renderer } = await deployFixture();

        await expect(renderer.answerText(99)).to.be.revertedWith("Unknown answer");
    });

    it("renders the default FortyTwo card", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG("Life, Universe, Everything", 0, 123456n);
        expect(svg).to.contain(">42</text>");
        expect(svg).to.contain('fill="#F6C453"');
    });

    it("renders the DontPanic card with its calm badge", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG("Should I panic?", 1, 123456n);
        expect(svg).to.contain(">DON&apos;T PANIC</text>");
        expect(svg).to.contain(">CALM</text>");
        expect(svg).to.contain("#FFD700");
    });

    it("renders the BringATowel card with towel accents", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG("Need equipment?", 2, 123456n);
        expect(svg).to.contain(">Bring a Towel</text>");
        expect(svg).to.contain('width="116" height="28"');
        expect(svg).to.contain("#7FE7DC");
    });

    it("renders the HeartOfGold card with the ship trail", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG("Best ship?", 3, 123456n);
        expect(svg).to.contain(">Heart of Gold</text>");
        expect(svg).to.contain("<ellipse");
        expect(svg).to.contain('Q400 76 612 184');
    });

    it("renders the InfiniteImprobability card with chaotic circles", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG("How weird can it get?", 4, 123456n);
        expect(svg).to.contain(">Infinite Improbability</text>");
        expect(svg).to.contain("#FF4FD8");
        expect(svg).to.contain("#A066FF");
    });

    it("renders the TheQuestion card with the giant question mark", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG("What is the real question?", 5, 123456n);
        expect(svg).to.contain(">The Question</text>");
        expect(svg).to.contain('font-size="420"');
        expect(svg).to.contain(">?</text>");
        expect(svg).to.contain("#9BFFB0");
    });

    it("escapes XML-sensitive characters in user questions", async function () {
        const { renderer } = await deployFixture();

        const svg = await renderer.generateSVG(
            `Use <tag> & "quotes" and 'apostrophes' > ok`,
            0,
            999n
        );

        expect(svg).to.contain("&lt;tag&gt;");
        expect(svg).to.contain("&amp;");
        expect(svg).to.contain("&quot;quotes&quot;");
        expect(svg).to.contain("&apos;apostrophes&apos;");
        expect(svg).to.contain("&gt; ok");
    });
});
