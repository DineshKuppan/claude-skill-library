#!/usr/bin/env bash
# Symlink every skill in this library into ~/.claude/skills so Claude Code can use them as /<name>.
# Usage: ./install.sh           (install / refresh)
#        ./install.sh --remove  (remove the symlinks this script created)
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills"
mkdir -p "$DEST"
for skill in "$SRC"/0*/*/SKILL.md; do
  dir="$(dirname "$skill")"; name="$(basename "$dir")"; link="$DEST/$name"
  if [[ "${1:-}" == "--remove" ]]; then
    [[ -L "$link" ]] && rm "$link" && echo "removed  /$name"
    continue
  fi
  if [[ -e "$link" && ! -L "$link" ]]; then echo "SKIP     /$name (a non-symlink already exists at $link)"; continue; fi
  ln -sfn "$dir" "$link" && echo "linked   /$name"
done
