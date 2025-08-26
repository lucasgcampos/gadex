// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import {ERC721Burnable} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract Gadex is ERC721URIStorage, ERC721Burnable, Ownable {

    uint256 private _nextId = 1;
    mapping(bytes32 => uint256) public itemIdToTokenId;

    event ItemTokenized(
        uint256 indexed tokenId,
        address indexed to,
        string itemId,
        string tokenUri
    );

    constructor() ERC721("Gadex", "GDX") Ownable(msg.sender) {
    
    }

    function mintItem(
        address to,
        string calldata itemId,
        string calldata tokenUri
    ) external onlyOwner returns (uint256 tokenId) {
        bytes32 key = keccak256(abi.encodePacked(itemId));
        require(itemIdToTokenId[key] == 0, "Item already tokenized");

        tokenId = _nextId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, tokenUri);
        itemIdToTokenId[key] = tokenId;

        emit ItemTokenized(tokenId, to, itemId, tokenUri);
    }

    function tokenURI(uint256 tokenId) public view override(ERC721, ERC721URIStorage) returns (string memory) {
        return super.tokenURI(tokenId);
    }

    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
