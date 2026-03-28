//SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
contract EventExample {
 mapping(address => uint) public tokenBalance;
 //them event
event TokenSent( address _from, address _to, uint _amout );

 constructor() {
 tokenBalance[msg.sender] = 100;
 }
 function sendToken(address _to, uint _amount) public returns(bool) {
 require(tokenBalance[msg.sender] >= _amount, "Not enough tokens");
 tokenBalance[msg.sender] -= _amount;
 tokenBalance[_to] += _amount;
// emit event
emit TokenSent(msg.sender, _to, _amount);



 return true;
 }
}