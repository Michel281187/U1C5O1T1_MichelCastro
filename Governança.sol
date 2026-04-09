// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Governanca {

    struct Proposta {
        string descricao;
        uint votos;
    }

    Proposta[] public propostas;

    function criarProposta(string memory descricao) public {
        propostas.push(Proposta(descricao, 0));
    }

    function votar(uint id) public {
        propostas[id].votos++;
    }

    function verProposta(uint id) public view returns (string memory, uint) {
        return (propostas[id].descricao, propostas[id].votos);
    }
}