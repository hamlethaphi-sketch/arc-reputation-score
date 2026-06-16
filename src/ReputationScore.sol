// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title ReputationScore
/// @notice Core contract for ReputationScore on Arc Network
/// @dev Built with Foundry, deployed on Arc testnet (Chain ID: 5042002)
contract ReputationScore {
    /// @notice Contract version
    string public constant VERSION = "1.1.0";

    address public admin;
    mapping(address => int256) public scores;
    mapping(address => bool) public isReporter;
    uint256 public totalActions;

    event ScoreUpdated(address indexed user, int256 delta, int256 newScore, string reason);
    event ReporterSet(address indexed reporter, bool status);

    constructor(address) {
        admin = msg.sender;
        isReporter[msg.sender] = true;
    }

    modifier onlyAdmin() { require(msg.sender == admin, "NOT_ADMIN"); _; }
    modifier onlyReporter() { require(isReporter[msg.sender], "NOT_REPORTER"); _; }

    /// @notice setReporter - core operation
    function setReporter(address r, bool status) external onlyAdmin {
        isReporter[r] = status;
        emit ReporterSet(r, status);
    }

    /// @notice updateScore - core operation
    function updateScore(address user, int256 delta, string calldata reason) external onlyReporter {
        scores[user] += delta;
        totalActions++;
        emit ScoreUpdated(user, delta, scores[user], reason);
    }

    /// @notice getScore - core operation
    function getScore(address user) external view returns (int256) {
        return scores[user];
    }
}
