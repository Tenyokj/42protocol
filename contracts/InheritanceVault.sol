// SPDX-License-Identifier: GPL-3.0-only
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇~-▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇#-=▇▇-▇▇<++++++++++++++++++%▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇++++++++++==▇▇▇▇▇▇<<++++++++<=▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇--▇▇▇▇▇+▇++-++++=/▇-▇▇▇▇>==++==>>▇▇▇▇*+++++=*▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇++++++▇+▇▇=+++++++++++++++++++*▇▇==++==▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇+--▇▇▇▇--+▇+++++=▇+-~++++++<▇▇▇▇▇-<><=*▇<+++++=<▇>===<*▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇-+▇▇▇+++++++++++++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=++=▇=++++@*===<<▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ -▇▇▇▇=++++++++++++=▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=+_=++=-#===>▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇#=▇▇+▇++++++++++=++▇++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=++====*>==>▐▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇#+-▇▇=+++++++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇<=<*<=<%<=<▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇++++++++-▇▇▇+<▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇==>+=+%<<>▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇++++++#++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇>=====#<<<▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=++++-++++=/▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇<==>==#<<*▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇-++++▇=++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇>=<%<>*<<>▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=+++=▇++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇*<<#<%<<>▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇<++++▇<+++=▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=<<<**>>▒▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇-++++▇++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇█<><<>>><▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇++++-▇++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇>>**%>**▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇>+++=▇+++=▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇*>*>%**█▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇<++++▇++=+▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇***#%**@▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇+++++▇++++=▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇*%%@%%%%▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=+++=▇++=+-▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇░%%%*%%#%▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇_++++>=++<+▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇%%#▒@###▒▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇>++++▇<+=+=▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇%##█▇###▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇%++++<<++=++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇@##@█#@@@▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇*++++▇=+++++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇█#@@▓░@@@▒▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇<+++=#▇++=++<▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇█#@@@▐@@█@▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=++++=▇+++>=++▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▓#@@@▓▇████▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇<++++<▇+++>>==*▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▒%@@@█▒#@██▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇*++++==%+++=#=++<▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▐@*@@@██▁▓███▒▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇=+==+=▇<====%><===*▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇@**%@@@██@@████░▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇%======>%====<>#=<<<<<<<<*><<>*>**##@@@@@░▒@████▐▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇+======<%-<<<<<<>#><%%%%*%#%####@@@@▌▓▓████▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇@==<=<<<>#▇█>*>>>***%%%%%####@▓▐█@@@████▐▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇%><<<<<>>>>#▇▇▇▁*##▓▁▇▇*█#@@@@@@██▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇*<>>>>>*****%%%%%####@@@@@▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇█**@%*%%%%#%#██@▓▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
// ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇
/**
 *     NOTICE
 *
 *     Vestige is an immutable Arc-aligned inheritance protocol developed to
 *     preserve long-term asset continuity for self-custodied users. The
 *     protocol enables users to define heirs, escrow Circle-native USDC and
 *     other ERC20 assets, optionally hold the chain-native asset, 
 *     maintain liveness through periodic check-ins, and activate inheritance
 *     through deterministic inactivity and grace period rules enforced by
 *     smart contracts on EVM-compatible blockchains.
 *
 *     Copyright (C) 2026, Vestige contributors.
 *
 *     This program is free software: you can redistribute it and/or modify
 *     it under the terms of the GNU General Public License as published by
 *     the Free Software Foundation, either version 3 of the License, or
 *     (at your option) any later version.
 *
 *     This program is distributed in the hope that it will be useful,
 *     but WITHOUT ANY WARRANTY; without even the implied warranty of
 *     MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 *     GNU General Public License for more details.
 *
 *     You should have received a copy of the GNU General Public License
 *     along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

pragma solidity ^0.8.24;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Pausable} from "@openzeppelin/contracts/utils/Pausable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/**
 * @title InheritanceVault
 * @notice Dead man switch protocol for inheritable native-asset and ERC20 balances, profiled for Arc Testnet and Circle-native USDC.
 * @dev Each address can maintain a single vault at a time. Assets are held in escrow
 * by this contract until withdrawn by the owner or claimed by the configured heir.
 * The contract intentionally uses granular ERC20 inheritance claims to avoid gas-DoS
 * vectors caused by unbounded token iteration during a single claim transaction.
 */
contract InheritanceVault is Ownable, Pausable, ReentrancyGuard {
    using SafeERC20 for IERC20;

    /**
     * @notice Minimum allowed inactivity period for a vault.
     * @dev Prevents trivially short windows that would make inheritance unsafe.
     */
    uint256 public constant MIN_INACTIVITY_PERIOD = 1 days;

    /**
     * @notice Maximum allowed inactivity period for a vault.
     * @dev Caps extreme configuration values for protocol sanity and frontend UX.
     */
    uint256 public constant MAX_INACTIVITY_PERIOD = 3650 days;

    /**
     * @notice Minimum allowed grace period for a vault.
     * @dev Ensures the owner always has a recovery window after inactivity starts.
     */
    uint256 public constant MIN_GRACE_PERIOD = 1 days;

    /**
     * @notice Maximum allowed grace period for a vault.
     * @dev Caps extreme grace values for protocol sanity and frontend UX.
     */
    uint256 public constant MAX_GRACE_PERIOD = 365 days;

    /**
     * @notice Lifecycle states of a vault.
     * @dev `Claimed` means inheritance has been activated by the heir. ERC20 balances may
     * still remain until they are claimed token-by-token.
     */
    enum VaultState {
        Active,
        GracePeriod,
        Claimable,
        Claimed
    }

    /**
     * @notice Core vault metadata and liveness configuration.
     * @param owner Address that owns and configures the vault.
     * @param heir Address authorized to claim inheritance after inactivity and grace expiry.
     * @param inactivityPeriod Duration after the latest check-in before the grace period starts.
     * @param gracePeriod Additional duration before the vault becomes claimable by the heir.
     * @param lastCheckIn Timestamp of the latest owner liveness confirmation.
     * @param exists Whether the vault has been initialized for the owner.
     * @param claimed Whether inheritance activation has already happened.
     */
    struct Vault {
        address owner;
        address heir;
        uint256 inactivityPeriod;
        uint256 gracePeriod;
        uint256 lastCheckIn;
        bool exists;
        bool claimed;
    }

    /**
     * @notice Vault data keyed by vault owner.
     * @dev Public getter returns the raw vault configuration.
     */
    mapping(address => Vault) public vaults;

    /**
     * @notice Native USDC balance escrowed for each vault owner on Arc.
     * @dev Balance is separate from contract-wide native USDC so each vault remains isolated in accounting.
     */
    mapping(address => uint256) public nativeUSDCBalances;

    /**
     * @notice ERC20 balances escrowed for each vault owner and token.
     * @dev Balances are credited using the actual amount received to support fee-on-transfer tokens.
     */
    mapping(address => mapping(address => uint256)) public tokenBalances;

    /**
     * @notice Number of ERC20 token contracts with a non-zero tracked balance for each owner.
     * @dev Used to make vault disable checks O(1) instead of iterating through tracked token arrays.
     */
    mapping(address => uint256) public activeTokenCounts;

    /**
     * @dev Historical token list for the current vault lifecycle of each owner.
     * This list is only a view helper and is not iterated in critical claim logic.
     */
    mapping(address => address[]) private _trackedTokens;

    /**
     * @dev Epoch counter per owner that invalidates tracked token membership on vault reset.
     */
    mapping(address => uint256) private _trackingEpochs;

    /**
     * @dev Tracks the epoch in which a token was last registered for an owner.
     */
    mapping(address => mapping(address => uint256)) private _trackedTokenEpochs;

    /**
     * @notice Reverts when an owner attempts to create a second vault.
     * @param owner Address that already has an initialized vault.
     */
    error VaultAlreadyExists(address owner);

    /**
     * @notice Reverts when an operation targets a vault that does not exist.
     * @param owner Address whose vault lookup failed.
     */
    error VaultDoesNotExist(address owner);

    /**
     * @notice Reverts when an operation is attempted on a vault whose inheritance was already activated.
     * @param owner Address of the claimed vault.
     */
    error VaultAlreadyClaimed(address owner);

    /**
     * @notice Reverts when an heir address is invalid.
     * @dev Used when the heir is the zero address or equals the vault owner.
     */
    error InvalidHeir();

    /**
     * @notice Reverts when a receiver address is invalid.
     * @dev Used for explicit ETH or token claim receivers.
     */
    error InvalidReceiver();

    /**
     * @notice Reverts when a token address is invalid.
     * @dev Used when the provided token address equals the zero address.
     */
    error InvalidToken();

    /**
     * @notice Reverts when inactivity or grace periods fall outside allowed bounds.
     */
    error InvalidPeriod();

    /**
     * @notice Reverts when the caller lacks permission for the requested action.
     */
    error Unauthorized();

    /**
     * @notice Reverts when a zero amount is supplied where a positive amount is required.
     */
    error ZeroAmount();

    /**
     * @notice Reverts when a token deposit transfers no effective balance to the vault.
     * @dev Protects accounting against tokens that burn or redirect the full requested amount.
     */
    error ZeroReceivedAmount();

    /**
     * @notice Reverts when a requested withdrawal or claim exceeds the tracked balance.
     */
    error InsufficientBalance();

    /**
     * @notice Reverts when an owner-side action is attempted after the vault became claimable.
     * @param owner Address of the frozen vault.
     */
    error VaultClaimable(address owner);

    /**
     * @notice Reverts when an heir-side claim is attempted before the vault becomes claimable.
     * @param owner Address of the vault that is not yet claimable.
     */
    error VaultNotClaimable(address owner);

    /**
     * @notice Reverts when disabling a vault that still has escrowed assets.
     * @param owner Address of the non-empty vault.
     */
    error AssetBalanceNotZero(address owner);

    /**
     * @notice Reverts when a low-level native USDC transfer fails.
     * @dev Can happen when the receiver rejects native transfers or exhausts gas in fallback logic.
     */
    error NativeUSDCTransferFailed();

    /**
     * @notice Emitted when a new vault is created.
     * @param owner Address of the vault owner.
     * @param heir Configured heir address.
     * @param inactivityPeriod Configured inactivity period in seconds.
     * @param gracePeriod Configured grace period in seconds.
     */
    event VaultCreated(
        address indexed owner,
        address indexed heir,
        uint256 inactivityPeriod,
        uint256 gracePeriod
    );

    /**
     * @notice Emitted when a vault heir is updated.
     * @param owner Address of the vault owner.
     * @param previousHeir Previously configured heir.
     * @param newHeir Newly configured heir.
     */
    event HeirUpdated(address indexed owner, address indexed previousHeir, address indexed newHeir);

    /**
     * @notice Emitted when the inactivity period is updated.
     * @param owner Address of the vault owner.
     * @param previousPeriod Previous inactivity period in seconds.
     * @param newPeriod New inactivity period in seconds.
     */
    event InactivityPeriodUpdated(address indexed owner, uint256 previousPeriod, uint256 newPeriod);

    /**
     * @notice Emitted when the grace period is updated.
     * @param owner Address of the vault owner.
     * @param previousPeriod Previous grace period in seconds.
     * @param newPeriod New grace period in seconds.
     */
    event GracePeriodUpdated(address indexed owner, uint256 previousPeriod, uint256 newPeriod);

    /**
     * @notice Emitted when an owner confirms liveness.
     * @param owner Address of the vault owner.
     * @param timestamp New `lastCheckIn` timestamp.
     */
    event CheckedIn(address indexed owner, uint256 timestamp);

    /**
     * @notice Emitted when native USDC is deposited into a vault.
     * @param owner Address of the credited vault owner.
     * @param amount Native USDC amount deposited.
     * @param newBalance Updated native USDC balance of the vault.
     */
    event USDCDeposited(address indexed owner, uint256 amount, uint256 newBalance);

    /**
     * @notice Emitted when native USDC is withdrawn by the owner.
     * @param owner Address of the vault owner.
     * @param amount Native USDC amount withdrawn.
     * @param newBalance Updated native USDC balance of the vault.
     */
    event USDCWithdrawn(address indexed owner, uint256 amount, uint256 newBalance);

    /**
     * @notice Emitted when ERC20 tokens are deposited into a vault.
     * @param owner Address of the vault owner.
     * @param token ERC20 token address.
     * @param requestedAmount Requested transfer amount.
     * @param receivedAmount Actual amount credited after transfer side effects.
     * @param newBalance Updated tracked balance for the token.
     */
    event TokenDeposited(
        address indexed owner,
        address indexed token,
        uint256 requestedAmount,
        uint256 receivedAmount,
        uint256 newBalance
    );

    /**
     * @notice Emitted when ERC20 tokens are withdrawn by the owner.
     * @param owner Address of the vault owner.
     * @param token ERC20 token address.
     * @param amount Token amount withdrawn from vault accounting.
     * @param newBalance Updated tracked balance for the token.
     */
    event TokenWithdrawn(
        address indexed owner,
        address indexed token,
        uint256 amount,
        uint256 newBalance
    );

    /**
     * @notice Emitted when inheritance is activated by the heir.
     * @param owner Address of the original vault owner.
     * @param heir Heir that activated inheritance.
     * @param timestamp Activation timestamp.
     */
    event InheritanceActivated(address indexed owner, address indexed heir, uint256 timestamp);

    /**
     * @notice Emitted when inherited native USDC is claimed.
     * @param owner Address of the original vault owner.
     * @param heir Heir that initiated the claim.
     * @param receiver Receiver of the native USDC payout.
     * @param amount Native USDC amount claimed.
     */
    event InheritanceUSDCClaimed(
        address indexed owner,
        address indexed heir,
        address indexed receiver,
        uint256 amount
    );

    /**
     * @notice Emitted when an inherited ERC20 balance is claimed.
     * @param owner Address of the original vault owner.
     * @param heir Heir that initiated the claim.
     * @param token ERC20 token address claimed.
     * @param receiver Receiver of the token payout.
     * @param amount Token amount claimed.
     */
    event InheritanceTokenClaimed(
        address indexed owner,
        address indexed heir,
        address indexed token,
        address receiver,
        uint256 amount
    );

    /**
     * @notice Emitted when a vault is disabled and removed.
     * @param owner Address of the vault owner whose vault was removed.
     * @param caller Address that executed the cleanup.
     */
    event VaultDisabled(address indexed owner, address indexed caller);

    /**
     * @notice Deploys the contract and assigns ownership to the deployer.
     * @dev Ownership is used only for emergency pause control.
     */
    constructor() Ownable(msg.sender) {}

    /**
     * @notice Pauses state-changing vault operations in an emergency.
     * @dev Callable only by the contract owner.
     */
    function pause() external onlyOwner {
        _pause();
    }

    /**
     * @notice Resumes state-changing vault operations after an emergency pause.
     * @dev Callable only by the contract owner.
     */
    function unpause() external onlyOwner {
        _unpause();
    }

    /**
     * @notice Creates a vault for the caller.
     * @dev Initializes `lastCheckIn` with the current block timestamp.
     * @param heir Address allowed to claim the inheritance after timeout.
     * @param inactivityPeriod Period after the last check-in before grace starts.
     * @param gracePeriod Additional waiting period before claim becomes available.
     */
    function createVault(
        address heir,
        uint256 inactivityPeriod,
        uint256 gracePeriod
    ) external whenNotPaused {
        if (vaults[msg.sender].exists) {
            revert VaultAlreadyExists(msg.sender);
        }
        if (heir == address(0) || heir == msg.sender) {
            revert InvalidHeir();
        }

        _validatePeriods(inactivityPeriod, gracePeriod);

        vaults[msg.sender] = Vault({
            owner: msg.sender,
            heir: heir,
            inactivityPeriod: inactivityPeriod,
            gracePeriod: gracePeriod,
            lastCheckIn: block.timestamp,
            exists: true,
            claimed: false
        });

        emit VaultCreated(msg.sender, heir, inactivityPeriod, gracePeriod);
    }

    /**
     * @notice Updates the heir for the caller's vault.
     * @dev The vault must not be claimed or already claimable.
     * @param newHeir New heir address.
     */
    function updateHeir(address newHeir) external whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfFrozen(vault, msg.sender);

        if (newHeir == address(0) || newHeir == msg.sender) {
            revert InvalidHeir();
        }

        address previousHeir = vault.heir;
        vault.heir = newHeir;

        emit HeirUpdated(msg.sender, previousHeir, newHeir);
    }

    /**
     * @notice Updates the inactivity period for the caller's vault.
     * @dev The vault must not be claimed or already claimable.
     * @param newInactivityPeriod New inactivity period in seconds.
     */
    function updateInactivityPeriod(uint256 newInactivityPeriod) external whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfFrozen(vault, msg.sender);

        _validatePeriods(newInactivityPeriod, vault.gracePeriod);

        uint256 previousPeriod = vault.inactivityPeriod;
        vault.inactivityPeriod = newInactivityPeriod;

        emit InactivityPeriodUpdated(msg.sender, previousPeriod, newInactivityPeriod);
    }

    /**
     * @notice Updates the grace period for the caller's vault.
     * @dev The vault must not be claimed or already claimable.
     * @param newGracePeriod New grace period in seconds.
     */
    function updateGracePeriod(uint256 newGracePeriod) external whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfFrozen(vault, msg.sender);

        _validatePeriods(vault.inactivityPeriod, newGracePeriod);

        uint256 previousPeriod = vault.gracePeriod;
        vault.gracePeriod = newGracePeriod;

        emit GracePeriodUpdated(msg.sender, previousPeriod, newGracePeriod);
    }

    /**
     * @notice Confirms that the caller is still active.
     * @dev Allowed during `Active` and `GracePeriod`, but not once inheritance becomes claimable.
     * Updates the vault's `lastCheckIn` timestamp to the current block time.
     */
    function checkIn() external whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfClaimed(vault, msg.sender);

        if (_isClaimable(vault)) {
            revert VaultClaimable(msg.sender);
        }

        vault.lastCheckIn = block.timestamp;

        emit CheckedIn(msg.sender, block.timestamp);
    }

    /**
     * @notice Deposits native USDC into the caller's own Arc vault.
     * @dev This is the explicit function alternative to the `receive()` shortcut.
     */
    function depositUSDC() external payable whenNotPaused {
        _depositUSDCFor(msg.sender);
    }

    /**
     * @notice Deposits native USDC into an existing vault owned by another address.
     * @dev Useful for multisigs, relayers, and contract wallets that fund a beneficiary vault.
     * @param owner Vault owner to credit.
     */
    function depositUSDCFor(address owner) external payable whenNotPaused {
        _depositUSDCFor(owner);
    }

    /**
     * @notice Withdraws native USDC from the caller's vault.
     * @dev Disallowed once inheritance becomes claimable.
     * @param amount Amount of native USDC to withdraw.
     */
    function withdrawUSDC(uint256 amount) external nonReentrant whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfFrozen(vault, msg.sender);

        if (amount == 0) {
            revert ZeroAmount();
        }

        uint256 balance = nativeUSDCBalances[msg.sender];
        if (amount > balance) {
            revert InsufficientBalance();
        }

        uint256 newBalance = balance - amount;
        nativeUSDCBalances[msg.sender] = newBalance;

        _sendNativeUSDC(msg.sender, amount);

        emit USDCWithdrawn(msg.sender, amount, newBalance);
    }

    /**
     * @notice Deposits ERC20 tokens into the caller's vault.
     * @dev Credits the actual amount received to support fee-on-transfer token mechanics.
     * The vault must not be claimed or already claimable.
     * @param token ERC20 token address.
     * @param amount Amount to attempt to deposit.
     */
    function depositToken(address token, uint256 amount) external whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfFrozen(vault, msg.sender);

        if (token == address(0)) {
            revert InvalidToken();
        }
        if (amount == 0) {
            revert ZeroAmount();
        }

        IERC20 asset = IERC20(token);
        uint256 balanceBefore = asset.balanceOf(address(this));
        asset.safeTransferFrom(msg.sender, address(this), amount);
        uint256 receivedAmount = asset.balanceOf(address(this)) - balanceBefore;

        if (receivedAmount == 0) {
            revert ZeroReceivedAmount();
        }

        uint256 previousBalance = tokenBalances[msg.sender][token];
        uint256 newBalance = previousBalance + receivedAmount;

        tokenBalances[msg.sender][token] = newBalance;
        _trackToken(msg.sender, token);

        if (previousBalance == 0) {
            activeTokenCounts[msg.sender] += 1;
        }

        emit TokenDeposited(msg.sender, token, amount, receivedAmount, newBalance);
    }

    /**
     * @notice Withdraws ERC20 tokens from the caller's vault.
     * @dev Disallowed once inheritance becomes claimable.
     * @param token ERC20 token address.
     * @param amount Amount to withdraw.
     */
    function withdrawToken(address token, uint256 amount) external nonReentrant whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _revertIfFrozen(vault, msg.sender);

        if (token == address(0)) {
            revert InvalidToken();
        }
        if (amount == 0) {
            revert ZeroAmount();
        }

        uint256 balance = tokenBalances[msg.sender][token];
        if (amount > balance) {
            revert InsufficientBalance();
        }

        uint256 newBalance = balance - amount;
        tokenBalances[msg.sender][token] = newBalance;

        if (newBalance == 0) {
            activeTokenCounts[msg.sender] -= 1;
        }

        IERC20(token).safeTransfer(msg.sender, amount);

        emit TokenWithdrawn(msg.sender, token, amount, newBalance);
    }

    /**
     * @notice Activates inheritance for a claimable vault and immediately transfers all claimable native USDC to the heir.
     * @dev ERC20 inheritance remains intentionally granular and must be claimed token-by-token via `claimToken`.
     * This avoids gas-DoS risks from unbounded token loops.
     * @param owner Vault owner whose inheritance is being claimed.
     */
    function claimInheritance(address owner) external nonReentrant whenNotPaused {
        _activateInheritance(owner);
        _claimUSDC(owner, msg.sender);
    }

    /**
     * @notice Claims native USDC from a claimable or already-activated vault to a chosen receiver.
     * @dev Useful when the heir is a smart contract or multisig that cannot safely receive native USDC directly.
     * @param owner Vault owner whose native USDC is being claimed.
     * @param receiver Receiver of the claimed native USDC.
     */
    function claimUSDC(address owner, address receiver) external nonReentrant whenNotPaused {
        _activateInheritance(owner);
        _claimUSDC(owner, receiver);
    }

    /**
     * @notice Claims a specific ERC20 token balance from a claimable or already-activated vault.
     * @dev Claims are intentionally granular to keep gas bounded regardless of how many tokens the vault has tracked.
     * @param owner Vault owner whose token balance is being claimed.
     * @param token ERC20 token to claim.
     * @param receiver Receiver of the claimed tokens.
     */
    function claimToken(
        address owner,
        address token,
        address receiver
    ) external nonReentrant whenNotPaused {
        _activateInheritance(owner);

        if (token == address(0)) {
            revert InvalidToken();
        }
        if (receiver == address(0)) {
            revert InvalidReceiver();
        }

        uint256 amount = tokenBalances[owner][token];
        if (amount == 0) {
            revert InsufficientBalance();
        }

        tokenBalances[owner][token] = 0;
        activeTokenCounts[owner] -= 1;

        IERC20(token).safeTransfer(receiver, amount);

        emit InheritanceTokenClaimed(owner, msg.sender, token, receiver, amount);
    }

    /**
     * @notice Disables and removes the caller's own vault once it is empty.
     * @dev Can be used by the owner before inheritance activation, and by the owner after claim cleanup.
     */
    function disableVault() external whenNotPaused {
        Vault storage vault = _getExistingVault(msg.sender);
        _disableVault(msg.sender, msg.sender, vault);
    }

    /**
     * @notice Disables and removes a specific vault once it is empty.
     * @dev Callable by the owner or the configured heir. Before inheritance activation only the owner may succeed;
     * after activation the heir may also perform cleanup.
     * @param owner Vault owner whose vault should be removed.
     */
    function disableVault(address owner) external whenNotPaused {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }
        if (msg.sender != owner && msg.sender != vault.heir) {
            revert Unauthorized();
        }

        _disableVault(owner, msg.sender, vault);
    }

    /**
     * @notice Returns the current logical state of a vault.
     * @param owner Vault owner.
     * @return Current vault state.
     */
    function getVaultState(address owner) external view returns (VaultState) {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }

        return _stateOf(vault);
    }

    /**
     * @notice Returns the tracked token list for a vault owner.
     * @dev This list is intended for indexing and frontend discovery. It can contain tokens whose current
     * tracked balance is zero within the current vault lifecycle.
     * @param owner Vault owner.
     * @return tokens Array of token addresses tracked for the current vault lifecycle.
     */
    function getTrackedTokens(address owner) external view returns (address[] memory tokens) {
        return _trackedTokens[owner];
    }

    /**
     * @notice Returns the raw vault struct together with the current computed state.
     * @param owner Vault owner.
     * @return vault Raw vault metadata.
     * @return state Current computed vault state.
     */
    function getVaultDetails(
        address owner
    ) external view returns (Vault memory vault, VaultState state) {
        Vault storage storedVault = vaults[owner];
        if (!storedVault.exists) {
            revert VaultDoesNotExist(owner);
        }

        vault = storedVault;
        state = _stateOf(storedVault);
    }

    /**
     * @notice Returns whether a vault is currently claimable by its heir.
     * @param owner Vault owner.
     * @return True if the vault has passed both inactivity and grace periods and has not yet been activated.
     */
    function isClaimable(address owner) external view returns (bool) {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }

        return _isClaimable(vault);
    }

    /**
     * @notice Returns whether a vault is currently in its grace period.
     * @param owner Vault owner.
     * @return True if inactivity has elapsed but the claimable timestamp has not yet passed.
     */
    function isInGracePeriod(address owner) external view returns (bool) {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }

        return _stateOf(vault) == VaultState.GracePeriod;
    }

    /**
     * @notice Returns the timestamp at which the grace period starts.
     * @param owner Vault owner.
     * @return Timestamp equal to `lastCheckIn + inactivityPeriod`.
     */
    function gracePeriodStartsAt(address owner) external view returns (uint256) {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }

        return vault.lastCheckIn + vault.inactivityPeriod;
    }

    /**
     * @notice Returns the timestamp at which inheritance becomes claimable.
     * @param owner Vault owner.
     * @return Timestamp equal to `lastCheckIn + inactivityPeriod + gracePeriod`.
     */
    function claimableAt(address owner) public view returns (uint256) {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }

        return vault.lastCheckIn + vault.inactivityPeriod + vault.gracePeriod;
    }

    /**
     * @notice Returns the remaining time until inheritance becomes claimable.
     * @param owner Vault owner.
     * @return Remaining seconds until `claimableAt(owner)`, or zero if already claimable.
     */
    function timeUntilClaimable(address owner) external view returns (uint256) {
        uint256 claimableTimestamp = claimableAt(owner);
        if (block.timestamp >= claimableTimestamp) {
            return 0;
        }

        return claimableTimestamp - block.timestamp;
    }

    /**
     * @notice Receives plain native USDC transfers and credits the sender's own vault.
     * @dev For third-party funding flows such as multisigs, routers, or relayers, use `depositUSDCFor(owner)`.
     */
    receive() external payable {
        _depositUSDCFor(msg.sender);
    }

    /**
     * @dev Credits native USDC to an existing vault after validating its lifecycle state.
     * @param owner Vault owner to credit.
     */
    function _depositUSDCFor(address owner) internal {
        Vault storage vault = _getExistingVault(owner);
        _revertIfFrozen(vault, owner);

        if (msg.value == 0) {
            revert ZeroAmount();
        }

        nativeUSDCBalances[owner] += msg.value;

        emit USDCDeposited(owner, msg.value, nativeUSDCBalances[owner]);
    }

    /**
     * @dev Validates heir authorization and activates inheritance for a claimable vault if needed.
     * @param owner Vault owner whose inheritance is being activated.
     */
    function _activateInheritance(address owner) internal {
        Vault storage vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }
        if (msg.sender != vault.heir) {
            revert Unauthorized();
        }

        if (!vault.claimed) {
            if (!_isClaimable(vault)) {
                revert VaultNotClaimable(owner);
            }

            vault.claimed = true;
            emit InheritanceActivated(owner, msg.sender, block.timestamp);
        }
    }

    /**
     * @dev Transfers the entire tracked native USDC balance of a vault to a receiver.
     * @param owner Vault owner whose native USDC balance is being claimed.
     * @param receiver Receiver of the native USDC payout.
     */
    function _claimUSDC(address owner, address receiver) internal {
        if (receiver == address(0)) {
            revert InvalidReceiver();
        }

        uint256 amount = nativeUSDCBalances[owner];
        if (amount == 0) {
            revert InsufficientBalance();
        }

        nativeUSDCBalances[owner] = 0;
        _sendNativeUSDC(receiver, amount);

        emit InheritanceUSDCClaimed(owner, msg.sender, receiver, amount);
    }

    /**
     * @dev Removes an empty vault and resets tracked-token lifecycle bookkeeping.
     * @param owner Vault owner whose vault is being removed.
     * @param caller Address performing the cleanup.
     * @param vault Storage pointer to the vault being removed.
     */
    function _disableVault(address owner, address caller, Vault storage vault) internal {
        if (nativeUSDCBalances[owner] != 0 || activeTokenCounts[owner] != 0) {
            revert AssetBalanceNotZero(owner);
        }

        if (!vault.claimed && caller != owner) {
            revert Unauthorized();
        }

        delete vaults[owner];
        delete _trackedTokens[owner];
        unchecked {
            _trackingEpochs[owner] += 1;
        }

        emit VaultDisabled(owner, caller);
    }

    /**
     * @dev Computes the current state of a vault using timestamps and the `claimed` flag.
     * @param vault Storage pointer to the vault.
     * @return Current logical vault state.
     */
    function _stateOf(Vault storage vault) internal view returns (VaultState) {
        if (vault.claimed) {
            return VaultState.Claimed;
        }

        uint256 inactiveAt = vault.lastCheckIn + vault.inactivityPeriod;
        if (block.timestamp <= inactiveAt) {
            return VaultState.Active;
        }

        uint256 claimableTimestamp = inactiveAt + vault.gracePeriod;
        if (block.timestamp <= claimableTimestamp) {
            return VaultState.GracePeriod;
        }

        return VaultState.Claimable;
    }

    /**
     * @dev Returns whether a vault has crossed its claimable timestamp and has not yet been activated.
     * @param vault Storage pointer to the vault.
     * @return True if the vault is claimable by the heir.
     */
    function _isClaimable(Vault storage vault) internal view returns (bool) {
        return !vault.claimed && block.timestamp > vault.lastCheckIn + vault.inactivityPeriod + vault.gracePeriod;
    }

    /**
     * @dev Loads an existing vault or reverts if the owner has none.
     * @param owner Vault owner.
     * @return vault Storage pointer to the existing vault.
     */
    function _getExistingVault(address owner) internal view returns (Vault storage vault) {
        vault = vaults[owner];
        if (!vault.exists) {
            revert VaultDoesNotExist(owner);
        }
    }

    /**
     * @dev Reverts if a vault has already had inheritance activated.
     * @param vault Storage pointer to the vault.
     * @param owner Vault owner used in the revert payload.
     */
    function _revertIfClaimed(Vault storage vault, address owner) internal view {
        if (vault.claimed) {
            revert VaultAlreadyClaimed(owner);
        }
    }

    /**
     * @dev Reverts if a vault is no longer mutable by its owner.
     * @param vault Storage pointer to the vault.
     * @param owner Vault owner used in revert payloads.
     */
    function _revertIfFrozen(Vault storage vault, address owner) internal view {
        if (vault.claimed) {
            revert VaultAlreadyClaimed(owner);
        }
        if (_isClaimable(vault)) {
            revert VaultClaimable(owner);
        }
    }

    /**
     * @dev Adds a token to the owner's tracked token list at most once per vault lifecycle epoch.
     * @param owner Vault owner.
     * @param token Token to register for view discovery.
     */
    function _trackToken(address owner, address token) internal {
        uint256 currentEpoch = _trackingEpochs[owner] + 1;
        if (_trackedTokenEpochs[owner][token] == currentEpoch) {
            return;
        }

        _trackedTokenEpochs[owner][token] = currentEpoch;
        _trackedTokens[owner].push(token);
    }

    /**
     * @dev Sends native USDC using a low-level call and bubbles a dedicated custom error on failure.
     * @param receiver Receiver of the native USDC transfer.
     * @param amount Native USDC amount to send.
     */
    function _sendNativeUSDC(address receiver, uint256 amount) internal {
        (bool success, ) = payable(receiver).call{value: amount}("");
        if (!success) {
            revert NativeUSDCTransferFailed();
        }
    }

    /**
     * @dev Validates inactivity and grace period bounds.
     * @param inactivityPeriod Proposed inactivity period in seconds.
     * @param gracePeriod Proposed grace period in seconds.
     */
    function _validatePeriods(uint256 inactivityPeriod, uint256 gracePeriod) internal pure {
        if (
            inactivityPeriod < MIN_INACTIVITY_PERIOD ||
            inactivityPeriod > MAX_INACTIVITY_PERIOD ||
            gracePeriod < MIN_GRACE_PERIOD ||
            gracePeriod > MAX_GRACE_PERIOD
        ) {
            revert InvalidPeriod();
        }
    }
}
