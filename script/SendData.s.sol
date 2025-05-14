// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { Script } from "forge-std/Script.sol";
import { console } from "forge-std/console.sol";
import { PoRSender } from "../src/PoRSender.sol";
import { ILayerZeroEndpointV2, MessagingParams, MessagingFee, MessagingReceipt } from "@layerzerolabs/lz-evm-protocol-v2/contracts/interfaces/ILayerZeroEndpointV2.sol";
import { OptionsBuilder } from "@layerzerolabs/oapp-evm/contracts/oapp/libs/OptionsBuilder.sol";

contract SendData is Script {
    using OptionsBuilder for bytes;

    PoRSender public sepoliaSender;

    function run() public {
        address sepoliaPoRSenderAddr = vm.envAddress("SEPOLIA_POR_SENDER_ADDR");
        uint256 baseSepoliaEid = vm.envUint("BASE_SEPOLIA_EID");
        uint32 baseSepoliaEidUint32 = uint32(baseSepoliaEid);

        bytes memory _options = OptionsBuilder.newOptions().addExecutorLzReceiveOption(200000, 0);

        sepoliaSender = PoRSender(sepoliaPoRSenderAddr);

        uint256 _nativeFee;
        uint256 _lzTokenFee;
        ( _nativeFee, _lzTokenFee ) = sepoliaSender.quote(baseSepoliaEidUint32, "Im Back!!", _options, false);
        console.log("nativeFee", _nativeFee);
        console.log("lzTokenFee", _lzTokenFee);

        vm.startBroadcast();
        sepoliaSender.send{value: _nativeFee}(baseSepoliaEidUint32, "Im Back!!", _options);
        vm.stopBroadcast();
    }

    
}