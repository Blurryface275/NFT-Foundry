// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Test} from "forge-std/Test.sol";
import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";
import {BasicNft} from "../src/BasicNft.sol";

contract basicNftTest is Test{
    DeployBasicNft public deployer;
    BasicNft public basicNft;

    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testNameIsCorrect() public view{
        string memory expectedName = "Dogie";
        string memory actualName = basicNft.name();
        // This way gonna return an error, because in Solidity string is an array of bytes
        // assert(expectedName == actualName);

        // Solution :
        // Hash first, compare then
        assert(keccak256(abi.encodePacked(expectedName))
        == keccak256(abi.encodePacked(actualName))
        );
    }

        address public USER = makeAddr("user");
        string public constant PUG = "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";
    function testCanMintAndHaveABalance() public{
        vm.prank(USER);
        basicNft.mintNft(PUG);

        assert(basicNft.balanceOf(USER) == 1);
        assert(
            keccak256(abi.encodePacked(PUG))==
            keccak256(abi.encodePacked(basicNft.tokenURI(0)))
        );

        // We check balanceOf(USER) == 1 -> user already have 1 NFT after mint it
        // tokenURI(0) == PUG -> Token ID 0 have a correct URI (equal as PUG which the user mint before)
    }
}