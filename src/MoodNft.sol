// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract MoodNft is ERC721{
    enum NFTState {
        HAPPY,
        SAD
    }

    uint256 private s_tokenCounter;
    string private s_sadSvgUri;
    string private s_happySvgUri;

    mapping(uint256 => NFTState) private s_tokenIdToMood;

    constructor(
        string memory sadSvgImageUri,
        string memory happySvgImageUri) 
        ERC721("Mood NFT", "MN"){
            s_tokenCounter = 0;
            s_sadSvgUri = sadSvgImageUri;
            s_happySvgUri = happySvgImageUri;
        }
    function mintNft() public{
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenCounter++;
    }
    function _baseURI() internal pure override returns(string memory){
        return "data:application/json;base64,";
    }
    function tokenURI(uint256 tokenId) public view override returns (string memory){
        string memory imageURI;
        if(s_tokenIdToMood[tokenId]==NFTState.HAPPY){
            imageURI = s_happySvgUri;
        }
        else{
            imageURI = s_sadSvgUri;
        }
        return string(
            abi.encodePacked(
                _baseURI(),
                Base64.encode(
                    bytes( // bytes casting actually unnecessary as 'abi.encodePacked()' returns a bytes
                        abi.encodePacked(
                            '{"name":"',
                            name(), // You can add whatever name here
                            '", "description":"An NFT that reflects the mood of the owner, 100% on Chain!", ',
                            '"attributes": [{"trait_type": "moodiness", "value": 100}], "image":"',
                            imageURI,
                            '"}'
                        )
                    )
                )
            )
        );
    }
}
