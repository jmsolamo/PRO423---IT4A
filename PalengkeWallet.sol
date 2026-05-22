 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// OpenZeppelin ReentrancyGuard import
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract PalengkeWallet is ReentrancyGuard {
    mapping(address => uint256) public balances;

    // Deposit ETH into contract
    receive() external payable {
        balances[msg.sender] += msg.value;
    }

    // Secure withdraw function
    function withdraw(uint256 amount) public nonReentrant {
        // CHECKS
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // EFFECTS (update state BEFORE external call)
        balances[msg.sender] -= amount;

        // INTERACTIONS (external call last)
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
    }
}