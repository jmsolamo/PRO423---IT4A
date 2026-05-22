// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TrafficLightManager {

    // Stores traffic light states per intersection
    mapping(string => string) public lightState;

    // Constructor sets default traffic light states
    constructor() {
        lightState["intersection1"] = "red";
        lightState["intersection2"] = "red";
    }

    // Change the traffic light state dynamically
    function changeLight(
        string memory intersection,
        string memory newState
    ) public {

        // Validate allowed traffic light states
        require(
            keccak256(abi.encodePacked(newState)) ==
            keccak256(abi.encodePacked("red")) ||

            keccak256(abi.encodePacked(newState)) ==
            keccak256(abi.encodePacked("yellow")) ||

            keccak256(abi.encodePacked(newState)) ==
            keccak256(abi.encodePacked("green")),

            "Invalid state! State must be 'red', 'yellow', or 'green'."
        );

        // Update traffic light state
        lightState[intersection] = newState;
    }

    // View current state of an intersection
    function getLightState(string memory intersection)
        public
        view
        returns (string memory)
    {
        return lightState[intersection];
    }
}