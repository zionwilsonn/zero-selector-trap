// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ResponseTrap {
    address private owner;
    
    constructor() {
        owner = msg.sender;
    }
    
    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }
    
    function handleResponse(bool isTrap, bytes memory responseData) external onlyOwner returns (bool, string memory) {
        if (isTrap) {
            if (responseData.length > 0) {
                return (true, "TRAP_FOUND_WITH_DATA");
            }
        } else {
            if (responseData.length > 0) {
                return (false, "CLEAR_WITH_DATA");
            }
        }
        
        return (isTrap, isTrap ? "TRAP_FOUND" : "CLEAR");
    }
}