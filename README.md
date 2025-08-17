# NFT Lottery Ticket

## Project Description

The NFT Lottery Ticket project is a decentralized lottery system built on the Stacks blockchain using Clarity smart contracts. Each lottery entry is represented as a unique Non-Fungible Token (NFT), creating a transparent and verifiable lottery experience. Players purchase lottery tickets by paying STX, and each ticket becomes an NFT that they own until a winner is drawn.

The system ensures fairness through blockchain-based randomization and provides full transparency as all lottery entries and results are recorded on-chain. Winners are drawn randomly from all purchased tickets, and the winning status is permanently recorded in the NFT metadata.

## Project Vision

Our vision is to revolutionize traditional lottery systems by leveraging blockchain technology to create:

- **Transparent Lotteries**: All lottery entries, drawings, and results are publicly verifiable on the blockchain
- **True Ownership**: Players own their lottery tickets as NFTs, which can be transferred or traded
- **Decentralized Gaming**: Eliminate the need for trusted intermediaries in lottery operations
- **Provable Fairness**: Use blockchain-based randomization to ensure fair winner selection
- **Digital Collectibles**: Transform lottery tickets into collectible digital assets with metadata

We aim to build a foundation for next-generation gaming and lottery platforms that are trustless, transparent, and community-driven.

## Future Scope

### Phase 1 - Enhanced Features
- **Multiple Lottery Rounds**: Support for sequential lottery games with automatic round management
- **Prize Pool Distribution**: Implement automatic STX distribution to winners
- **Ticket Trading**: Enable secondary market trading of lottery tickets before drawing
- **Batch Purchases**: Allow users to buy multiple tickets in a single transaction

### Phase 2 - Advanced Functionality
- **Multi-Prize Tiers**: Support for multiple winners (1st, 2nd, 3rd place) with different prize amounts
- **Scheduled Drawings**: Automatic winner drawing at predetermined block heights
- **Dynamic Pricing**: Ticket prices that adjust based on demand or prize pool size
- **Referral System**: Reward users for bringing new players to the lottery

### Phase 3 - Platform Expansion
- **Cross-Chain Integration**: Extend lottery system to other blockchain networks
- **DAO Governance**: Community voting on lottery parameters and rule changes
- **Mobile Application**: User-friendly mobile interface for purchasing and managing tickets
- **Analytics Dashboard**: Comprehensive statistics and historical data visualization

### Phase 4 - Ecosystem Development
- **White-Label Solutions**: Allow other projects to deploy their own lottery systems
- **Integration APIs**: Enable third-party applications to interact with the lottery system
- **Oracle Integration**: Use external randomness sources for enhanced security
- **Compliance Framework**: Implement regulatory compliance features for different jurisdictions

## Contract Address

**Testnet**: `ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM.nft-lottery-ticket`

**Mainnet**: *(To be deployed)*

---

### Key Functions

#### `purchase-ticket()`
- Allows users to buy lottery tickets by paying STX
- Mints an NFT representing the lottery entry
- Records ticket metadata including owner and purchase block

#### `draw-winner()`
- Owner-only function to randomly select a winning ticket
- Uses blockchain-based randomization for fair selection  
- Marks the winning ticket and ends the current lottery round

### Getting Started

1. **Purchase a Ticket**: Call `purchase-ticket()` with the required STX payment
2. **Check Your Tickets**: Use `get-ticket-info()` to view your ticket details
3. **Wait for Drawing**: Monitor `is-lottery-active()` to know when drawing occurs
4. **Check Results**: Use `is-winning-ticket()` to see if you won

### Technical Specifications

- **Blockchain**: Stacks
- **Language**: Clarity
- **Token Standard**: NFT (Non-Fungible Token)
- **Payment Method**: STX (Stacks Token)
- **Randomization**: Block height-based pseudo-randomness

## Contract Details
Contract address: ST2KHRX381P0YBGTWTW9P2Z468BZDHQNQ018TJKR2.lottery-smart-contract
![alt text](image.png)
---
