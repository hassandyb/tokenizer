# Hassan42 Token - Technical Documentation

## Table of Contents

1. [Contract Overview](#contract-overview)
2. [Functions Reference](#functions-reference)
3. [Usage Guide](#usage-guide)
4. [Integration](#integration)

---

## Contract Overview

Hassan42 is an ERC-20 token with the following characteristics:

- **Name**: Hassan42
- **Symbol**: H42
- **Decimals**: 18 (1 token = 10^18 smallest units)
- **Initial Supply**: 1,000,000 H42
- **Burnable**: Yes (owner only)
- **Ownable**: Yes (ownership can be transferred or renounced)

### Contract Architecture

```solidity
Hassan42
├── ERC20 (OpenZeppelin)
│   ├── Standard token functions
│   └── Transfer/approval mechanisms
└── Ownable (OpenZeppelin)
    └── Access control
```

---

## Functions Reference

### Read Functions (Free - No Gas)

#### `name() → string`
Returns the token name.
```solidity
name() // Returns: "Hassan42"
```

#### `symbol() → string`
Returns the token symbol.
```solidity
symbol() // Returns: "H42"
```

#### `decimals() → uint8`
Returns decimal places (always 18).
```solidity
decimals() // Returns: 18
```

#### `totalSupply() → uint256`
Returns total tokens in circulation.
```solidity
totalSupply() // Returns: 1000000000000000000000000 (1M tokens)
```

#### `balanceOf(address account) → uint256`
Returns token balance of an address.
```solidity
balanceOf(0x123...) // Returns: account's balance
```

#### `allowance(address owner, address spender) → uint256`
Returns how much `spender` can spend from `owner`.
```solidity
allowance(0xOwner, 0xSpender) // Returns: approved amount
```

#### `myBalance() → uint256`
Helper function - returns caller's balance.
```solidity
myBalance() // Returns: your token balance
```

#### `owner() → address`
Returns contract owner address.
```solidity
owner() // Returns: 0x16a9...35500
```

---

### Write Functions (Cost Gas)

#### `transfer(address to, uint256 amount)`
Send tokens to another address.
```solidity
transfer(0xRecipient, 1000000000000000000000) // Send 1000 H42
```

**Requirements:**
- `to` cannot be zero address
- Sender must have sufficient balance

#### `approve(address spender, uint256 amount)`
Allow `spender` to use your tokens.
```solidity
approve(0xSpender, 5000000000000000000000) // Approve 5000 H42
```

**Use case:** Needed for DEXs, dApps to spend your tokens.

#### `transferFrom(address from, address to, uint256 amount)`
Spend tokens on behalf of `from` (if approved).
```solidity
transferFrom(0xOwner, 0xRecipient, 2000000000000000000000) // Spend 2000 H42
```

**Requirements:**
- Caller must have sufficient allowance
- `from` must have sufficient balance

#### `burn(uint256 amount)` - Owner Only
Destroy tokens permanently.
```solidity
burn(100000000000000000000000) // Burn 100,000 H42
```

**Requirements:**
- Only owner can call
- Owner must have sufficient balance

**Effects:**
- Reduces `totalSupply`
- Reduces owner's balance

#### `renounceOwnership()` - Owner Only
Give up ownership permanently.
```solidity
renounceOwnership() // Owner becomes 0x000...000
```

**⚠️ WARNING:** Irreversible! `burn()` will no longer work.

#### `transferOwnership(address newOwner)` - Owner Only
Transfer ownership to another address.
```solidity
transferOwnership(0xNewOwner) // New owner can now burn tokens
```

---

## Usage Guide

### For Token Holders

#### Add Token to MetaMask

1. Open MetaMask
2. Switch to Sepolia network
3. Click "Import tokens"
4. Paste contract address: `0x24470028B79e957cE2feaD03Fc3f953cAe7a1546`
5. Symbol (H42) and decimals (18) auto-fill
6. Click "Import"

#### Send Tokens

**Via MetaMask:**
1. Click H42 token
2. Click "Send"
3. Enter recipient address
4. Enter amount (e.g., 100)
5. Confirm transaction

**Via Remix:**
1. Connect MetaMask to Remix
2. Load contract at address
3. Use `transfer()` function
4. Enter recipient and amount (with 18 decimals)

#### Check Balance

**Via MetaMask:** View in token list

**Via Remix:** 
- Use `myBalance()` (your balance)
- Use `balanceOf(address)` (any address)

---

### For Contract Owner

#### Burn Tokens

1. Connect owner account to Remix
2. Load deployed contract
3. Use `burn()` function
4. Enter amount (in wei units: amount × 10^18)
5. Confirm transaction

**Example:** Burn 50,000 tokens
```
burn(50000000000000000000000)
```

#### View Ownership

```
owner() // Returns: current owner address
```

#### Transfer Ownership

```
transferOwnership(0xNewOwnerAddress)
```

#### Renounce Ownership (⚠️ Permanent!)

```
renounceOwnership() // Can never burn again!
```

---

## Integration

### For Developers

#### Connect with Web3.js

```javascript
const tokenAddress = "0x24470028B79e957cE2feaD03Fc3f953cAe7a1546";
const tokenABI = [...]; // Get from Etherscan

const contract = new web3.eth.Contract(tokenABI, tokenAddress);

// Read balance
const balance = await contract.methods.balanceOf(userAddress).call();

// Transfer tokens
await contract.methods.transfer(recipient, amount).send({ from: userAddress });
```

#### Connect with ethers.js

```javascript
const tokenAddress = "0x24470028B79e957cE2feaD03Fc3f953cAe7a1546";
const contract = new ethers.Contract(tokenAddress, tokenABI, signer);

// Read balance
const balance = await contract.balanceOf(userAddress);

// Transfer tokens
const tx = await contract.transfer(recipient, amount);
await tx.wait();
```

#### Important Numbers

```javascript
// Decimals: 18
const decimals = 18;

// Convert to token units
function toTokenAmount(humanReadable) {
    return ethers.utils.parseUnits(humanReadable.toString(), decimals);
}

// Convert from token units
function fromTokenAmount(contractAmount) {
    return ethers.utils.formatUnits(contractAmount, decimals);
}

// Example
toTokenAmount(100);    // "100000000000000000000"
fromTokenAmount("100000000000000000000"); // "100.0"
```

---

## Security Considerations

- ✅ Uses OpenZeppelin audited contracts
- ✅ Owner-only burn function prevents unauthorized supply changes
- ✅ Standard ERC-20 checks prevent common errors
- ✅ Zero address checks prevent token loss
- ⚠️ Renouncing ownership is permanent
- ⚠️ This is a testnet token (no real value)

---

## Support

- **Etherscan**: [View Contract](https://sepolia.etherscan.io/address/0x24470028B79e957cE2feaD03Fc3f953cAe7a1546)
- **OpenZeppelin Docs**: [docs.openzeppelin.com](https://docs.openzeppelin.com/)
- **Remix IDE**: [remix.ethereum.org](https://remix.ethereum.org/)
- **MetaMask**: [metamask.io](https://metamask.io/)

---

## Version History

- **v1.0** (December 2025): Initial deployment on Sepolia testnet

---

**Note**: This token is deployed on Sepolia testnet for educational purposes. It has no monetary value and should not be used in production without proper auditing.