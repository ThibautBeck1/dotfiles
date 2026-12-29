#!/usr/bin/env bash
# Safe daily pull: fast-forward only, and only when the tree is clean.
set -euo pipefail

REPO="${AGENT_DOTFILES:-$HOME/agent-dotfiles}"
LOCK="${TMPDIR:-/tmp}/agent-dotfiles-sync.lock"

# mkdir is atomic on macOS and Linux (flock is missing on macOS)
mkdir "$LOCK" 2>/dev/null || { echo "sync already running"; exit 0; }
trap 'rmdir "$LOCK"' EXIT

cd "$REPO"
if [[ -n "$(git status --porcelain)" ]]; then
  echo "dirty tree, skipping pull"; exit 0
fi
git fetch --prune origin
git pull --ff-only origin main
