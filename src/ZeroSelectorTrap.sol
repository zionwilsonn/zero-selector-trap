// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

contract ZeroSelectorTrap is ITrap {
    
    constructor() {}
    
    function collect() external view returns (bytes memory) {
        return abi.encode("Zero Selector Trap Data", block.timestamp, address(this));
    }
    
    function shouldRespond(bytes[] calldata data) external pure returns (bool, bytes memory) {
        bytes memory collectData = abi.encode("Zero Selector Trap Data", 0, address(0));
        
        for (uint256 i = 0; i < data.length; i++) {
            if (data[i].length >= 4) {
                bytes4 selector = bytes4(data[i]);
                
                if (selector == 0x00000000) {
                    return (true, abi.encode("ZERO_SELECTOR_DETECTED", data[i], collectData));
                }
            }
        }
        
        return (false, abi.encode("NO_TRAP", collectData));
    }
}