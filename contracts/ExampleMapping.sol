// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract ExampleMapping {
    mapping (uint => bool) public myMapping;
    mapping (address => bool) public mappingAddressBool;
    
    function setValue (uint _index) public {
        myMapping[_index] = true;
    }

    function setMyAddressToTrue () public {
        mappingAddressBool[msg.sender] = true;
    }
}