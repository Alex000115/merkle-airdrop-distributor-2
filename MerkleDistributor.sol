// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/cryptography/MerkleProof.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title MerkleDistributor
 * @dev Distributes tokens to users who provide a valid Merkle proof.
 */
contract MerkleDistributor is Ownable {
    address public immutable token;
    bytes32 public immutable merkleRoot;

    // Mapping to track if an address has already claimed
    mapping(address => bool) public hasClaimed;

    event Claimed(address indexed account, uint256 amount);

    constructor(address _token, bytes32 _merkleRoot) Ownable(msg.sender) {
        token = _token;
        merkleRoot = _merkleRoot;
    }

    /**
     * @dev Claim tokens using a Merkle proof.
     * @param amount Amount of tokens allocated to the user.
     * @param merkleProof The cryptographic proof generated off-chain.
     */
    function claim(uint256 amount, bytes32[] calldata merkleProof) external {
        require(!hasClaimed[msg.sender], "Drop already claimed.");

        // Verify the leaf (node) in the Merkle Tree
        bytes32 leaf = keccak256(abi.encodePacked(msg.sender, amount));
        require(MerkleProof.verify(merkleProof, merkleRoot, leaf), "Invalid proof.");

        // Mark as claimed and transfer
        hasClaimed[msg.sender] = true;
        require(IERC20(token).transfer(msg.sender, amount), "Transfer failed.");

        emit Claimed(msg.sender, amount);
    }

    /**
     * @dev Allows owner to withdraw remaining tokens after the airdrop ends.
     */
    function emergencyWithdraw() external onlyOwner {
        uint256 balance = IERC20(token).balanceOf(address(this));
        IERC20(token).transfer(owner(), balance);
    }
}
