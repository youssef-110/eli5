#!/usr/bin/env bash
# Install the eli5 skill for Claude Code and/or Codex.
#   ./install.sh            both
#   ./install.sh claude     Claude Code only  (~/.claude/skills/eli5)
#   ./install.sh codex      Codex only        (~/.agents/skills/eli5)
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/eli5"
TARGET="${1:-both}"

install_to() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "$SRC" "$dest"
  echo "Installed eli5 -> $dest"
}

case "$TARGET" in
  claude) install_to "$HOME/.claude/skills/eli5" ;;
  codex)  install_to "$HOME/.agents/skills/eli5" ;;
  both)   install_to "$HOME/.claude/skills/eli5"; install_to "$HOME/.agents/skills/eli5" ;;
  *) echo "Usage: $0 [claude|codex|both]" >&2; exit 1 ;;
esac

echo "Restart Claude Code / Codex so they pick up the skill."
