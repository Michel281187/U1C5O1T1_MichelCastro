// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
Smart Contract de Staking com simulação de oráculo.

- Permite que usuários depositem tokens (stake)
- Permite sacar os tokens (withdraw)
- Simula consulta de preço externo (oráculo)

Conceitos aplicados:
- EVM (Ethereum Virtual Machine)
- Gas (custo de execução)
- Interação entre contratos (ERC20)
- Segurança com require()
- Eventos para rastreamento
*/

// Interface básica do ERC20
interface IERC20 {
    function transferFrom(address from, address to, uint amount) external returns (bool);
    function transfer(address to, uint amount) external returns (bool);
}

contract Staking {

    // Token que será utilizado no staking
    IERC20 public token;

    // Mapeamento de saldo de cada usuário
    mapping(address => uint) public saldo;

    // Eventos (registro na blockchain)
    event Staked(address usuario, uint valor);
    event Withdraw(address usuario, uint valor);

    /*
    Constructor:
    Define qual token será utilizado no contrato.
    */
    constructor(address _token) {
        token = IERC20(_token);
    }

    /*
    Função de Stake:
    O usuário deposita tokens no contrato.

    - Usa transferFrom (necessita approve antes)
    - Armazena o saldo do usuário
    */
    function stake(uint amount) public {
        require(amount > 0, "Valor invalido");

        token.transferFrom(msg.sender, address(this), amount);
        saldo[msg.sender] += amount;

        emit Staked(msg.sender, amount);
    }

    /*
    Função de Withdraw:
    Permite sacar os tokens depositados.
    */
    function withdraw() public {
        uint valor = saldo[msg.sender];
        require(valor > 0, "Nada para sacar");

        saldo[msg.sender] = 0;
        token.transfer(msg.sender, valor);

        emit Withdraw(msg.sender, valor);
    }

    /*
    Simulação de Oráculo:
    Retorna um valor fixo representando o preço do ETH.
    Em ambiente real, seria integrado com Chainlink.
    */
    function getPrecoETH() public pure returns (uint) {
        return 3000;
    }

    /*
    Conceito de Gas:
    Gas é a taxa paga para executar operações na rede Ethereum.
    Cada função executada consome gas, representando custo computacional.
    */

    /*
    Conceito de EVM:
    A Ethereum Virtual Machine (EVM) é o ambiente onde os smart contracts são executados.
    Ela garante segurança, descentralização e imutabilidade do código.
    */

    /*
    Diferença para sistemas tradicionais:
    Smart contracts são executados de forma descentralizada,
    sem necessidade de intermediários, garantindo transparência.
    */

    /*
    Caso de uso real:
    Este contrato pode ser utilizado em plataformas DeFi,
    onde usuários depositam tokens para obter recompensas ou participar de protocolos financeiros.
    */
}