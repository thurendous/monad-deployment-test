// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console2} from "forge-std/Script.sol";
import {Token} from "src/token.sol";

contract DeployToken is Script {
    function run() external returns (Token deployed) {
        // Read env vars or use defaults
        string memory name_ = vm.envOr("TOKEN_NAME", string("MyToken"));
        string memory symbol_ = vm.envOr("TOKEN_SYMBOL", string("MTK"));

        // Initial supply with decimals awareness left to caller (pass raw units)
        uint256 initialSupply = vm.envOr("TOKEN_INITIAL_SUPPLY", uint256(1_000_000 ether));

        vm.startBroadcast();
        address owner = vm.envOr("TOKEN_OWNER", tx.origin);
        console2.log("Owner:", owner);
        deployed = new Token(name_, symbol_, initialSupply, owner);
        vm.stopBroadcast();

        console2.log("Token deployed at:", address(deployed));
        return deployed;
    }
}
