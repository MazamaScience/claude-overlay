#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $# -ne 1 ]]; then
  echo "Usage: $(basename "$0") <target-directory>"
  exit 1
fi

if [[ ! -d "$1" ]]; then
  echo "Error: '$1' is not a directory."
  exit 1
fi

TARGET="$(cd "$1" && pwd)"

if [[ "$TARGET" == "$SCRIPT_DIR" ]]; then
  echo "Error: target directory cannot be the overlay directory itself."
  exit 1
fi

echo "Installing claude-overlay into: $TARGET"
echo ""

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

while IFS= read -r rel; do
  src="$SCRIPT_DIR/$rel"
  dst="$TARGET/$rel"

  if [[ -f "$dst" ]]; then
    old="${dst}~_OLD"
    if [[ -f "$old" ]]; then
      old="${dst}~_OLD_${TIMESTAMP}"
    fi
    echo "  Backing up: $rel -> $(basename "$old")"
    mv "$dst" "$old"
  fi

  mkdir -p "$(dirname "$dst")"
  echo "  Copying:    $rel"
  cp "$src" "$dst"

# Only CLAUDE.md at the root and everything under .claude/ is distributable.
# Anything else at the root (README.md, LICENSE, CHANGELOG.md, .gitignore,
# etc.) is this repo's own documentation/config and is never installed.
done < <(
  find "$SCRIPT_DIR" -type f \
    \( -path "$SCRIPT_DIR/CLAUDE.md" -o -path "$SCRIPT_DIR/.claude/*" \) \
  | sed "s|^${SCRIPT_DIR}/||" \
  | sort
)

echo ""
echo "Done. Next step: open a Claude Code session in your repository and follow"
echo "the 'First Session' instructions in claude-overlay/README.md."
