//SPDX-License-Identifier:MIT
pragma solidity ^0.6.10;

import {Script} from "forge-std/Script.sol";
import {TimeLock} from "../src/Underflow.sol";

contract DeployUnderFlow is Script {
    TimeLock public timeLock;

    function run() external {
        vm.startBroadcast();
        timeLock = new TimeLock();
        vm.stopBroadcast();
    }
}
