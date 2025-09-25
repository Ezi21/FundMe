//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";

contract DepoyFundMe is Script {
    function run() external {
        vm.startBroadcast();
        new FundMe(msg.sender); // Pass the required constructor argument
        vm.stopBroadcast();
    }
}
