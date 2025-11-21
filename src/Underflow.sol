//SPDX-License-Identifier:MIT
pragma solidity ^0.6.10;

contract TimeLock {
    mapping(address => uint256) public balances;
    mapping(address => uint256) public lockTime;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
        lockTime[msg.sender] = block.timestamp + 1 weeks;
    }

    function increaseTimeLock(uint _secondsToIncrease) public {
        lockTime[msg.sender] += _secondsToIncrease;
    }

    function withdraw() public {
        require(balances[msg.sender] > 0, "insufficient balance");
        require(
            block.timestamp > lockTime[msg.sender],
            "lock time has not passed"
        );
        balances[msg.sender] = 0;
        (bool sent, ) = msg.sender.call{value: address(this).balance}("");
        require(sent, "sent failed");
    }
}
