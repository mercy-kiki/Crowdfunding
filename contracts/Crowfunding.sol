// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Crowdfunding {
    address public owner;
    uint public goal;
    uint public deadline;
    uint public raised;
    mapping(address => uint) public contributions;

    bool public goalReached;

    constructor(uint _goal, uint _durationInSeconds) {
        owner = msg.sender;
        goal = _goal;
        deadline = block.timestamp + _durationInSeconds;
        raised = 0;
        goalReached = false;
    }

    function contribute() public payable {
        require(block.timestamp < deadline, "Funding period over");
        require(msg.value > 0, "Must contribute some ETH");

        contributions[msg.sender] += msg.value;
        raised += msg.value;

        if (raised >= goal) {
            goalReached = true;
        }
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(goalReached, "Goal not reached");
        uint amount = address(this).balance;
        payable(owner).transfer(amount);
    }

    function refund() public {
        require(block.timestamp >= deadline, "Funding period not over");
        require(!goalReached, "Goal reached, cannot refund");
        uint amount = contributions[msg.sender];
        require(amount > 0, "No contribution to refund");

        contributions[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
    }
}
