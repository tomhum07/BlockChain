// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract ExampleControlFlow {
    uint256[] public numbers;
    function checkValue (uint256 _value) public pure returns (string memory) {
        // số lơn hơn 100, return "số lơn hơn 100"
        // số bằng 100
        // ngược lại số nhỏ hơn 100

        if (_value > 100) {
            return unicode"Số lớn hơn 100";
        } else if (_value == 100) {
            return unicode"Số bằng 100";
        } else {
            return unicode"Số nhỏ hơn 100";
        }
    }

    // kiểm tra số chẵn
    function isEven (uint _numbers) public pure returns (string memory) {
        return _numbers %2 == 0 ? unicode"là số chẵn" : unicode"là số lẻ";
    }

    // tổng các số trong mảng for
    function sumArray () public view returns (uint256) {
        uint256 sum = 0;
        for (uint256 i = 0; i <= numbers.length - 1; i++){
            sum += numbers[i];
        }
        return sum;
    }

    function addNumbers (uint256 _number) public {
        numbers.push(_number);
    }
}
