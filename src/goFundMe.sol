// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract goFundMe {

    address public owner;
    uint256 public amount;
    address public latestFunder;
    address[] public Funders;
    mapping (address => uint256) public FundersToAmt;

    // funding me functions
    function fundMe() public payable { 
        // payable allows you to send money from an address to a contract
        owner = msg.sender;

        /* a measure to check that you send a particular amount up using require
           then a message to inform the funders */
        require(msg.value >= 0.2 ether, "You must send atleast .2 ether");
        amount = msg.value;

        // updating balance
        FundersToAmt[msg.sender] += msg.value;
        Funders.push(msg.sender);
        // updating the latest Funder
        latestFunder = msg.sender;
    }

    // withdrawing 
    function withdrawToMe(uint256 _amount) public {
        require(owner == msg.sender, "You didn't fund this contract");
        require(_amount < amount, "Insufficient Balance");

        // using call to handle our sending out ether function
        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        require(success == true, "Error, try again in 30 minutes");
    }

    // an array to get who has deposited into our project
    function getFunders() public view returns (address[] memory) {
        return Funders;
    }

    // see our balance so far
    function getAmountInAddress() public view returns(uint256) {
        return msg.sender.balance;
    }
}