// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract NFTWithRoyalties {

    // Original NFT creator
    address public creator;

    // Royalty percentage (e.g. 10 = 10%)
    uint256 public royaltyPercentage;

    // Current owner of the NFT
    address public currentOwner;

    // Events
    event NFTTransferred(
        address indexed from,
        address indexed to,
        uint256 salePrice
    );

    event RoyaltyPaid(
        address indexed creator,
        uint256 amount
    );

    // Constructor
    constructor(address _creator, uint256 _percentage) {

        require(_creator != address(0), "Invalid creator address");
        require(_percentage <= 100, "Invalid royalty percentage");

        creator = _creator;
        royaltyPercentage = _percentage;

        // Creator is the first owner
        currentOwner = _creator;
    }

    /**
     * @dev Transfer NFT ownership with royalty payment
     * @param buyer Address of the buyer
     * @param salePrice Price of the NFT sale in wei
     */
    function transferNFT(address buyer, uint256 salePrice)
        public
        payable
    {
        require(msg.sender == buyer, "Buyer must initiate purchase");
        require(buyer != address(0), "Invalid buyer address");
        require(msg.value == salePrice, "Incorrect payment amount");
        require(currentOwner != buyer, "Buyer already owns NFT");

        // Calculate royalty
        uint256 royalty = (salePrice * royaltyPercentage) / 100;

        // Remaining amount for seller
        uint256 sellerAmount = salePrice - royalty;

        // Store seller before ownership transfer
        address seller = currentOwner;

        // Transfer royalty to creator
        payable(creator).transfer(royalty);

        emit RoyaltyPaid(creator, royalty);

        // Transfer remaining payment to current owner/seller
        payable(seller).transfer(sellerAmount);

        // Transfer ownership
        currentOwner = buyer;

        emit NFTTransferred(seller, buyer, salePrice);
    }

    /**
     * @dev View current NFT owner
     */
    function getCurrentOwner() public view returns (address) {
        return currentOwner;
    }

    /**
     * @dev View royalty amount for a given sale price
     */
    function calculateRoyalty(uint256 salePrice)
        public
        view
        returns (uint256)
    {
        return (salePrice * royaltyPercentage) / 100;
    }
}