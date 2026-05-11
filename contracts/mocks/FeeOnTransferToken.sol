// SPDX-License-Identifier: GPL-3.0-only
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract FeeOnTransferToken is ERC20 {
    uint256 public immutable feeBps;
    address public immutable feeCollector;

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 feeBps_,
        address feeCollector_
    ) ERC20(name_, symbol_) {
        feeBps = feeBps_;
        feeCollector = feeCollector_;
    }

    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }

    function _update(address from, address to, uint256 value) internal override {
        if (from == address(0) || to == address(0) || feeBps == 0) {
            super._update(from, to, value);
            return;
        }

        uint256 fee = (value * feeBps) / 10_000;
        uint256 remainder = value - fee;

        if (fee != 0) {
            super._update(from, feeCollector, fee);
        }

        super._update(from, to, remainder);
    }
}
