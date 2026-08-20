const { ethers } = require("hardhat");

(async () => {
    const [deployer] = await ethers.getSigners();
    const factory = await ethers.getContractFactory("Marketplace");
    
    const usersContract = await factory.deploy();
    await usersContract.waitForDeployment();

    console.log("Contract deployed to:", await usersContract.getAddress());

    console.log("\nWriting user data...");
    const tx = await usersContract.setUser("Tom", 24);
    await tx.wait();
    console.log("Data successfully saved!");

    console.log("\nReading user data...");
    const userData = await usersContract.getUser(deployer.address);
    
    console.log(`User Profile for ${deployer.address}:`);
    console.log(`- Name: ${userData.name}`);
    console.log(`- Age: ${userData.age.toString()}`);

   
    process.exit(0);
})().catch((error) => {
    console.error(error);
    process.exit(1);
});