// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC20/ERC20.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/access/Ownable.sol";

contract Hassan42 is ERC20, Ownable {
    constructor() ERC20("Hassan42", "H42") Ownable(msg.sender)
    {
        _mint(msg.sender, 1000000 * 10 ** 18 );
    }


    function myBalance () public view returns (uint256) 
    {
        return (balanceOf(msg.sender));
    }

    function mint(address account, uint256 value) public onlyOwner
    {
        _mint(account, value);
    }

    function burn(address account, uint256 value) public onlyOwner
    {
        _burn(account, value);
    }


}
