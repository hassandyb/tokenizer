# Hassan42 (H42) Token Project

## Overview

Hassan42 is an ERC-20 token deployed on Ethereum's Sepolia testnet. This project demonstrates the implementation of a standard cryptocurrency token with owner-controlled supply management through a burn function.

## Project Structure

```
tokenizer/
├── README.md                 # This file
├── code/
│   └── Hassan42.sol         # Smart contract source code
├── deployment/
│   └── deployment.md        # Deployment guide and details
└── documentation/
    └── documentation.md     # Technical documentation
```

## Token Details

| Property | Value |
|----------|-------|
| **Name** | Hassan42 |
| **Symbol** | H42 |
| **Decimals** | 18 |
| **Initial Supply** | 1,000,000 H42 |
| **Network** | Sepolia Testnet |
| **Contract Address** | `0x24470028B79e957cE2feaD03Fc3f953cAe7a1546` |
| **Standard** | ERC-20 |

## Technology Stack Choices

### Why Ethereum?
- **Industry Standard**: Most widely adopted blockchain for smart contracts
- **Developer Ecosystem**: Largest community, extensive documentation, and tooling
- **ERC-20 Standard**: Universal token standard supported by all major wallets and exchanges
- **Security**: Battle-tested network with proven security track record

### Why Sepolia Testnet?
- **Official Ethereum Testnet**: Maintained by Ethereum Foundation
- **Realistic Testing**: Mimics mainnet behavior without real costs
- **Easy Access**: Multiple faucets available for test ETH
- **Wide Support**: Compatible with all major tools (MetaMask, Remix, Etherscan)

### Why Remix IDE?
- **Built by Ethereum Foundation**: Official development environment
- **Beginner-Friendly**: No installation required, browser-based
- **Integrated Tools**: Compiler, debugger, and deployment in one place
- **Educational**: Perfect for learning Solidity and smart contract development

### Why OpenZeppelin?
- **Security Audited**: Industry-standard, battle-tested contracts
- **Time Efficient**: Pre-built, secure implementations of token standards
- **Best Practices**: Follows Ethereum Improvement Proposals (EIPs)
- **Trusted**: Used by Coinbase, Compound, Uniswap, and thousands of projects

## Features

- ✅ ERC-20 compliant (compatible with all wallets/exchanges)
- ✅ Initial supply minted to deployer
- ✅ Owner-controlled burn function (reduce supply)
- ✅ 18 decimal precision (matches ETH standard)
- ✅ Built with OpenZeppelin secure contracts
- ✅ Fully tested on Sepolia testnet

## Quick Links

- **Contract on Etherscan**: [View on Sepolia Etherscan](https://sepolia.etherscan.io/address/0x24470028B79e957cE2feaD03Fc3f953cAe7a1546)
- **Deployment Guide**: [deployment/deployment.md](deployment/deployment.md)
- **Technical Docs**: [documentation/documentation.md](documentation/documentation.md)
- **OpenZeppelin**: [docs.openzeppelin.com](https://docs.openzeppelin.com/)

## Getting Started

1. **View Contract**: Visit Etherscan link above
2. **Add to MetaMask**: Use contract address and import token
3. **Read Deployment Guide**: See `deployment/deployment.md`
4. **Understand Code**: Check `documentation/documentation.md`

## Project Requirements Met

- ✅ Code in `code/` folder
- ✅ README.md with technology choices explained
- ✅ Deployment folder with contract address and network
- ✅ Documentation folder with usage instructions
- ✅ Contract deployed and verified on Sepolia

## License

MIT License - This project is open source.

## Author

Hassan - Blockchain Development Learning Project

---

**Note**: This token is deployed on Sepolia testnet for educational purposes only. It has no real monetary value.