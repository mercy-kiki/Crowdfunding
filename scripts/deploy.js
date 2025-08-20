const hre = require("hardhat");

async function main() {
  console.log("Deploying Crowdfunding contract...");

  // Get the contract factory
  const Crowdfunding = await hre.ethers.getContractFactory("Crowdfunding");

  // Set parameters for deployment
  const goal = hre.ethers.parseEther("5"); // Goal: 5 ETH
  const duration = 7 * 24 * 60 * 60; // 7 days in seconds

  // Deploy the contract
  const crowdfunding = await Crowdfunding.deploy(goal, duration);

  // Wait for deployment to finish
  await crowdfunding.waitForDeployment();

  console.log(`Crowdfunding deployed to: ${crowdfunding.target}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
