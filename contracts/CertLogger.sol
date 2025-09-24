// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertLogger {
    struct Activity {
        uint256 userid;
        string eventType;
        uint256 timecreated;
        address logger;
    }

    mapping(uint256 => Activity) public activities;

    event ActivityLogged(uint256 userid, string eventType, uint256 timecreated, address logger);

    function logActivity(uint256 userid, string memory eventType, uint256 timecreated) public {
        activities[userid] = Activity(userid, eventType, timecreated, msg.sender);
        emit ActivityLogged(userid, eventType, timecreated, msg.sender);
    }

    function getActivity(uint256 userid) public view returns (uint256, string memory, uint256, address) {
        Activity memory act = activities[userid];
        return (act.userid, act.eventType, act.timecreated, act.logger);
    }
}
