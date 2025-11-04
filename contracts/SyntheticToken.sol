// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract SyntheticToken is ERC20, Ownable {
    address public minter;

    constructor() ERC20("sS&P500", "SSP") Ownable(msg.sender) {}

    event MinterChanged(address oldMinter, address newMinter);

    modifier onlyMinter() {
        require(msg.sender == minter, "You don't have permission");
        _;
    }

    function setMinter(address _minter) external onlyOwner {
        require(_minter != address(0), "Setting to zero address");

        address oldMinter = minter;
        address newMinter = _minter;

        minter = _minter;

        emit MinterChanged(oldMinter, newMinter);
    }

    function mint(address _to, uint256 _amount) external onlyMinter {
        _mint(_to, _amount);
    }

    function burn(address _from, uint256 _amount) external onlyMinter {
        _burn(_from, _amount);
    }
}
