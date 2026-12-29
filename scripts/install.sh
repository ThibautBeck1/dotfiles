#!/usr/bin/env bash
# Idempotent symlink installer. Usage: install.sh [--dry-run]
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY=0
[[ "${1:-}" == "--dry-run" ]] && DRY=1
STAMP="$(date +%Y%m%d-%H%M%S)"

run() { if (( DRY )); then echo "  [dry-run] $*"; else "$@"; fi; }

link() {
  local src="$1" dst="$2"
  [[ -e "$src" ]] || { echo "create $src"; run mkdir -p "$src"; }
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "ok     $dst"; return
  fi
  run mkdir -p "$(dirname "$dst")"
  if [[ -L "$dst" ]]; then
    echo "relink $dst (was -> $(readlink "$dst"))"; run rm "$dst"
  elif [[ -e "$dst" ]]; then
    echo "backup $dst -> $dst.bak.$STAMP"; run mv "$dst" "$dst.bak.$STAMP"
  fi
  echo "link   $dst -> $src"; run ln -s "$src" "$dst"
}

link "$REPO/instructions/GLOBAL.md" "$HOME/.claude/GLOBAL.md"
link "$REPO/skills"                 "$HOME/.claude/skills"
link "$REPO/agents"                 "$HOME/.claude/agents"
link "$REPO/instructions/GLOBAL.md" "$HOME/.gemini/GEMINI.md"   # Antigravity/Gemini global rules
link "$REPO/instructions/GLOBAL.md" "$HOME/.codex/AGENTS.md"    # Codex global rules
link "$REPO/skills"                 "$HOME/.agents/skills"   # Codex + skills.sh
link "$REPO/skills"                 "$HOME/.gemini/antigravity/skills"
link "$REPO/context"                "$HOME/.agent-context"
