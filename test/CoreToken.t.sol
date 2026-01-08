// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {CoreToken} from "../src/CoreToken.sol";

contract CoreTokenTest is Test {
    CoreToken public token;
    address public owner;
    address public user1;
    address public user2;

    function setUp() public {
        owner = address(this);
        user1 = address(0x1);
        user2 = address(0x2);
        token = new CoreToken();
    }

    function test_InitialSupply() public view {
        assertEq(token.totalSupply(), 1_000_000 * 10**18);
    }

    function test_DeployerBalance() public view {
        assertEq(token.balanceOf(owner), 1_000_000 * 10**18);
    }

    function test_NameAndSymbol() public view {
        assertEq(token.name(), "Core Token");
        assertEq(token.symbol(), "MPT");
    }

    function test_Transfer() public {
        uint256 amount = 100 * 10**18;
        token.transfer(user1, amount);
        assertEq(token.balanceOf(user1), amount);
        assertEq(token.balanceOf(owner), 1_000_000 * 10**18 - amount);
    }

    function test_RevertWhen_TransferMoreThanBalance() public {
        vm.prank(user1);
        vm.expectRevert();
        token.transfer(user2, 1 * 10**18);
    }

    function test_ApproveAndTransferFrom() public {
        uint256 amount = 100 * 10**18;
        token.approve(user1, amount);
        assertEq(token.allowance(owner, user1), amount);
        
        vm.prank(user1);
        token.transferFrom(owner, user2, amount);
        assertEq(token.balanceOf(user2), amount);
        assertEq(token.allowance(owner, user1), 0);
    }

    function test_OnlyOwnerCanMint() public {
        uint256 mintAmount = 1000 * 10**18;
        token.mint(user1, mintAmount);
        assertEq(token.balanceOf(user1), mintAmount);
        assertEq(token.totalSupply(), 1_000_000 * 10**18 + mintAmount);
    }

    function test_RevertWhen_NonOwnerCannotMint() public {
        vm.prank(user1);
        vm.expectRevert();
        token.mint(user2, 1000 * 10**18);
    }

    function testFuzz_Transfer(uint256 amount) public {
        amount = bound(amount, 0, token.balanceOf(owner));
        token.transfer(user1, amount);
        assertEq(token.balanceOf(user1), amount);
    }

    function testFuzz_Mint(address to, uint256 amount) public {
        vm.assume(to != address(0));
        amount = bound(amount, 0, 1_000_000_000 * 10**18);
        
        uint256 supplyBefore = token.totalSupply();
        token.mint(to, amount);
        
        assertEq(token.totalSupply(), supplyBefore + amount);
    }
}
