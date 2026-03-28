// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;


contract BaiTap {
    address public ownerAddress;

    string public message;

    uint256 public count;

    constructor() {
        ownerAddress = msg.sender;
        count = 0;
    }

    function updateMessage(string memory _newMessage) public {
        //require(msg.sender == ownerAddress, "Loi: Ban khong phai la nguoi deploy contract nay!");
        message = _newMessage;
        count++;
    }

}

