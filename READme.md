![Solidity](https://img.shields.io/badge/Solidity-0.8.x-blue)
![Remix IDE](https://img.shields.io/badge/Built%20With-Remix-orange)
![License](https://img.shields.io/badge/License-MIT-green)

# Remix FundMe

A decentralized crowdfunding smart contract built using **Solidity** and deployed through **Remix IDE**. This project allows users to fund a contract with ETH while enforcing a minimum contribution amount based on real-time ETH/USD conversion rates using Chainlink Price Feeds.

## Overview

FundMe is a simple crowdfunding-style smart contract where:

* Anyone can send ETH to the contract.
* Contributions must meet a minimum USD value.
* All funders are recorded on-chain.
* Only the contract owner can withdraw the collected funds.
* ETH to USD conversion is handled through Chainlink Price Feeds.

This project demonstrates core Web3 concepts such as:

* Smart Contract Development
* Solidity Programming
* ETH Transfers
* Access Control
* Chainlink Oracles
* Contract Deployment using Remix IDE

---

## Features

### Minimum Funding Requirement

Users must contribute an amount of ETH equivalent to a predefined USD value.

### Chainlink Price Feed Integration

The contract uses Chainlink AggregatorV3Interface to fetch live ETH/USD prices.

### Owner Restricted Withdrawal

Only the contract owner can withdraw the accumulated funds.

### Funder Tracking

Every contributor's address is stored on-chain for record keeping.

### Secure Fund Management

Withdrawal functionality resets funder balances after funds are transferred.

---

## Tech Stack

| Technology | Purpose                    |
| ---------- | -------------------------- |
| Solidity   | Smart Contract Development |
| Remix IDE  | Development & Deployment   |
| Ethereum   | Blockchain Network         |
| Chainlink  | Price Feed Oracle          |
| MetaMask   | Wallet Interaction         |

---

## Smart Contract Structure

### FundMe.sol

Main crowdfunding contract responsible for:

* Receiving ETH
* Validating minimum contribution
* Tracking funders
* Managing withdrawals

### PriceConverter.sol

Library used to:

* Fetch ETH/USD price data
* Convert ETH values into USD equivalents

### AggregatorV3Interface.sol

Chainlink interface used for retrieving decentralized price feed data.

---

## How It Works

1. User connects MetaMask.
2. User sends ETH using the `fund()` function.
3. Contract checks if contribution meets the minimum USD requirement.
4. If valid:

   * ETH is accepted.
   * User address is stored.
   * Contribution amount is recorded.
5. Owner can call `withdraw()` to collect the funds.

---

## Project Structure

```text
Remix-FundMe/
│
├── FundMe.sol
├── PriceConverter.sol
├── AggregatorV3Interface.sol
├── README.md
└── .gitignore
```

---

## Deployment

### Prerequisites

* MetaMask Wallet
* Remix IDE
* Sepolia Testnet ETH

### Steps

1. Open Remix IDE.
2. Upload or paste the smart contract files.
3. Compile using Solidity Compiler.
4. Connect MetaMask through the Injected Provider.
5. Select the desired network (Sepolia recommended).
6. Deploy the contract.
7. Interact with the deployed contract from the Remix interface.

---

## Example Functions

### fund()

Allows users to contribute ETH.

```solidity
fund()
```

---

### getVersion()

Returns the version of the connected Chainlink Price Feed.

```solidity
getVersion()
```

---

### withdraw()

Allows only the contract owner to withdraw funds.

```solidity
withdraw()
```

---

## Learning Outcomes

Through this project I learned:

* Solidity fundamentals
* Smart contract deployment
* Working with ETH transactions
* Chainlink oracle integration
* Access control using modifiers
* Ethereum development workflow using Remix

---

## Future Improvements

* Frontend integration using React
* Hardhat/Foundry migration
* Event logging
* Gas optimizations
* Multi-owner support
* Funding history dashboard

---

## Author

**Nilay Anand**

GitHub: https://github.com/Nilay-Anand

---

## License

This project is licensed under the MIT License.
