// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PalengkeLedger {

    // VARIABLES
    string public vendorName;
    uint256 public totalSales;
    bool public transactionStatus;

    // Mapping to track vendor sales by wallet address
    mapping(address => uint256) public vendorSales;

    // Event to log every sale
    event SaleRecorded(address vendor, string vendorName, uint256 amount);

    // FUNCTION: Record a vendor sale
    function recordSale(
        address _vendor,
        string memory _vendorName,
        uint256 _saleAmount
    ) public {

        // Update vendor name
        vendorName = _vendorName;

        // Add sale to total sales
        totalSales += _saleAmount;

        // Update vendor sales in mapping
        vendorSales[_vendor] += _saleAmount;

        // Mark transaction as successful
        transactionStatus = true;

        // Emit event for transparency
        emit SaleRecorded(_vendor, _vendorName, _saleAmount);
    }

    // VIEW FUNCTION: Check if last transaction was successful
    function isTransactionSuccessful() public view returns (bool) {
        return transactionStatus;
    }
}