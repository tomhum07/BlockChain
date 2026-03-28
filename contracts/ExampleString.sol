// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract ExampleString {
    string public myString = unicode"Xin chào!";

    function setMyString (string memory _mystring) public {
        myString = _mystring;
    }
    function compareMyStrings (string memory _mystring) public view returns (bool) {
        return keccak256(abi.encodePacked(myString)) == keccak256(abi.encodePacked(_mystring));
    }
}
