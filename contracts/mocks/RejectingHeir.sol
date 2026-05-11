// SPDX-License-Identifier: GPL-3.0-only
pragma solidity ^0.8.24;

interface IInheritanceVault {
    function claimInheritance(address owner) external;
    function claimETH(address owner, address receiver) external;
    function claimToken(address owner, address token, address receiver) external;
}

contract RejectingHeir {
    function claimInheritance(address vault, address owner) external {
        IInheritanceVault(vault).claimInheritance(owner);
    }

    function claimETHTo(address vault, address owner, address receiver) external {
        IInheritanceVault(vault).claimETH(owner, receiver);
    }

    function claimTokenTo(address vault, address owner, address token, address receiver) external {
        IInheritanceVault(vault).claimToken(owner, token, receiver);
    }

    receive() external payable {
        revert("reject-eth");
    }
}
