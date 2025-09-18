// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract LockUSDT {
    address private usdtAddress;
    mapping (address => uint256) private pendingBalances;

    // Tell me the Deployed address of USDT
    constructor(address _usdt) {
        usdtAddress = _usdt;
    }

    function deposit(uint256 _amount) public {
        // First we check that the user has enough USDT

        // IERC20(usdtAddress) => the USDT contract
        // Here msg.sender => the user   => Means UniSwap
        // address(this) => the contract
        require(IERC20(usdtAddress).allowance(msg.sender, address(this)) >= _amount, "Not enough USDT");

        // Then we transfer the USDT to the contract
        IERC20(usdtAddress).transferFrom(msg.sender, address(this), _amount);

        // Also track that the particular user ....gave how much amount
        pendingBalances[msg.sender] += _amount;
    }

    function withdraw (uint _amount) public {
        // First we check that the user has enough USDT
        require(pendingBalances[msg.sender] >= _amount, "Not enough USDT");

        // Then we transfer the USDT to the user
        IERC20(usdtAddress).transfer(msg.sender, _amount);

        // Also track that the particular user ....gave how much amount
        pendingBalances[msg.sender] -= _amount;
    }
}