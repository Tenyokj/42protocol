// SPDX-License-Identifier: GPL-3.0-only
pragma solidity ^0.8.28;

import "../DeepThought.sol";

contract DeepThoughtHarness is DeepThought {
    function exposedGenerateAnswer(uint256 seed) external pure returns (uint8) {
        return uint8(_generateAnswer(seed));
    }

    function exposedAnswerText(uint8 rawAnswer) external pure returns (string memory) {
        return answerText(AnswerType(rawAnswer));
    }
}
