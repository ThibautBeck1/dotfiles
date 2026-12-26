#!/usr/bin/env bash
# Update all skills. Every agent reads the same folder (~/agent-dotfiles/skills)
# through links made by install.sh, so there is nothing to copy.
# Usage: update-skills.sh [--dry-run]
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY=0; [[ "${1:-}" == "--dry-run" ]] && DRY=1

echo "== links"
"$REPO/scripts/install.sh" $( (( DRY )) && echo --dry-run )

echo "== pull repo"
(( DRY )) || "$REPO/scripts/sync-dotfiles.sh" || echo "  sync failed, continuing"

echo "== update skills installed from the web (skills.sh)"
if command -v npx >/dev/null; then
  if (( DRY )); then (cd "$HOME" && npx -y skills check) || true
  else (cd "$HOME" && npx -y skills update -g -y) || echo "  update failed, continuing"; fi
fi
echo "Changed skills show up in: git -C $REPO status"
