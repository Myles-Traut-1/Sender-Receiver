// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

// This contract queries a chainlink PoR contract on the sender chain and sends the proof to the receiver chain
// It will be ownable
// Implements Layer Zero OApp interface
// The owner can change the receiver address and the chainlink PoR contract address
// The owner can also pause the contract in case of emergency

import { OAppSender, OAppCore, MessagingFee } from "@layerzerolabs/oapp-evm/contracts/oapp/OAppSender.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

contract PoRSender is OAppSender {

    constructor(address _endpoint, address _owner) OAppCore(_endpoint, _owner) Ownable(_owner){}

    /* @dev Quotes the gas needed to pay for the full omnichain transaction.
    * @return nativeFee Estimated gas fee in native gas.
    * @return lzTokenFee Estimated gas fee in ZRO token.
    */
    function quote(
        uint32 _dstEid, // Destination chain's endpoint ID.
        string memory _message, // The message to send.
        bytes calldata _options, // Message execution options
        bool _payInLzToken // boolean for which token to return fee in
    ) public view returns (uint256 nativeFee, uint256 lzTokenFee) {
        bytes memory _payload = abi.encode(_message);
        MessagingFee memory fee = _quote(_dstEid, _payload, _options, _payInLzToken);
        return (fee.nativeFee, fee.lzTokenFee);
    }

    function send(
        uint32 _dstEid,
        string memory _message,
        bytes calldata _options
    ) external payable {
        
        // Encodes the message before invoking _lzSend.
        bytes memory _payload = abi.encode(_message);
        
        _lzSend(
            _dstEid,
            _payload,
            _options,
            // Fee in native gas and ZRO token.
            MessagingFee(msg.value, 0),
            // Refund address in case of failed source message.
            msg.sender
        );
    }
}