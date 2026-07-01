#!/usr/bin/env bash
# Copy portable .mdc rules into the current project's .cursor/rules/imported/
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RULES_SRC="$SCRIPT_DIR/../rules"

if [[ $# -ge 1 ]]; then
  PROJECT="$(cd "$1" && pwd)"
else
  PROJECT="$(pwd)"
fi

IMPORTED="$PROJECT/.cursor/rules/imported"

if [[ ! -d "$RULES_SRC" ]]; then
  echo "Rules source not found: $RULES_SRC" >&2
  exit 1
fi

shopt -s nullglob
rules=("$RULES_SRC"/*.mdc)
if [[ ${#rules[@]} -eq 0 ]]; then
  echo "No .mdc rules found in $RULES_SRC" >&2
  exit 1
fi

mkdir -p "$IMPORTED"

for rule in "${rules[@]}"; do
  name="$(basename "$rule")"
  cp -f "$rule" "$IMPORTED/$name"
  echo "Copied $IMPORTED/$name"
done

echo ""
echo "Done. Portable rules copied into $IMPORTED"
echo "Project: $PROJECT"
echo ""
echo "Reminder: always-on rules still live in Cursor User Rules."
echo "Run: $SCRIPT_DIR/print-user-rules.sh"
