// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);

    uint256 public value;

    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    function transfer(address to, uint256 amount) external {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, amount);
        emit LogMessage("Transfer executed", block.timestamp);
    }

    function setValue(uint256 newValue) external {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
        emit LogMessage("Value updated", block.timestamp);
    }
}