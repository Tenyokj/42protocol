// SPDX-License-Identifier: GPL-3.0-only
pragma solidity ^0.8.28;

contract MockSVGRenderer {
    function generateSVG(
        string memory,
        uint8,
        uint256
    )
        external
        pure
        returns (string memory)
    {
        return "<svg>mock</svg>";
    }

    function answerText(uint8) external pure returns (string memory) {
        return 'Quote " and slash \\';
    }
}
