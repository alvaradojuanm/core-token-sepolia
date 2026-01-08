// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {CoreToken} from "../src/CoreToken.sol";

contract DeployScript is Script {
    function run() external returns (CoreToken) {
        vm.startBroadcast();
        CoreToken token = new CoreToken();
        vm.stopBroadcast();
        return token;
    }
}
