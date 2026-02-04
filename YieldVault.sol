// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title YieldVault
 * @dev A minimal implementation of an ERC-4626 vault that wraps an underlying ERC20.
 */
contract YieldVault is ERC4626 {
    
    /**
     * @param asset The underlying token address (e.g., USDC, DAI).
     * @param name Name of the Vault Share token.
     * @param symbol Symbol of the Vault Share token.
     */
    constructor(
        IERC20 asset,
        string memory name,
        string memory symbol
    ) ERC20(name, symbol) ERC4626(asset) {}

    /**
     * @dev Hook that is called after a deposit is made. 
     * This is where a real strategy would move funds to a lending protocol.
     */
    function afterDeposit(uint256 assets, uint256 shares) internal override {
        // Logic to move 'assets' to a yield-generating source goes here.
    }

    /**
     * @dev Hook that is called before a withdrawal is made.
     * This is where a real strategy would pull funds back from the lending protocol.
     */
    function beforeWithdraw(uint256 assets, uint256 shares) internal override {
        // Logic to withdraw 'assets' from a yield-generating source goes here.
    }
}
