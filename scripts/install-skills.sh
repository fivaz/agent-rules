#!/usr/bin/env bash
# Install personal Cursor skills from dotfiles into ~/.cursor/skills/
set -euo pipefail

SKILLS_SRC="$HOME/dotfiles/cursor/skills"
SKILLS_DEST="$HOME/.cursor/skills"

if [[ ! -d "$SKILLS_SRC" ]]; then
  echo "Skills source not found: $SKILLS_SRC" >&2
  exit 1
fi

mkdir -p "$SKILLS_DEST"

for skill_dir in "$SKILLS_SRC"/*/; do
  name="$(basename "$skill_dir")"
  rm -rf "$SKILLS_DEST/$name"
  cp -R "$skill_dir" "$SKILLS_DEST/$name"
  echo "Installed skill: $name"
done

echo "Done. Skills installed to $SKILLS_DEST"
