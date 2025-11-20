// SPDX-License-Identifier: UNLICENSED
// Deployment Script for SimpleERC20
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {SimpleERC20} from "../src/ERC-20.sol";

contract SimpleERC20Script is Script {
    SimpleERC20 public token;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        token = new SimpleERC20();

        vm.stopBroadcast();
    }
}
