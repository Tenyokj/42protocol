import { ZeroAddress, parseEther } from "ethers";
import { expect, hre } from "./setup.js";

const DAY = 24 * 60 * 60;
const connectionPromise = hre.network.connect();

async function increaseTime(seconds: number) {
    const { networkHelpers } = await connectionPromise;
    await networkHelpers.time.increase(seconds);
    await networkHelpers.mine();
}

async function increaseTo(timestamp: bigint | number) {
    const { networkHelpers } = await connectionPromise;
    await networkHelpers.time.increaseTo(timestamp);
    await networkHelpers.mine();
}

async function latestTimestamp(): Promise<number> {
    const { ethers } = await connectionPromise;
    const block = await ethers.provider.getBlock("latest");
    return Number(block!.timestamp);
}

describe("InheritanceVault", function () {
    async function deployFixture() {
        const { ethers, networkHelpers } = await connectionPromise;
        const [deployer, owner, heir, newHeir, other, receiver, feeCollector] =
            await ethers.getSigners();

        const vaultFactory = await ethers.getContractFactory("InheritanceVault");
        const vault = await vaultFactory.deploy();
        await vault.waitForDeployment();

        const tokenFactory = await ethers.getContractFactory("MockERC20");
        const token = await tokenFactory.deploy("Mock Token", "MOCK");
        await token.waitForDeployment();

        const secondToken = await tokenFactory.deploy("Second Token", "TWO");
        await secondToken.waitForDeployment();

        const feeTokenFactory = await ethers.getContractFactory("FeeOnTransferToken");
        const feeToken = await feeTokenFactory.deploy(
            "Fee Token",
            "FEE",
            500,
            feeCollector.address,
        );
        await feeToken.waitForDeployment();

        const zeroReceivedToken = await feeTokenFactory.deploy(
            "Burn All Token",
            "ZERO",
            10_000,
            feeCollector.address,
        );
        await zeroReceivedToken.waitForDeployment();

        const rejectingHeirFactory = await ethers.getContractFactory("RejectingHeir");
        const rejectingHeir = await rejectingHeirFactory.deploy();
        await rejectingHeir.waitForDeployment();

        return {
            deployer,
            owner,
            heir,
            newHeir,
            other,
            receiver,
            feeCollector,
            vault,
            token,
            secondToken,
            feeToken,
            zeroReceivedToken,
            rejectingHeir,
            ethers,
            networkHelpers,
        };
    }

    describe("deployment and creation", function () {
        it("sets the deployer as owner and creates a vault with expected defaults", async function () {
            const { deployer, owner, heir, vault } = await deployFixture();
            const before = await latestTimestamp();

            await expect(vault.connect(owner).createVault(heir.address, DAY, DAY))
                .to.emit(vault, "VaultCreated")
                .withArgs(owner.address, heir.address, DAY, DAY);

            expect(await vault.owner()).to.equal(deployer.address);

            const [storedVault, state] = await vault.getVaultDetails(owner.address);
            expect(storedVault.owner).to.equal(owner.address);
            expect(storedVault.heir).to.equal(heir.address);
            expect(storedVault.inactivityPeriod).to.equal(DAY);
            expect(storedVault.gracePeriod).to.equal(DAY);
            expect(storedVault.exists).to.equal(true);
            expect(storedVault.claimed).to.equal(false);
            expect(Number(storedVault.lastCheckIn)).to.be.gte(before);
            expect(state).to.equal(0n);
            expect(await vault.getVaultState(owner.address)).to.equal(0n);
            expect(await vault.isClaimable(owner.address)).to.equal(false);
            expect(await vault.isInGracePeriod(owner.address)).to.equal(false);
            expect(await vault.gracePeriodStartsAt(owner.address)).to.equal(
                BigInt(storedVault.lastCheckIn) + BigInt(DAY),
            );
            expect(await vault.claimableAt(owner.address)).to.equal(
                BigInt(storedVault.lastCheckIn) + BigInt(2 * DAY),
            );
        });

        it("rejects invalid heirs, invalid periods, duplicates, and missing vault lookups", async function () {
            const { owner, heir, vault } = await deployFixture();

            await expect(
                vault.connect(owner).createVault(ZeroAddress, DAY, DAY),
            ).to.be.revertedWithCustomError(vault, "InvalidHeir");

            await expect(
                vault.connect(owner).createVault(owner.address, DAY, DAY),
            ).to.be.revertedWithCustomError(vault, "InvalidHeir");

            await expect(
                vault.connect(owner).createVault(heir.address, DAY - 1, DAY),
            ).to.be.revertedWithCustomError(vault, "InvalidPeriod");

            await expect(
                vault.connect(owner).createVault(heir.address, DAY, 366 * DAY),
            ).to.be.revertedWithCustomError(vault, "InvalidPeriod");

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await expect(
                vault.connect(owner).createVault(heir.address, DAY, DAY),
            ).to.be.revertedWithCustomError(vault, "VaultAlreadyExists");

            await expect(vault.getVaultState(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
            await expect(vault.claimableAt(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
            await expect(vault.getVaultDetails(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
            await expect(vault.isClaimable(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
            await expect(vault.isInGracePeriod(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
            await expect(vault.gracePeriodStartsAt(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
        });
    });

    describe("owner controls and state transitions", function () {
        it("updates heir and periods, then refreshes lastCheckIn", async function () {
            const { owner, heir, newHeir, vault } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await expect(vault.connect(owner).updateHeir(newHeir.address))
                .to.emit(vault, "HeirUpdated")
                .withArgs(owner.address, heir.address, newHeir.address);

            await expect(vault.connect(owner).updateInactivityPeriod(2 * DAY))
                .to.emit(vault, "InactivityPeriodUpdated")
                .withArgs(owner.address, DAY, 2 * DAY);

            await expect(vault.connect(owner).updateGracePeriod(3 * DAY))
                .to.emit(vault, "GracePeriodUpdated")
                .withArgs(owner.address, DAY, 3 * DAY);

            const before = (await vault.vaults(owner.address)).lastCheckIn;
            await increaseTime(DAY);

            await expect(vault.connect(owner).checkIn()).to.emit(vault, "CheckedIn");

            const after = (await vault.vaults(owner.address)).lastCheckIn;
            expect(after).to.be.gt(before);

            await expect(vault.connect(owner).updateHeir(ZeroAddress)).to.be.revertedWithCustomError(
                vault,
                "InvalidHeir",
            );
        });

        it("moves through Active, GracePeriod, Claimable, and Claimed states", async function () {
            const { owner, heir, receiver, vault } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await vault.connect(owner).depositETH({ value: parseEther("1") });

            expect(await vault.getVaultState(owner.address)).to.equal(0n);

            await increaseTo((await vault.gracePeriodStartsAt(owner.address)) + 1n);
            expect(await vault.getVaultState(owner.address)).to.equal(1n);
            expect(await vault.isInGracePeriod(owner.address)).to.equal(true);
            expect(await vault.isClaimable(owner.address)).to.equal(false);
            expect(await vault.timeUntilClaimable(owner.address)).to.be.gt(0n);

            await increaseTo((await vault.claimableAt(owner.address)) + 1n);
            expect(await vault.getVaultState(owner.address)).to.equal(2n);
            expect(await vault.timeUntilClaimable(owner.address)).to.equal(0n);
            expect(await vault.isClaimable(owner.address)).to.equal(true);

            await vault.connect(heir).claimETH(owner.address, receiver.address);
            expect(await vault.getVaultState(owner.address)).to.equal(3n);
        });

        it("freezes owner-side mutations once the vault becomes claimable", async function () {
            const { owner, heir, newHeir, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await token.mint(owner.address, 1000n);
            await token.connect(owner).approve(await vault.getAddress(), 1000n);

            await increaseTo((await vault.claimableAt(owner.address)) + 1n);

            await expect(vault.connect(owner).checkIn()).to.be.revertedWithCustomError(
                vault,
                "VaultClaimable",
            );
            await expect(vault.connect(owner).updateHeir(newHeir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultClaimable",
            );
            await expect(
                vault.connect(owner).updateInactivityPeriod(2 * DAY),
            ).to.be.revertedWithCustomError(vault, "VaultClaimable");
            await expect(vault.connect(owner).updateGracePeriod(2 * DAY)).to.be.revertedWithCustomError(
                vault,
                "VaultClaimable",
            );
            await expect(vault.connect(owner).depositETH({ value: 1n })).to.be.revertedWithCustomError(
                vault,
                "VaultClaimable",
            );
            await expect(
                vault.connect(owner).depositToken(await token.getAddress(), 1n),
            ).to.be.revertedWithCustomError(vault, "VaultClaimable");
            await expect(vault.connect(owner).withdrawETH(1n)).to.be.revertedWithCustomError(
                vault,
                "VaultClaimable",
            );
            await expect(
                vault.connect(owner).withdrawToken(await token.getAddress(), 1n),
            ).to.be.revertedWithCustomError(vault, "VaultClaimable");
        });
    });

    describe("ETH flows", function () {
        it("supports direct ETH deposit, receive(), third-party funding, and withdrawal", async function () {
            const { owner, heir, other, vault } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await expect(
                vault.connect(owner).depositETH({ value: parseEther("1") }),
            )
                .to.emit(vault, "EthDeposited")
                .withArgs(owner.address, parseEther("1"), parseEther("1"));

            await expect(
                owner.sendTransaction({
                    to: await vault.getAddress(),
                    value: parseEther("0.5"),
                }),
            )
                .to.emit(vault, "EthDeposited")
                .withArgs(
                    owner.address,
                    parseEther("0.5"),
                    parseEther("1.5"),
                );

            await expect(
                vault.connect(other).depositETHFor(owner.address, {
                    value: parseEther("0.25"),
                }),
            )
                .to.emit(vault, "EthDeposited")
                .withArgs(
                    owner.address,
                    parseEther("0.25"),
                    parseEther("1.75"),
                );

            expect(await vault.ethBalances(owner.address)).to.equal(parseEther("1.75"));

            await expect(vault.connect(owner).withdrawETH(parseEther("0.75")))
                .to.emit(vault, "EthWithdrawn")
                .withArgs(owner.address, parseEther("0.75"), parseEther("1"));

            expect(await vault.ethBalances(owner.address)).to.equal(parseEther("1"));
        });

        it("rejects invalid ETH flow edge cases", async function () {
            const { owner, heir, other, vault } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await expect(vault.connect(owner).depositETH()).to.be.revertedWithCustomError(
                vault,
                "ZeroAmount",
            );
            await expect(
                vault.connect(other).depositETHFor(owner.address),
            ).to.be.revertedWithCustomError(vault, "ZeroAmount");
            await expect(
                other.sendTransaction({ to: await vault.getAddress(), value: 1n }),
            ).to.be.revertedWithCustomError(vault, "VaultDoesNotExist");
            await expect(vault.connect(other).depositETHFor(other.address, { value: 1n }))
                .to.be.revertedWithCustomError(vault, "VaultDoesNotExist");
            await expect(vault.connect(owner).withdrawETH(0)).to.be.revertedWithCustomError(
                vault,
                "ZeroAmount",
            );
            await expect(vault.connect(owner).withdrawETH(1n)).to.be.revertedWithCustomError(
                vault,
                "InsufficientBalance",
            );
        });
    });

    describe("token flows", function () {
        it("tracks plain ERC20 deposits, avoids duplicate token entries, and withdraws balances", async function () {
            const { owner, heir, vault, token, secondToken } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await token.mint(owner.address, 1000n);
            await secondToken.mint(owner.address, 500n);

            await token.connect(owner).approve(await vault.getAddress(), 1000n);
            await secondToken.connect(owner).approve(await vault.getAddress(), 500n);

            await expect(vault.connect(owner).depositToken(await token.getAddress(), 400n))
                .to.emit(vault, "TokenDeposited")
                .withArgs(owner.address, await token.getAddress(), 400n, 400n, 400n);

            await vault.connect(owner).depositToken(await token.getAddress(), 50n);
            await vault.connect(owner).depositToken(await secondToken.getAddress(), 100n);

            expect(await vault.tokenBalances(owner.address, await token.getAddress())).to.equal(450n);
            expect(await vault.activeTokenCounts(owner.address)).to.equal(2n);

            const tracked = await vault.getTrackedTokens(owner.address);
            expect(tracked).to.deep.equal([await token.getAddress(), await secondToken.getAddress()]);

            await expect(vault.connect(owner).withdrawToken(await token.getAddress(), 450n))
                .to.emit(vault, "TokenWithdrawn")
                .withArgs(owner.address, await token.getAddress(), 450n, 0n);

            expect(await vault.activeTokenCounts(owner.address)).to.equal(1n);
            expect(await vault.tokenBalances(owner.address, await token.getAddress())).to.equal(0n);
        });

        it("credits fee-on-transfer deposits by actual received amount and rejects zero-received deposits", async function () {
            const { owner, heir, feeCollector, vault, feeToken, zeroReceivedToken } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await feeToken.mint(owner.address, 1000n);
            await feeToken.connect(owner).approve(await vault.getAddress(), 1000n);

            await expect(vault.connect(owner).depositToken(await feeToken.getAddress(), 1000n))
                .to.emit(vault, "TokenDeposited")
                .withArgs(owner.address, await feeToken.getAddress(), 1000n, 950n, 950n);

            expect(await vault.tokenBalances(owner.address, await feeToken.getAddress())).to.equal(950n);
            expect(await feeToken.balanceOf(await vault.getAddress())).to.equal(950n);
            expect(await feeToken.balanceOf(feeCollector.address)).to.equal(50n);

            await zeroReceivedToken.mint(owner.address, 1000n);
            await zeroReceivedToken.connect(owner).approve(await vault.getAddress(), 1000n);

            await expect(
                vault.connect(owner).depositToken(await zeroReceivedToken.getAddress(), 1000n),
            ).to.be.revertedWithCustomError(vault, "ZeroReceivedAmount");
        });

        it("rejects invalid token withdrawal parameters", async function () {
            const { owner, heir, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await expect(
                vault.connect(owner).depositToken(ZeroAddress, 1n),
            ).to.be.revertedWithCustomError(vault, "InvalidToken");

            await expect(
                vault.connect(owner).withdrawToken(ZeroAddress, 1n),
            ).to.be.revertedWithCustomError(vault, "InvalidToken");

            await expect(
                vault.connect(owner).withdrawToken(await token.getAddress(), 0n),
            ).to.be.revertedWithCustomError(vault, "ZeroAmount");

            await expect(
                vault.connect(owner).withdrawToken(await token.getAddress(), 1n),
            ).to.be.revertedWithCustomError(vault, "InsufficientBalance");

            await expect(
                vault.connect(owner).depositToken(await token.getAddress(), 0n),
            ).to.be.revertedWithCustomError(vault, "ZeroAmount");
        });
    });

    describe("inheritance claims", function () {
        it("activates inheritance, transfers ETH, and claims tokens granularly", async function () {
            const { owner, heir, receiver, vault, token, secondToken } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await vault.connect(owner).depositETH({ value: parseEther("2") });

            await token.mint(owner.address, 1000n);
            await secondToken.mint(owner.address, 2000n);
            await token.connect(owner).approve(await vault.getAddress(), 1000n);
            await secondToken.connect(owner).approve(await vault.getAddress(), 2000n);
            await vault.connect(owner).depositToken(await token.getAddress(), 1000n);
            await vault.connect(owner).depositToken(await secondToken.getAddress(), 2000n);

            await increaseTo((await vault.claimableAt(owner.address)) + 1n);

            await expect(vault.connect(heir).claimInheritance(owner.address)).to.emit(
                vault,
                "InheritanceActivated",
            );

            expect(await vault.ethBalances(owner.address)).to.equal(0n);
            expect(await vault.getVaultState(owner.address)).to.equal(3n);

            await expect(
                vault.connect(heir).claimToken(owner.address, await token.getAddress(), receiver.address),
            )
                .to.emit(vault, "InheritanceTokenClaimed")
                .withArgs(owner.address, heir.address, await token.getAddress(), receiver.address, 1000n);

            await vault.connect(heir).claimToken(owner.address, await secondToken.getAddress(), heir.address);

            expect(await vault.activeTokenCounts(owner.address)).to.equal(0n);
            expect(await vault.tokenBalances(owner.address, await token.getAddress())).to.equal(0n);
            expect(await token.balanceOf(receiver.address)).to.equal(1000n);
        });

        it("lets token-only vaults activate through claimToken and supports explicit ETH receivers", async function () {
            const { owner, heir, receiver, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await token.mint(owner.address, 777n);
            await token.connect(owner).approve(await vault.getAddress(), 777n);
            await vault.connect(owner).depositToken(await token.getAddress(), 777n);

            await increaseTo((await vault.claimableAt(owner.address)) + 1n);

            await vault.connect(heir).claimToken(owner.address, await token.getAddress(), receiver.address);
            expect(await vault.getVaultState(owner.address)).to.equal(3n);
            expect(await token.balanceOf(receiver.address)).to.equal(777n);
        });

        it("rejects unauthorized or premature claims and validates claim parameters", async function () {
            const { owner, heir, other, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await vault.connect(owner).depositETH({ value: 1n });
            await token.mint(owner.address, 10n);
            await token.connect(owner).approve(await vault.getAddress(), 10n);
            await vault.connect(owner).depositToken(await token.getAddress(), 10n);

            await expect(vault.connect(other).claimInheritance(owner.address)).to.be.revertedWithCustomError(
                vault,
                "Unauthorized",
            );

            await expect(vault.connect(heir).claimInheritance(owner.address)).to.be.revertedWithCustomError(
                vault,
                "VaultNotClaimable",
            );

            await increaseTo((await vault.claimableAt(owner.address)) + 1n);

            await expect(
                vault.connect(heir).claimETH(owner.address, ZeroAddress),
            ).to.be.revertedWithCustomError(vault, "InvalidReceiver");

            await expect(
                vault.connect(heir).claimToken(owner.address, ZeroAddress, heir.address),
            ).to.be.revertedWithCustomError(vault, "InvalidToken");

            await expect(
                vault.connect(heir).claimToken(owner.address, await token.getAddress(), ZeroAddress),
            ).to.be.revertedWithCustomError(vault, "InvalidReceiver");
        });

        it("supports alternate receivers when the heir contract rejects direct ETH transfers", async function () {
            const { owner, receiver, vault, rejectingHeir } = await deployFixture();

            await vault
                .connect(owner)
                .createVault(await rejectingHeir.getAddress(), DAY, DAY);
            await vault.connect(owner).depositETH({ value: parseEther("1") });
            await increaseTo((await vault.claimableAt(owner.address)) + 1n);

            await expect(
                rejectingHeir.claimInheritance(await vault.getAddress(), owner.address),
            ).to.be.revertedWithCustomError(vault, "EthTransferFailed");

            expect(await vault.getVaultState(owner.address)).to.equal(2n);
            expect(await vault.ethBalances(owner.address)).to.equal(parseEther("1"));

            await rejectingHeir.claimETHTo(await vault.getAddress(), owner.address, receiver.address);

            expect(await vault.ethBalances(owner.address)).to.equal(0n);
            expect(await vault.getVaultState(owner.address)).to.equal(3n);
        });

        it("rejects empty follow-up claims after balances have already been drained", async function () {
            const { owner, heir, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await vault.connect(owner).depositETH({ value: 5n });
            await token.mint(owner.address, 9n);
            await token.connect(owner).approve(await vault.getAddress(), 9n);
            await vault.connect(owner).depositToken(await token.getAddress(), 9n);
            await increaseTo((await vault.claimableAt(owner.address)) + 1n);

            await vault.connect(heir).claimInheritance(owner.address);
            await vault.connect(heir).claimToken(owner.address, await token.getAddress(), heir.address);

            await expect(vault.connect(heir).claimInheritance(owner.address)).to.be.revertedWithCustomError(
                vault,
                "InsufficientBalance",
            );
            await expect(
                vault.connect(heir).claimETH(owner.address, heir.address),
            ).to.be.revertedWithCustomError(vault, "InsufficientBalance");
            await expect(
                vault.connect(heir).claimToken(owner.address, await token.getAddress(), heir.address),
            ).to.be.revertedWithCustomError(vault, "InsufficientBalance");
            await expect(vault.connect(owner).checkIn()).to.be.revertedWithCustomError(
                vault,
                "VaultAlreadyClaimed",
            );
            await expect(vault.connect(owner).updateHeir(heir.address)).to.be.revertedWithCustomError(
                vault,
                "VaultAlreadyClaimed",
            );
        });
    });

    describe("pause and cleanup", function () {
        it("allows only the contract owner to pause and unpause", async function () {
            const { owner, heir, other, vault } = await deployFixture();

            await expect(vault.connect(other).pause()).to.be.revertedWithCustomError(
                vault,
                "OwnableUnauthorizedAccount",
            );

            await vault.pause();

            await expect(vault.connect(owner).createVault(heir.address, DAY, DAY))
                .to.be.revertedWithCustomError(vault, "EnforcedPause");

            await vault.unpause();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            expect(await vault.getVaultState(owner.address)).to.equal(0n);
        });

        it("disables empty owner vaults, rejects non-empty cleanup, and resets token tracking after recreation", async function () {
            const { owner, heir, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await token.mint(owner.address, 100n);
            await token.connect(owner).approve(await vault.getAddress(), 100n);
            await vault.connect(owner).depositToken(await token.getAddress(), 100n);

            await expect(vault.connect(owner)["disableVault()"]()).to.be.revertedWithCustomError(
                vault,
                "AssetBalanceNotZero",
            );

            await vault.connect(owner).withdrawToken(await token.getAddress(), 100n);

            await expect(vault.connect(owner)["disableVault()"]())
                .to.emit(vault, "VaultDisabled")
                .withArgs(owner.address, owner.address);

            await expect(vault.getVaultState(owner.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );

            await vault.connect(owner).createVault(heir.address, DAY, DAY);
            await token.connect(owner).approve(await vault.getAddress(), 100n);
            await vault.connect(owner).depositToken(await token.getAddress(), 10n);

            const tracked = await vault.getTrackedTokens(owner.address);
            expect(tracked).to.deep.equal([await token.getAddress()]);
        });

        it("allows heir cleanup only after inheritance activation and rejects unauthorized cleanup", async function () {
            const { owner, heir, other, vault, token } = await deployFixture();

            await vault.connect(owner).createVault(heir.address, DAY, DAY);

            await expect(
                vault.connect(other)["disableVault(address)"](owner.address),
            ).to.be.revertedWithCustomError(vault, "Unauthorized");

            await expect(
                vault.connect(heir)["disableVault(address)"](owner.address),
            ).to.be.revertedWithCustomError(vault, "Unauthorized");

            await token.mint(owner.address, 50n);
            await token.connect(owner).approve(await vault.getAddress(), 50n);
            await vault.connect(owner).depositToken(await token.getAddress(), 50n);
            await increaseTo((await vault.claimableAt(owner.address)) + 1n);
            await vault.connect(heir).claimToken(owner.address, await token.getAddress(), heir.address);

            await expect(vault.connect(heir)["disableVault(address)"](owner.address))
                .to.emit(vault, "VaultDisabled")
                .withArgs(owner.address, heir.address);
        });

        it("covers missing-vault claim and cleanup lookups plus rejecting heir fallback", async function () {
            const { heir, other, vault, rejectingHeir } = await deployFixture();

            await expect(vault.connect(heir).claimInheritance(other.address)).to.be.revertedWithCustomError(
                vault,
                "VaultDoesNotExist",
            );
            await expect(
                vault.connect(heir)["disableVault(address)"](other.address),
            ).to.be.revertedWithCustomError(vault, "VaultDoesNotExist");
            await expect(
                other.sendTransaction({ to: await rejectingHeir.getAddress(), value: 1n }),
            ).to.be.revertedWith("reject-eth");
        });
    });
});
