//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundMeTest is Test {
    FundMe fundMe;

    function setUp() external {
        address mockPriceFeed = address(
            0x694AA1769357215DE4FAC081bf1f309aDC325306
        );
        fundMe = new FundMe(mockPriceFeed);
    }

    function testMinimumDollarIsFive() public view {
        assertEq(fundMe.MINIMUM_USD(), 5e18);
    }

    function testOwnerIsMsgSender() public view {
        assertEq(fundMe.i_owner(), address(this));
    }

    /*function testFundUpdates() public {
        vm.deal(address(1), 1 ether);
        vm.prank(address(1));
        fundMe.fund{value: 1 ether}();
        assertEq(fundMe.s_addressToAmountFunded(address(1)), 1 ether);
    }*/

    function testOnlyOWnerCanWithdraw() public {
        vm.prank(address(1));
        vm.expectRevert();
        fundMe.withdraw();
    }

    function testPriceFeedVersionIsAccurate() public view {
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }
}
