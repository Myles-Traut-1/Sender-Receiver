// SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

import "@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol";

contract ProofOfReserveExample {
    // Chainlink Proof of Reserve feed address for USDC
    // This is an example address - replace with the actual feed address for your token
    AggregatorV3Interface private immutable proofOfReserveFeed;
    
    // The minimum reserve ratio required (e.g., 1.0 = 100%)
    uint256 private constant MIN_RESERVE_RATIO = 1.0 * 1e18;
    
    // Latest reserve ratio
    uint256 private latestReserveRatio;
    
    // Latest timestamp of the update
    uint256 private latestTimestamp;
    
    constructor(address _proofOfReserveFeed) {
        proofOfReserveFeed = AggregatorV3Interface(_proofOfReserveFeed);
    }
    
    /**
     * @notice Update the latest reserve ratio from the Chainlink feed
     */
    function updateReserveRatio() public {
        (
            uint80 roundId,
            int256 answer,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        ) = proofOfReserveFeed.latestRoundData();
        
        require(answer > 0, "Invalid reserve ratio");
        require(updatedAt > 0, "Round not complete");
        require(answeredInRound >= roundId, "Stale data");
        
        latestReserveRatio = uint256(answer);
        latestTimestamp = updatedAt;
        
        emit ReserveRatioUpdated(latestReserveRatio, latestTimestamp);
    }
    
    /**
     * @notice Check if the current reserve ratio is healthy
     * @return bool True if the reserve ratio is above the minimum required
     */
    function isReserveHealthy() public view returns (bool) {
        return latestReserveRatio >= MIN_RESERVE_RATIO;
    }
    
    /**
     * @notice Get the latest reserve ratio
     * @return uint256 The latest reserve ratio
     */
    function getLatestReserveRatio() public view returns (uint256) {
        return latestReserveRatio;
    }
    
    /**
     * @notice Get the timestamp of the last update
     * @return uint256 The timestamp of the last update
     */
    function getLatestTimestamp() public view returns (uint256) {
        return latestTimestamp;
    }
    
    /**
     * @notice Get the latest round data directly from the feed
     * @return roundId The round ID
     * @return answer The reserve ratio
     * @return startedAt When the round started
     * @return updatedAt When the round was updated
     * @return answeredInRound The round ID in which the answer was computed
     */
    function getLatestRoundData() public view returns (
        uint80 roundId,
        int256 answer,
        uint256 startedAt,
        uint256 updatedAt,
        uint80 answeredInRound
    ) {
        return proofOfReserveFeed.latestRoundData();
    }
    
    event ReserveRatioUpdated(uint256 reserveRatio, uint256 timestamp);
} 