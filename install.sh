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

while IFS='|' read -r srcrel rel; do
  src="$SCRIPT_DIR/$srcrel"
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

# Distributable files, emitted as "source|destination" (both relative):
#   - template/CLAUDE.md is installed as CLAUDE.md at the target root. The
#     root CLAUDE.md of this repo is its own project guide and is never installed.
#   - everything under .claude/ is installed at the same relative path.
# Anything else at the root (README.md, LICENSE, CHANGELOG.md, .gitignore,
# etc.) is this repo's own documentation/config and is never installed.
done < <(
  {
    echo "template/CLAUDE.md|CLAUDE.md"
    find "$SCRIPT_DIR/.claude" -type f \
      | sed "s|^${SCRIPT_DIR}/||" \
      | sort \
      | while IFS= read -r f; do echo "$f|$f"; done
  }
)

echo ""
echo "Done. Open a Claude Code session in your repository and paste this prompt:"
echo ""
# NOTE: keep this prompt identical to the one in README.md ("First Session").
cat << 'EOF'
For this session, we will be adding a "claude overlay" to the current
repository. This means we will be standardizing our usage of the following
files:

* CLAUDE.md
* .claude/CLAUDE_ARCHITECTURE.md
* .claude/CLAUDE_STYLE_GUIDE.md
* .claude/settings.json
* files in .claude/commands/

Earlier versions of some of these files may be found with ~_OLD as part of
the file name.

Please review the standardized files first:

* CLAUDE.md
* .claude/CLAUDE_ARCHITECTURE.md
* .claude/CLAUDE_STYLE_GUIDE.md
* .claude/settings.json

Then gather information from the ~_OLD files and rewrite the standardized
project-specific files, filling in TODO sections wherever possible.

Do not modify .claude/CLAUDE_STYLE_GUIDE.md

You may need to review other files in the repository to properly complete
this task.

When you are done, I will review and make suggestions.
EOF
