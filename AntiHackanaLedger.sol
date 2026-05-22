// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AntiHackanaLedger {
    // --- The Mapping (Digital File Cabinet) ---
    // Associates a wallet address (key) with a specific balance (value)
    mapping(address => uint256) public userBalances;

    function updateBalance(address _user, uint256 _newBalance) public {
        // This acts like assigning a value to a specific index in a dictionary
        userBalances[_user] = _newBalance; 
    }

    function getBalance(address _user) public view returns (uint256) {
        // If an address has never been used, this will return the default (0)
        return userBalances[_user];
    }
}
