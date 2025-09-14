# Sandooo

A sandwich bot

Medium articles WIP:
https://medium.com/@solidquant

Roadmap + expected release dates:
1. Opportunity detection (~1/28)
[100 Hours of Building a Sandwich Bot](https://medium.com/@solidquant/100-hours-of-building-a-sandwich-bot-a89235281da3)
2. Execution (~2/4)
[Let's See If our Sandwich Bot Really Works](https://medium.com/@solidquant/lets-see-if-our-sandwich-bot-really-works-9546c49059bd)
3. Update #1: Stablecoin sandwich (~2/18)
4. Update #2: Multiple sandwich bundling (~2/18)
[Adding Stablecoin Sandwiches and Group Bundling to improve our sandwich bot](https://medium.com/@solidquant/adding-stablecoin-sandwiches-and-group-bundling-to-improve-our-sandwich-bot-2037cf741f77)
5. Update #3: V3 implementation (~2/25)

☕ Follow me on Twitter:
https://twitter.com/solidquant

⚡️ Come join our Discord community to take this journey together:

[👨‍👩‍👦‍👦 Join the Solid Quant Discord Server!](https://discord.com/invite/e6KpjTQP98)

## Overview

Sandooo is a Rust-based research bot exploring Uniswap V2-style sandwiching with on-chain mempool streams, in-memory pool/token indexing, quick EVM simulation, and Flashbots-style bundle submission to multiple builders. It includes:

- High-throughput websocket streams for blocks and pending txs
- Lightweight on-the-fly pool discovery cache and token metadata cache
- Local EVM simulation via `foundry-evm-mini` + `revm`
- Multi-builder broadcast using `ethers-flashbots`
- A compact Solidity execution helper `Sandooo.sol`

## Quickstart

1) Install Rust and Foundry
```
curl -sSf https://sh.rustup.rs | sh -s -- -y
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

2) Configure environment

Copy `.env.example` to `.env` and fill values:
```
HTTPS_URL=...
WSS_URL=wss://mainnet.infura.io/ws/v3/<key>
BOT_ADDRESS=0x...
PRIVATE_KEY=0x...
IDENTITY_KEY=0x...
USE_ALERT=false
TELEGRAM_TOKEN=
TELEGRAM_CHAT_ID=
DEBUG=false
CHAIN_ID=1
FLASHBOTS_RELAY_URL=https://relay.flashbots.net
# comma-separated pairs name=url
BUILDER_URLS=flashbots=https://relay.flashbots.net,beaverbuild=https://rpc.beaverbuild.org
```

3) Build and run
```
cargo build --release
cargo run --release
```

The bot will:
- Subscribe to blocks and pending txs
- Extract V2 swap candidates via debug_trace_call
- Simulate frontrun/victim/backrun on a local EVM
- Optimize size, compute bribe, and broadcast to builders

## MEV-Boost and Builder Integration

This code uses `ethers-flashbots` to talk to builders/relays. You can configure:
- `FLASHBOTS_RELAY_URL` for the primary relay
- `BUILDER_URLS` for additional builders (e.g., Beaver, Titan, Builder0x69, Eden, etc.)

Both are parsed from `.env` and used by the `Executor`. If your environment supports MEV-Boost relays, point these URLs to your operator's relay endpoints.

## Strategy Roadmap

- Phase 1: V2 detection and simple size optimization (done)
- Phase 2: Stablecoin vs WETH grouping and multi-sandwich bundling (partial)
- Phase 3: Access list caching and warm-up heuristics
- Phase 4: V3 port and pool-tiered routing with gas-efficient calldata
- Phase 5: Latency and networking improvements, co-location, mempool filters
- Phase 6: Risk management, blacklists, honeypot detection
- Phase 7: Profit accounting and telemetry

## Development

- Run tests for the Solidity bot:
```
cd contracts
forge test -vv
```

- Re-generate caches incrementally on first run. Large scans can take time; initial runs populate CSV caches under `cache/`.

## Security and Legal

This repository is for research and education. Running MEV strategies on mainnet carries risk and may be subject to regulations. Use at your own risk and comply with local laws.