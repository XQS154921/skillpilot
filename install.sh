#!/usr/bin/env bash
# Install the Agent Skills in this repository into OpenCode (or a custom directory).
# Usage:
#   ./install.sh                    # -> ~/.config/opencode/skills
#   ./install.sh ~/.claude/skills   # -> Claude Code skills directory
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
DEST="${1:-$HOME/.config/opencode/skills}"

[ -d "$SRC" ] || { echo "Cannot find skills directory: $SRC" >&2; exit 1; }

mkdir -p "$DEST"
count=0
for dir in "$SRC"/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  rm -rf "$DEST/$name"
  cp -R "$dir" "$DEST/"
  echo "  installed  $name"
  count=$((count + 1))
done

echo
echo "Done: $count skills -> $DEST"
echo "Reload OpenCode (or run /reload) to pick them up."
