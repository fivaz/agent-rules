#!/usr/bin/env bash
# Symlink portable .mdc rules into a project's .cursor/rules/imported/
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 /path/to/project" >&2
  exit 1
fi

PROJECT="$(cd "$1" && pwd)"
RULES_SRC="$HOME/dotfiles/cursor/rules"
IMPORTED="$PROJECT/.cursor/rules/imported"

if [[ ! -d "$RULES_SRC" ]]; then
  echo "Rules source not found: $RULES_SRC" >&2
  exit 1
fi

mkdir -p "$IMPORTED"

for rule in "$RULES_SRC"/*.mdc; do
  name="$(basename "$rule")"
  ln -sf "$rule" "$IMPORTED/$name"
  echo "Linked $IMPORTED/$name -> $rule"
done

echo "Done. Portable rules linked into $IMPORTED"
