const hre = require("hardhat");
const fs = require("fs");

async function main() {
  const Cert = await hre.ethers.getContractFactory("CertLogger");
  const cert = await Cert.deploy();

  await cert.waitForDeployment(); // fix versi hardhat terbaru

  const contractAddress = cert.target; // gunakan .target, bukan .address
  console.log("Contract deployed to:", contractAddress);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
