import hre from "hardhat";
import { verifyContract } from "@nomicfoundation/hardhat-verify/verify";

const ARC_TESTNET_CHAIN_ID = 5042002;
const ARC_TESTNET_USDC = "0x3600000000000000000000000000000000000000";

async function main(): Promise<void> {
  const connection = await hre.network.connect();
  const { ethers, networkName } = connection;

  const [deployer] = await ethers.getSigners();
  const chainId = Number(hre.config.networks[networkName]?.chainId ?? 0);

  console.log("== Vestige Deployment ==");
  console.log(`Network: ${networkName}`);
  console.log(`Chain ID: ${chainId}`);
  console.log(`Deployer: ${deployer.address}`);
  if (chainId === ARC_TESTNET_CHAIN_ID) {
    console.log(`Primary Asset Profile: Arc|USDC`);
    console.log(`Circle-native USDC: ${ARC_TESTNET_USDC}`);
  }

  const vaultFactory = await ethers.getContractFactory("InheritanceVault", deployer);
  const vault = await vaultFactory.deploy();
  await vault.waitForDeployment();

  const deploymentTx = vault.deploymentTransaction();
  const deploymentReceipt = deploymentTx ? await deploymentTx.wait() : null;
  const vaultAddress = await vault.getAddress();

  console.log("");
  console.log("Deployment complete");
  console.log(`InheritanceVault: ${vaultAddress}`);
  if (deploymentTx) {
    console.log(`Tx Hash: ${deploymentTx.hash}`);
  }
  if (deploymentReceipt) {
    console.log(`Block Number: ${deploymentReceipt.blockNumber}`);
    console.log(`Gas Used: ${deploymentReceipt.gasUsed.toString()}`);
  }

  const shouldVerify =
    networkName !== "hardhat" &&
    networkName !== "localhost" &&
    networkName !== "arcTestnet" &&
    Boolean(process.env.ETHERSCAN_API_KEY);

  if (!shouldVerify) {
    console.log("");
    console.log("Verification skipped");
    if (networkName === "arcTestnet") {
      console.log("Reason: Arc Testnet explorer verification is not configured in this repository.");
    } else {
      console.log("Reason: local network or ETHERSCAN_API_KEY not configured.");
    }
    return;
  }

  console.log("");
  console.log("Starting explorer verification...");

  try {
    await verifyContract(
      {
      address: vaultAddress,
        constructorArgs: [],
      },
      hre,
    );

    console.log("Verification successful.");
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    if (message.toLowerCase().includes("already verified")) {
      console.log("Verification skipped: contract is already verified.");
      return;
    }

    console.error("Verification failed.");
    throw error;
  }
}

void main().catch((error: unknown) => {
  console.error("");
  console.error("Vestige deployment failed.");
  if (error instanceof Error) {
    console.error(error.message);
  } else {
    console.error(String(error));
  }
  process.exitCode = 1;
});
