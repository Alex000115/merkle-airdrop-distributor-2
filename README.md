# Merkle Airdrop Distributor

This repository provides an expert-level implementation of a Merkle Tree-based token distribution system. Instead of storing a massive list of eligible addresses on-chain (which is extremely expensive), this contract only stores a single 32-byte Merkle Root.

## Features
- **Ultra-Low Gas Costs:** The deployer only pays to set the root; users pay a small gas fee to claim their own tokens.
- **Cryptographic Security:** Uses OpenZeppelin's `MerkleProof` library to verify eligibility.
- **Double-Claim Protection:** Utilizes a mapping to ensure each address can only claim their allocation once.
- **Flat Structure:** All logic is contained in easy-to-read, root-level files.

## How to Deploy
1. Generate a Merkle Tree from your list of addresses and amounts off-chain (using JavaScript/Python).
2. Deploy this contract with the resulting `Merkle Root`.
3. Provide users with their specific `proof` (an array of bytes32) so they can call the `claim` function.

## License
MIT
