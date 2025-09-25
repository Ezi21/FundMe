## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

-   **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
-   **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
-   **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
-   **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```

Learning entries
```shell
forge test --mt testPriceFeedVersionIsAccurate -vvvv --fork-url $SEPOLIA_RPC_URL
```
is to run a specific test for just "testPriceFeedVersionIsAccurate". A .env file was used in this process. This is a unit and fork test.
I observed that before running the test specified in lone 70. You must first run

```shell
source .env
```
To load the variable into current shell session
then run;

```shell
echo $SEPOLIA_RPC_URL
``` 
To confirm the variable indeed exists. After doing so DO NOT CLEAR TERMINAL, then run the test. If you don't want to keep sourcing all the time a cleaner option would be to permanently export in your shell config.

Try as much as possible to reduce hardcoding addresses
Refactoring helps keep your code maintainable