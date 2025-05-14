// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {PoRSender} from "../src/PoRSender.sol";
import {PoRReceiver} from "../src/PoRReceiver.sol";

contract DeployPoRSender is Script {

    function run() public returns (PoRSender sepoliaPoRSender) {
        address SEPOLIA_ENDPOINT_V2 = vm.envAddress("SEPOLIA_ENDPOINT_V2");
        address owner = vm.envAddress("SIGNER");
        
        vm.startBroadcast();
        sepoliaPoRSender = new PoRSender(SEPOLIA_ENDPOINT_V2, owner);
        vm.stopBroadcast();
    }
}

contract DeployPoRReceiver is Script {

    function run() public returns (PoRReceiver baseSepoliaPoRReceiver) {
        address BASE_SEPOLIA_ENDPOINT_V2 = vm.envAddress("BASE_SEPOLIA_ENDPOINT_V2");
        address owner = vm.envAddress("SIGNER");
        
        vm.startBroadcast();
        baseSepoliaPoRReceiver = new PoRReceiver(BASE_SEPOLIA_ENDPOINT_V2, owner);
        vm.stopBroadcast();
    }
}