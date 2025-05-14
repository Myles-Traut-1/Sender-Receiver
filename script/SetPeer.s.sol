// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {PoRSender} from "../src/PoRSender.sol";

contract SetPeerSepolia is Script {
    uint32 public constant BASE_SEPOLIA_EID = 40245;

    address public constant SEPOLIA_POR_SENDER_ADDR = 0x169420c6dc5d409654f711fE324b820164C228B9;
    address public constant BASE_POR_SENDER_ADDR = 0x3E5F29d160Cf3b8a1afe4D634aE581F3C8Dd0bD7;

    function run() public {

        bytes32 baseSepoliaPeer = addressToBytes32(BASE_POR_SENDER_ADDR);

        vm.startBroadcast();
        PoRSender(SEPOLIA_POR_SENDER_ADDR).setPeer(BASE_SEPOLIA_EID, baseSepoliaPeer);
        vm.stopBroadcast(); 
    }

    function addressToBytes32(address _addr) public pure returns (bytes32) {
        return bytes32(uint256(uint160(_addr)));
    }
}

contract SetPeerBaseSepolia is Script {

    function run() public {
        address sepoliaPoRSenderAddr = vm.envAddress("SEPOLIA_POR_SENDER_ADDR");
        address baseSepoliaPoRSenderAddr = vm.envAddress("BASE_POR_SENDER_ADDR");

        uint256 sepoliaEid = vm.envUint("SEPOLIA_EID");
        uint32 sepolia32 = uint32(sepoliaEid);

        bytes32 sepoliaPeer = addressToBytes32(sepoliaPoRSenderAddr);

        vm.startBroadcast();
        PoRSender(baseSepoliaPoRSenderAddr).setPeer(sepolia32, sepoliaPeer);
        vm.stopBroadcast(); 
    }

    function addressToBytes32(address _addr) public pure returns (bytes32) {
        return bytes32(uint256(uint160(_addr)));
    }
}
    