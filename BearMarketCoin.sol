// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/security/Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title Bear Market Coin (BRMR)
/// @notice Simple ERC20 with burnable + pausable + ownable
contract BearMarketCoin is ERC20, ERC20Burnable, Pausable, Ownable {
    /// @param initialSupply supply in smallest units (e.g., 1e18 == 1 token if decimals=18)
    constructor(uint256 initialSupply) ERC20("Bear Market Coin", "BRMR") {
        _mint(msg.sender, initialSupply);
    }

    /// @notice pause token transfers (only owner)
    function pause() external onlyOwner {
        _pause();
    }

    /// @notice unpause token transfers (only owner)
    function unpause() external onlyOwner {
        _unpause();
    }

    /// @dev ensure pauses affect transfers, minting and burning are allowed only when not paused
    function _beforeTokenTransfer(address from, address to, uint256 amount)
        internal
        override
    {
        super._beforeTokenTransfer(from, to, amount);
        require(!paused(), "ERC20Pausable: token transfer while paused");
    }

    // optional: owner can mint later by adding a mint function if you want
    // function mint(address to, uint256 amount) external onlyOwner {
    //     _mint(to, amount);
    // }
}
