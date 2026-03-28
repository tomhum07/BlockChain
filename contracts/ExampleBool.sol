// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract ExampleBool {
    bool public myBool;

    function setMyBool (bool _mybool) public {
        myBool = _mybool;
    }
}