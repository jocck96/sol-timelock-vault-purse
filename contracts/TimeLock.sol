// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimeLock {
    address payable public owner;
    uint256 public releaseTime;
    
    constructor(uint256 _releaseTime) payable {
        owner = payable(msg.sender);
        releaseTime = _releaseTime;
    }
    
    function withdraw() external {
        require(msg.sender == owner, "Unauthorized");
        require(block.timestamp >= releaseTime, "Funds locked");
        owner.transfer(address(this).balance);
    }
}
