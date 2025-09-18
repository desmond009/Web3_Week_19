// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract LockUSDT is ERC20 {
    constructor() ERC20("LockUSDT", "LUSDT") {

    }

    function deposit(uint256 _amount) public {

    }

    function withdraw (uint _amount) public {
        
    }
}