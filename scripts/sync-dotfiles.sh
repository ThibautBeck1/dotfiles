#!/usr/bin/env bash
# Safe daily pull: fast-forward only, and only when the tree is clean.
set -euo pipefail

REPO="${AGENT_DOTFILES:-$HOME/agent-dotfiles}"
LOCK="${TMPDIR:-/tmp}/agent-dotfiles-sync.lock"

exec 9>"$LOCK"
flock -n 9 || { echo "sync already running"; exit 0; }

cd "$REPO"
if [[ -n "$(git status --porcelain)" ]]; then
  echo "dirty tree, skipping pull"; exit 0
fi
git fetch --prune origin
git pull --ff-only origin main
