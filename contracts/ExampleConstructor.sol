// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract ExampleConstructor {
    address  public myAddress;

    constructor (address _myaddress) {
        myAddress = _myaddress;
    }

    function setMyAddress (address _myaddress) public {
        myAddress = _myaddress;
    }

    function setAddressToMsgSender () public {
        myAddress = msg.sender;
    }
}