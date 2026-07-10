import hre from "hardhat";

async function main() {
  const connection = await hre.network.connect();
  const { ethers } = connection;

  const [deployer] = await ethers.getSigners();

  console.log(`Deploying with: ${deployer.address}`);
  console.log(`Network: ${connection.networkName}`);

  const svgRenderer = await ethers.deployContract("SVGRenderer");
  await svgRenderer.waitForDeployment();
  const svgRendererAddress = await svgRenderer.getAddress();
  console.log(`SVGRenderer deployed: ${svgRendererAddress}`);

  const metadataRenderer = await ethers.deployContract("MetadataRenderer", [
    svgRendererAddress,
  ]);
  await metadataRenderer.waitForDeployment();
  const metadataRendererAddress = await metadataRenderer.getAddress();
  console.log(`MetadataRenderer deployed: ${metadataRendererAddress}`);

  const deepThought = await ethers.deployContract("DeepThought");
  await deepThought.waitForDeployment();
  const deepThoughtAddress = await deepThought.getAddress();
  console.log(`DeepThought deployed: ${deepThoughtAddress}`);

  const fortyTwoNFT = await ethers.deployContract("FortyTwoNFT", [
    deepThoughtAddress,
    metadataRendererAddress,
  ]);
  await fortyTwoNFT.waitForDeployment();
  const fortyTwoNFTAddress = await fortyTwoNFT.getAddress();
  console.log(`FortyTwoNFT deployed: ${fortyTwoNFTAddress}`);

  const initializeTx = await deepThought.setContracts(
    fortyTwoNFTAddress,
    svgRendererAddress
  );
  await initializeTx.wait();
  console.log("DeepThought initialized with linked contracts.");

  console.log("");
  console.log("Deployment summary:");
  console.log(`SVGRenderer:      ${svgRendererAddress}`);
  console.log(`MetadataRenderer: ${metadataRendererAddress}`);
  console.log(`DeepThought:      ${deepThoughtAddress}`);
  console.log(`FortyTwoNFT:      ${fortyTwoNFTAddress}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
