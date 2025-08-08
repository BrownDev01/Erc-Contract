// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "script/DeployOurToken.s.sol";
import {OurToken} from "src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

     address bob = makeAddr("bob");
     address alice = makeAddr("alice");
    

      uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

       vm.prank(msg.sender);
       
        ourToken.transfer(bob, STARTING_BALANCE);
    }
    function testBobBalance() public view{
        assertEq(STARTING_BALANCE, ourToken.balanceOf(bob));
    } 
    function testAllowancesWorks() public {
        uint256  initialAllowance = 1000;
      
      // Bob  approves  Alice to spend token on her behalf
       vm.prank(bob);
       ourToken.approve(alice, initialAllowance);


       uint256 transferAmount = 500;


       vm.prank(alice);
       ourToken.transferFrom(bob, alice, transferAmount);

       assertEq(ourToken.balanceOf(alice), transferAmount);
       assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);

}
   function testTransfer() public {
    uint256 amount = 1000;
    address receiver = address(0x1);

    // Transfer from bob who has tokens
    vm.prank(bob);
    ourToken.transfer(receiver, amount);
    assertEq(ourToken.balanceOf(receiver), amount);
    assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - amount);
   }
   function testBalanceAfterTransfer() public {
    uint256 amount = 1000;
     address receiver = address(0x1);
     uint256 initialBalance = ourToken.balanceOf(bob);
    vm.prank(bob);
    ourToken.transfer(receiver, amount);
    assertEq(ourToken.balanceOf(bob), initialBalance - amount);
   }
   function testTransferFrom() public{
    uint256 amount = 1000;
    address receiver = address(0x1);
    //Bob approves the test contract to spend his token
    vm.prank(bob);
    ourToken.approve(address(this), amount);

    // Test contract transfers from bob to receiver
    ourToken.transferFrom(bob, receiver, amount);
    assertEq(ourToken.balanceOf(receiver), amount);
   }
}