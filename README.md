# Stellar Builders

Every period, Rise In builders check in here with one small Soroban contract,
its test, and the contract deployed on Stellar testnet. The Rise In check-in
bot merges each passing pull request automatically.

## Check in (about 10 minutes)

1. **Open your check-in task on Rise In.** It shows your folder
   (`periods/<period>/<your-github-username>/`) and the command for step 3.
2. **Open this repo in GitHub Codespaces** (green *Code* button → *Codespaces*),
   or fork it and work locally with Rust, the `wasm32v1-none` target
   (`rustup target add wasm32v1-none`) and the
   [Stellar CLI](https://developers.stellar.org/docs/tools/cli) v25.2 or newer installed.
3. **Run the command from your task**, for example:

   ```sh
   make checkin PERIOD=abc12345
   ```

   It creates your folder from `template/`, runs the tests, creates and funds a
   testnet account, deploys your contract and writes `checkin.json`.
   The first run only creates the folder: make the contract yours (the
   period's brief on Rise In says what to build), then run it again.
4. **Commit, push and open a pull request** to `main`.
5. **Paste the pull request link into your Rise In task** and submit.

Within 15 minutes the bot either merges it (your task is approved) or comments
what to fix. Push the fix to the same pull request; there's nothing to resubmit.

## Rules the bot checks

- Every changed file is inside **your own folder for that period**.
- At most 20 files and 3,000 added lines; only `.rs`, `.toml`, `.json`, `.md`, `.lock` files.
- The `checkin` workflow (build + tests) passes.
- `checkin.json` names a contract that **exists on Stellar testnet**.
- The pull request is opened by the GitHub account connected to your Rise In profile.
- One check-in per period.
- A security scan of your files is clean.

Write the code yourself. Copied or generated filler is reviewed and can cost you
the period's rewards.

## Maintainers (Rise In)

- Default branch `main`, protected: require the `checkin` status check, allow
  **merge commits** (the bot merges with a merge commit so each builder's own
  commits and dates are kept), no direct pushes.
- Actions → General → *Fork pull request workflows*: require approval only for
  first-time contributors **new to GitHub**, so builders' checks run without a
  maintainer clicking "approve".
- The bot's token (`STARTER_REPO_GITHUB_TOKEN`) is fine-grained to this repo:
  Contents, Pull requests and Issues read/write (merges and comments),
  Commit statuses and Metadata read. Fine-grained tokens have no Checks
  permission: the bot reads the `checkin` result through public-repo access,
  so **keep this repo public**.
- Never add workflows that use `pull_request_target` or secrets.
