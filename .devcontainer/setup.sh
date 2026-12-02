#!/usr/bin/env bash
# Codespaces setup: the wasm target plus a prebuilt Stellar CLI
# (a prebuilt binary takes seconds; `cargo install stellar-cli` takes ~10 minutes).
set -euo pipefail

STELLAR_CLI_VERSION="30.0.1"

rustup target add wasm32v1-none

case "$(uname -m)" in
  x86_64) arch="x86_64" ;;
  aarch64 | arm64) arch="aarch64" ;;
  *) echo "Unsupported CPU: $(uname -m)" >&2; exit 1 ;;
esac

mkdir -p "$HOME/.local/bin"
curl -fsSL "https://github.com/stellar/stellar-cli/releases/download/v${STELLAR_CLI_VERSION}/stellar-cli-${STELLAR_CLI_VERSION}-${arch}-unknown-linux-gnu.tar.gz" \
  | tar -xz -C "$HOME/.local/bin" stellar
stellar --version
