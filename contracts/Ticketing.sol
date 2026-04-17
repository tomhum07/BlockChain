// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TicketingSolution{

    uint8 constant private _VALID = 1;
    uint8 constant private _BURNED = 2;
    uint8 constant private _DELETED = 3;

    struct User {
        uint[] ticketIds;//các vé mà user này sở hữu;
        bool _is;
    }
    uint[] tickets;

    mapping(uint => uint) mapTicketIdToUserId;
    mapping(uint => uint8) mapTicketIdToTicketState;
    mapping(uint => User) mapUserIdToUser;

    function _assignTicketToUser(uint _ticketId, uint _userId) private {
        mapTicketIdToUserId[_ticketId] = _userId;
        User storage user= mapUserIdToUser[_userId];
        if (!user._is) {user._is = true;}
        user.ticketIds.push(_ticketId);
    }
    function injectTicket(uint _ticketId, uint _userId ) public {
        tickets.push(_ticketId);
        mapTicketIdToTicketState[_ticketId]=_VALID;
        _assignTicketToUser(_ticketId, _userId);
    }

}