// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

/// @dev an optional script to set Executor and ULN config. 
/// @notice we will probably not need to set this as Lisk only has the default dvn config

// import "forge-std/Script.sol";
// import { ILayerZeroEndpointV2 } from "@layerzerolabs/lz-evm-protocol-v2/contracts/interfaces/ILayerZeroEndpointV2.sol";
// import { SetConfigParam } from "@layerzerolabs/lz-evm-protocol-v2/contracts/interfaces/IMessageLibManager.sol";
// import { UlnConfig } from "@layerzerolabs/lz-evm-messagelib-v2/contracts/uln/UlnBase.sol";
// import { ExecutorConfig } from "@layerzerolabs/lz-evm-messagelib-v2/contracts/SendLibBase.sol";

// /// @title LayerZero Send Configuration Script
// /// @notice Defines and applies ULN (DVN) + Executor configs for cross‑chain messaging via LayerZero Endpoint V2.
// contract SetSendConfig is Script {
//     uint32 constant EXECUTOR_CONFIG_TYPE = 1;
//     uint32 constant ULN_CONFIG_TYPE = 2;

//      /// @notice Broadcasts transactions to set both Send ULN and Executor configurations
//     function run() external {
//         address endpoint = vm.envAddress("SEPOLIA_ENDPOINT_ADDR");
//         address oapp      = vm.envAddress("SEPOLIA_POR_SENDER_ADDR");
//         uint32 eid        = uint32(vm.envUint("BASE_SEPOLIA_EID"));
//         address sendLib   = vm.envAddress("SEPOLIASEND_LIB_ADDRESS");
//         address signer    = vm.envAddress("SIGNER");

//         /// @notice ULNConfig defines security parameters (DVNs + confirmation threshold)
//         /// @notice Send config requests these settings to be applied to the DVNs and Executor
//         /// @dev 0 values will be interpretted as defaults, so to apply NIL settings, use:
//         /// @dev uint8 internal constant NIL_DVN_COUNT = type(uint8).max;
//         /// @dev uint64 internal constant NIL_CONFIRMATIONS = type(uint64).max;
//         UlnConfig memory uln = UlnConfig({
//             confirmations:        2,                                      // minimum block confirmations required
//             requiredDVNCount:     1,                                       // number of DVNs required
//             optionalDVNCount:     0,                         // optional DVNs count, uint8
//             optionalDVNThreshold: 0,                                       // optional DVN threshold
//             requiredDVNs:        [address(0x8eebf8b423b73bfca51a1db4b7354aa0bfca9193)], // sorted list of required DVN addresses
//             optionalDVNs:        []                                        // sorted list of optional DVNs
//         });

//         /// @notice ExecutorConfig sets message size limit + fee‑paying executor
//         ExecutorConfig memory exec = ExecutorConfig({
//             maxMessageSize: 10000,                                       // max bytes per cross-chain message
//             executor:       address(0x718B92b5CB0a5552039B593faF724D182A881eDA)                           // address that pays destination execution fees
//         });

//         bytes memory encodedUln  = abi.encode(uln);
//         bytes memory encodedExec = abi.encode(exec);

//         SetConfigParam[] memory params = new SetConfigParam[](2);
//         params[0] = SetConfigParam(eid, EXECUTOR_CONFIG_TYPE, encodedExec);
//         params[1] = SetConfigParam(eid, ULN_CONFIG_TYPE, encodedUln);

//         vm.startBroadcast();
//         ILayerZeroEndpointV2(endpoint).setConfig(oapp, sendLib, params);
//         vm.stopBroadcast();
//     }
// }