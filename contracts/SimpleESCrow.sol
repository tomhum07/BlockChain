//SPDX-License-Identifier: MIT
 
pragma solidity ^0.8.20;

contract Escrow{
    address public buyer;
    address public seller;
    uint public amount; // tiền ký quỹ

    enum State {
        AWAITING_PAYMENT,
        AWAITING_DELIVERY,
        COMPLETE,
        REFUNDED
    }
    State public  currentState;

    constructor(address _seller){
        buyer =msg.sender;
        seller=_seller;
        currentState = State.AWAITING_PAYMENT;
    }

    modifier onlybuyer(){
        require(msg.sender ==buyer, "only buyer allowed!!");
        _;
    }

    modifier onlySellerr(){
        require(msg.sender ==seller, "only seller allowed!!");
        _;
    }

    modifier inState(State expectedState){
        require(currentState ==expectedState, "Invalid state");
        _;
    }

//function deposit() buyer gửi tiền vào smart contract để ký quỹ, trang thái lúc này State.AWAITING_PAYMENT
    function deposit() external payable onlybuyer inState(State.AWAITING_PAYMENT){
        amount=msg.value;
        currentState = State.AWAITING_DELIVERY;
    }
//function confirmDelivery() buyer xác nhận đã nhận hàng trang thái lúc này State.COMPLETE
    function confirmDelivery() external onlybuyer inState(State.AWAITING_DELIVERY){
        (bool sent, ) = seller.call{value: amount}("");
        require(sent, "Failed to send Ether");
        currentState = State.COMPLETE;
    }

//function refund() buyer không nhận được hàng, tiền sẽ trả về cho người mua, State.REFUNDED
    function refund() external onlySellerr inState(State.AWAITING_DELIVERY){
        (bool sent, ) = buyer.call{value: amount}("");
        require(sent, "Failed to send Ether");
        currentState = State.REFUNDED;
    }






    // define các event để lấy Log cho các function ghi.

}
