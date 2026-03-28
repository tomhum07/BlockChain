//SPDX-License-Identifier: MIT
pragma solidity ^0.5.15;

contract Mycontract {
    uint public myUint = 9;
    function setUint(uint _myUint) public {
        myUint = _myUint;
    }
}