// SPDX-License-Identifier: UNLICENSED
// Test Contract for SimpleERC20
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {SimpleERC20} from "../src/ERC-20.sol";

contract SimpleERC20Test is Test {
    SimpleERC20 public token;

    function setUp() public {
        token = new SimpleERC20();
    }

    function testInitialSupply() public view {
        uint256 expectedSupply = 1_000_000 * 10 ** token.decimals();
        assertEq(token.totalSupply(), expectedSupply);
    }

    function testTransfer() public {
        address recipient = address(0x123);
        uint256 amount = 100 * 10 ** token.decimals(); // Transfer 100 tokens

        uint256 initialSenderBalance = token.balanceOf(address(this));
        uint256 initialRecipientBalance = token.balanceOf(recipient);

        token.transfer(recipient, amount);

        assertEq(token.balanceOf(address(this)), initialSenderBalance - amount);
        assertEq(token.balanceOf(recipient), initialRecipientBalance + amount);
    }

    function testApproveAndTransferFrom() public {
        address spender = address(0x456);
        address recipient = address(0x789);
        uint256 amount = 50 * 10 ** token.decimals(); // Approve and transfer 50 tokens

        token.approve(spender, amount);
        uint256 initialRecipientBalance = token.balanceOf(recipient);

        vm.prank(spender);
        token.transferFrom(address(this), recipient, amount);

        assertEq(token.balanceOf(recipient), initialRecipientBalance + amount);
    }

    function testAllowance() public {
        address spender = address(0x456);
        uint256 amount = 200 * 10 ** token.decimals(); // Approve 200 tokens

        token.approve(spender, amount);
        assertEq(token.allowance(address(this), spender), amount);
    }
}
