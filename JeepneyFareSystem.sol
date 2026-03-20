// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract JeepneyFareSystem {

    // Track if a passenger has already paid
    mapping(address => bool) public hasPaid;

    // Base fare for jeepney ride
    uint256 public baseFare = 13;

    // Event to log payments
    event FarePaid(address passenger, uint256 amount);

    // PUBLIC FUNCTION
    // Calculates fare based on distance traveled
    function calculateFare(uint256 distance) public view returns (uint256) {
        return baseFare + (distance * 2);
    }

    // PAYABLE FUNCTION
    // Allows passengers to pay the fare
    function payFare(uint256 distance) public payable {

        uint256 requiredFare = calculateFare(distance);

        // Verify correct payment
        require(
            verifyFare(distance, msg.value),
            "Incorrect fare amount."
        );

        // Prevent double payment
        require(
            hasPaid[msg.sender] == false,
            "Passenger has already paid."
        );

        // Record payment
        hasPaid[msg.sender] = true;

        emit FarePaid(msg.sender, msg.value);
    }

    // VIEW FUNCTION
    // Check if a passenger has already paid
    function checkPaymentStatus(address passenger)
        public
        view
        returns (bool)
    {
        return hasPaid[passenger];
    }

    // PRIVATE FUNCTION
    // Verifies the correctness of the fare
    function verifyFare(
        uint256 distance,
        uint256 paidAmount
    ) private view returns (bool) {

        uint256 requiredFare = calculateFare(distance);

        return paidAmount == requiredFare;
    }
}