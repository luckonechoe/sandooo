#!/usr/bin/env bash
set -euo pipefail

export RUST_LOG=${RUST_LOG:-info}

if [ -f .env ]; then
  set -a
  source ./.env
  set +a
fi

export PATH=/usr/local/cargo/bin:$PATH

cargo run --release
