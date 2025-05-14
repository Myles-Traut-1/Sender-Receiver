// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { OAppReceiver, OAppCore, Origin } from "@layerzerolabs/oapp-evm/contracts/oapp/OAppReceiver.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

contract PoRReceiver is OAppReceiver {

    string public data;

    constructor(address _endpoint, address _owner) OAppCore(_endpoint, _owner) Ownable(_owner){}

    function _lzReceive(
        Origin calldata _origin,
        bytes32 _guid,
        bytes calldata _payload,
        address, // Executor address as specified by the OApp.
        bytes calldata // Any extra data or options to trigger on receipt.
    ) internal override {
        data = abi.decode(_payload, (string));
    }
}