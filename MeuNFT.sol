// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract MeuNFT is ERC721 {

    uint public contador;

    constructor() ERC721("MeuNFT", "MNFT") {}

    function mint() public {
        _safeMint(msg.sender, contador);
        contador++;
    }
}