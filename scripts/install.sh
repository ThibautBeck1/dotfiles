#!/usr/bin/env bash
# One installer for macOS and Linux: shell tools, fonts, symlinks, VS Code.
# Idempotent, so it also runs after every git pull (.githooks/post-merge).
# Usage: install.sh [--dry-run]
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

MAC=0; [[ "$(uname)" == Darwin ]] && MAC=1

# --- Shell: oh-my-zsh, powerlevel10k, plugins (only cloned when missing)
clone() { [[ -d "$2" ]] || { echo "clone  $1"; run git clone -q --depth=1 "$1" "$2"; }; }
clone https://github.com/ohmyzsh/ohmyzsh.git                   "$HOME/.oh-my-zsh"
CUSTOM="$HOME/.oh-my-zsh/custom"
clone https://github.com/romkatv/powerlevel10k.git             "$CUSTOM/themes/powerlevel10k"
clone https://github.com/zsh-users/zsh-autosuggestions.git     "$CUSTOM/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$CUSTOM/plugins/zsh-syntax-highlighting"

# --- Fonts: MesloLGS NF (terminal), Hack Nerd Font (VS Code)
if (( MAC )); then FONTS="$HOME/Library/Fonts"; else FONTS="$HOME/.local/share/fonts"; fi
run mkdir -p "$FONTS"
for style in Regular Bold Italic "Bold Italic"; do
  f="MesloLGS NF $style.ttf"
  [[ -f "$FONTS/$f" ]] || { echo "font   $f"; run curl -fsSL -o "$FONTS/$f" "https://github.com/romkatv/powerlevel10k-media/raw/master/${f// /%20}"; }
done
if ! ls "$FONTS"/HackNerdFont-* >/dev/null 2>&1; then
  echo "font   Hack Nerd Font"
  if (( ! DRY )); then
    tmp="$(mktemp -d)"
    curl -fsSL -o "$tmp/Hack.zip" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip
    unzip -qo "$tmp/Hack.zip" 'HackNerdFont-*.ttf' -d "$FONTS"; rm -rf "$tmp"
  fi
fi
(( MAC || DRY )) || ! command -v fc-cache >/dev/null || fc-cache -f "$FONTS" >/dev/null 2>&1 || true

# --- Symlinks
link "$REPO/instructions/GLOBAL.md" "$HOME/.claude/GLOBAL.md"
link "$REPO/skills"                 "$HOME/.claude/skills"
link "$REPO/agents"                 "$HOME/.claude/agents"
link "$REPO/instructions/GLOBAL.md" "$HOME/.gemini/GEMINI.md"   # Antigravity/Gemini global rules
link "$REPO/instructions/GLOBAL.md" "$HOME/.codex/AGENTS.md"    # Codex global rules
link "$REPO/skills"                 "$HOME/.agents/skills"   # Codex + skills.sh
link "$REPO/skills"                 "$HOME/.gemini/antigravity/skills"
link "$REPO/context"                "$HOME/.agent-context"
link "$REPO/shell/zshrc"            "$HOME/.zshrc"
link "$REPO/shell/p10k.zsh"         "$HOME/.p10k.zsh"

if (( MAC )); then VSC="$HOME/Library/Application Support/Code/User"; else VSC="$HOME/.config/Code/User"; fi
link "$REPO/vscode/settings.json"   "$VSC/settings.json"
link "$REPO/vscode/keybindings.json" "$VSC/keybindings.json"

# --- VS Code extensions (installs only the missing ones; never uninstalls)
if command -v code >/dev/null; then
  have="$(code --list-extensions | tr A-Z a-z)"
  while read -r ext; do
    [[ -n "$ext" ]] && ! grep -qx "$(tr A-Z a-z <<<"$ext")" <<<"$have" && { echo "ext    $ext"; run code --install-extension "$ext" >/dev/null; }
  done < "$REPO/vscode/extensions.txt"
fi

# --- Run this script again after every pull
run git -C "$REPO" config core.hooksPath .githooks
