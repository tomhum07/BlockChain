// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Examplepayable {
    string public myString = "blockchain version 1";

    function updateString (string memory _newstring) public payable {
        if (msg.value == 1 ether) {
            myString = _newstring;
        } else {
            payable(msg.sender).transfer(msg.value);
        }
    }
}