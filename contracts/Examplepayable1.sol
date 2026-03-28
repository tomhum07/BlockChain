// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Examplepayable {
    uint public myStorageVariable;

    function getMyStorageVariable () public view returns (uint) {
        return myStorageVariable;
    }

    function getMultiplication (uint a, uint b) public pure returns (uint) {
        return a*b;
    }

    function setMyStorageVariable (uint _newvar) public returns (uint) {
        myStorageVariable = _newvar;
        return _newvar;
    }
}