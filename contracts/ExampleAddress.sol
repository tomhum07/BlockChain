// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract ExampleAddress {
    address public myAddress;

    function setMyAddress (address _myaddress) public {
        myAddress = _myaddress;
    }

    function getAddressBalence () public view returns (uint) {
        return myAddress.balance;
    }
}
