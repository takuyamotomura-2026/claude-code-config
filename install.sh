#!/usr/bin/env bash
# Claude Code グローバル設定を ~/.claude/ に導入する (macOS / Linux)
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="$HOME/.claude"

mkdir -p "$dest"

for f in CLAUDE.md settings.json; do
  target="$dest/$f"
  if [ -f "$target" ]; then
    cp "$target" "$target.bak"
    echo "Backed up existing $f -> $f.bak"
  fi
  cp "$src/$f" "$target"
  echo "Installed $f -> $target"
done

echo "Done. Restart Claude Code (or open /hooks once) to reload settings."
