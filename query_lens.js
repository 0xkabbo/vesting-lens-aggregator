const hre = require("hardhat");

async function main() {
  const FACTORY_ADDR = "0x..."; // Your Factory Address
  
  const Lens = await hre.ethers.getContractFactory("VestingLens");
  const lens = await Lens.deploy();
  await lens.waitForDeployment();

  console.log("Querying global vesting state...");
  const [vaultStates, globalStats] = await lens.getGlobalState(FACTORY_ADDR);

  console.log(`Total Vaults Monitored: ${globalStats.totalVaults}`);
  console.log(`Total Claimable Tokens: ${hre.ethers.formatEther(globalStats.totalClaimableAcrossAll)}`);

  vaultStates.forEach((v, i) => {
    console.log(`Vault ${i}: ${v.vaultAddress} | Beneficiary: ${v.beneficiary} | Claimable: ${hre.ethers.formatEther(v.claimableNow)}`);
  });
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
