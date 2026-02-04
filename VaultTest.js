const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("YieldVault", function () {
  it("Should mint shares upon deposit", async function () {
    const [owner] = await ethers.getSigners();

    // Deploy Mock Token
    const Token = await ethers.getContractFactory("ERC20Mock"); // Assuming a mock exists
    const token = await Token.deploy("Mock", "MCK", owner.address, ethers.utils.parseEther("1000"));

    // Deploy Vault
    const Vault = await ethers.getContractFactory("YieldVault");
    const vault = await Vault.deploy(token.address, "Vault Share", "vMCK");

    const depositAmount = ethers.utils.parseEther("100");
    await token.approve(vault.address, depositAmount);
    await vault.deposit(depositAmount, owner.address);

    expect(await vault.balanceOf(owner.address)).to.equal(depositAmount);
    expect(await vault.totalAssets()).to.equal(depositAmount);
  });
});
