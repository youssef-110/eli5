#!/usr/bin/env bash
# Install the eli5 skill for Claude Code and/or Codex.
#   ./install.sh                 both
#   ./install.sh claude          Claude Code only  (~/.claude/skills/eli5)
#   ./install.sh codex           Codex only        (~/.agents/skills/eli5)
#   ./install.sh codex --lean    Codex, explicit-only: the skill stays out of
#                                Codex's context and one line in AGENTS.md
#                                loads it when you say "ELI5" or similar.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/eli5"
TARGET="both"
LEAN=0
for arg in "$@"; do
  case "$arg" in
    claude|codex|both) TARGET="$arg" ;;
    --lean) LEAN=1 ;;
    *) echo "Usage: $0 [claude|codex|both] [--lean]" >&2; exit 1 ;;
  esac
done

CODEX_DIR="$HOME/.agents/skills/eli5"
AGENTS_MD="${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
TRIGGER="When the user says ELI5, \"explain like I'm <age>\", asks for an ELI5 or simpler version of something, or asks to explain something to a specific person or audience, read and follow \`$CODEX_DIR/SKILL.md\` (open its references only when needed)."

install_to() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "$SRC" "$dest"
  echo "Installed eli5 -> $dest"
}

make_lean() {
  printf 'policy:\n  allow_implicit_invocation: false\n' >> "$CODEX_DIR/agents/openai.yaml"
  mkdir -p "$(dirname "$AGENTS_MD")"
  touch "$AGENTS_MD"
  if ! grep -q "skills/eli5/SKILL.md" "$AGENTS_MD"; then
    printf '%s\n' "$TRIGGER" >> "$AGENTS_MD"
    echo "Added eli5 trigger line to $AGENTS_MD"
  fi
  echo "Codex: eli5 is explicit-only (\$eli5) and loads from AGENTS.md on trigger words."
}

case "$TARGET" in
  claude) install_to "$HOME/.claude/skills/eli5" ;;
  codex)  install_to "$CODEX_DIR" ;;
  both)   install_to "$HOME/.claude/skills/eli5"; install_to "$CODEX_DIR" ;;
esac
if [ "$LEAN" = 1 ] && [ "$TARGET" != claude ]; then make_lean; fi

echo "Restart Claude Code / Codex so they pick up the skill."
