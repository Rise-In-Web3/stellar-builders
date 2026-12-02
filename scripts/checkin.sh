#!/usr/bin/env bash
# make checkin PERIOD=<period id from your Rise In task>
#
# 1. creates periods/<PERIOD>/<your GitHub username>/ from template/ (once)
# 2. runs the contract's tests
# 3. creates and funds a testnet account named "checkin" (once)
# 4. builds and deploys the contract to Stellar testnet
# 5. writes the contract ID into checkin.json
#
# Then: commit, push and open a pull request. Paste its link into the task.
set -euo pipefail

PERIOD="${PERIOD:-${1:-}}"
if [[ -z "$PERIOD" ]]; then
  echo "Usage: make checkin PERIOD=<period id shown on your Rise In task>" >&2
  exit 1
fi
if [[ ! "$PERIOD" =~ ^[A-Za-z0-9_-]+$ ]]; then
  echo "PERIOD should look like the id on your task (letters, digits, - or _)." >&2
  exit 1
fi

# Your GitHub username: Codespaces sets GITHUB_USER; otherwise ask gh or git.
LOGIN="${GITHUB_USER:-}"
if [[ -z "$LOGIN" ]] && command -v gh >/dev/null 2>&1; then
  LOGIN="$(gh api user --jq .login 2>/dev/null || true)"
fi
if [[ -z "$LOGIN" ]]; then
  LOGIN="$(git config --get github.user || true)"
fi
if [[ -z "$LOGIN" ]]; then
  echo "Could not tell your GitHub username. Run: git config --global github.user <your-username>" >&2
  exit 1
fi

DIR="periods/${PERIOD}/${LOGIN}"
if [[ ! -d "$DIR" ]]; then
  mkdir -p "$DIR"
  cp -R template/. "$DIR/"
  echo "Created $DIR from template/. Make the contract yours, then run this again."
fi

cd "$DIR"
echo "→ Running tests"
cargo test --quiet

echo "→ Preparing the testnet account \"checkin\""
if ! stellar keys address checkin >/dev/null 2>&1; then
  stellar keys generate checkin --network testnet --fund
fi

echo "→ Building"
stellar contract build
WASM="$(ls target/wasm32*/release/*.wasm | head -1)"

echo "→ Deploying to testnet"
CONTRACT_ID="$(stellar contract deploy --wasm "$WASM" --source checkin --network testnet | tail -1)"
if [[ ! "$CONTRACT_ID" =~ ^C[A-Z2-7]{55}$ ]]; then
  echo "Deploy did not return a contract ID: $CONTRACT_ID" >&2
  exit 1
fi

printf '{\n  "contractId": "%s",\n  "network": "testnet"\n}\n' "$CONTRACT_ID" > checkin.json
echo
echo "✓ Deployed $CONTRACT_ID and wrote $DIR/checkin.json"
echo "Next: git add $DIR && git commit -m \"Check-in ${PERIOD}\" && git push, then open a pull request."
