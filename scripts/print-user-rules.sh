#!/usr/bin/env bash
# Print user-rules body for pasting into Cursor Settings.
set -euo pipefail

RULES_FILE="${1:-$HOME/dotfiles/cursor/user-rules.md}"

if [[ ! -f "$RULES_FILE" ]]; then
  echo "File not found: $RULES_FILE" >&2
  exit 1
fi

awk '/<!-- BEGIN USER RULES -->/{found=1; next} found { print }' "$RULES_FILE"
