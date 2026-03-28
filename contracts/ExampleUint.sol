// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract ExampleUint {
    uint256 public myUint; // 0 -> (2^256)-1
    uint8 public myUint8 = 253; // 0 -> 255
    uint8 public myUint8EXP = 2**4; // ~ 16
    int public  myInt = -9; // -(2^255) -> (2^255)-1

    function setMyUint (uint256 _myuint) public {
        myUint = _myuint;
    }

    function incrementUint() public  {
        myUint++;
    }

    function incrementUint8() public  {
        myUint8++;
    }

    function incrementUint8EXP() public  {
        myUint8EXP++;
    }

    function decrementInt () public {
        myInt--;
    }
}
