// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract ExampleMappingwithdraw {
    mapping (address => uint) public balanceReceived;
     
    function sendMoney () public payable {
        // chỉ có msg.sender gửi
        balanceReceived[msg.sender] += msg.value;
    }

    function getBalances () public view returns (uint) {
        return address(this).balance;
    }

    function withdrawAllMoney (address payable _to) public {
        // chỉ có msg.sender mới rút được
        uint balanceToSendOut = balanceReceived[msg.sender];
        balanceReceived[msg.sender] = 0;
        _to.transfer(balanceToSendOut);
    }
}