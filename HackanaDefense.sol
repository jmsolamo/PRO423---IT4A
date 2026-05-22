// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HackanaDefense {
    uint256 public criticalData;
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function updateCriticalData(uint256 _newData) public {
        criticalData = _newData;
        
        // Invariant: criticalData is a uint256, so it can never be less than 0.
        // If this fails, it implies a fundamental failure in the EVM or contract logic.
        assert(criticalData >= 0);
    }

    function restrictedUpdate(uint256 _newData) public {
        // Explicitly check for unauthorized access
        if (msg.sender != owner) {
            revert("Access denied: Only the owner can update critical data.");
        }
        
        criticalData = _newData;
    }
}
