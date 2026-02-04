# Minimal ERC-4626 Vault

The **ERC-4626** standard is a set of rules for yield-bearing vaults. This repository provides a clean, secure, and gas-efficient implementation of the standard, designed to simplify the integration of lending markets and yield aggregators.



## Features
* **Standardized Yield**: Fully compliant with the ERC-4626 specification.
* **Asset/Share Logic**: Automatic calculation of exchange rates between underlying assets and vault shares.
* **Security**: Built using OpenZeppelin's audited base contracts.

## Core Functions
- `deposit(uint256 assets, address receiver)`: Deposit underlying tokens and receive shares.
- `withdraw(uint256 assets, address receiver, address owner)`: Burn shares to retrieve underlying assets.
- `redeem(uint256 shares, address receiver, address owner)`: Burn specific shares to retrieve assets.

## License
MIT
