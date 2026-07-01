# Cursor rules (personal / portable)

Version-controlled source for Cursor **User Rules** and file-scoped rules reused across projects.

## Layout

| Path | Purpose |
|------|---------|
| `user-rules.md` | Always-on rules — paste into **Cursor Settings → Rules → User Rules** |
| `rules/*.mdc` | File-scoped rules — import via Remote Rule (GitHub) or `scripts/link-rules-to-project.sh` |
| `scripts/` | Setup helpers |

## One-time setup

### 1. User Rules (every machine)

1. Open `user-rules.md` or run `~/dotfiles/cursor/scripts/print-user-rules.sh`.
2. Copy the output (content after `<!-- BEGIN USER RULES -->`).
3. Paste into **Cursor Settings → Rules → User Rules**.
4. Save.

Re-paste after editing `user-rules.md` or when setting up a new machine. User Rules are not included in Cursor profile exports.

### 2. File-scoped rules (optional, per project)

**Option A — Remote Rule (recommended for multiple machines)**

1. Push this `cursor/` folder to a GitHub repo (for example `github.com/you/dotfiles`).
2. In each project: **Cursor Settings → Rules → + Add Rule → Remote Rule (GitHub)**.
3. Point at the repo; rules import into `.cursor/rules/imported/`.

**Option B — Local symlink (this machine only)**

inside your project
```bash
~/dotfiles/cursor/scripts/link-rules-to-project.sh "$(pwd)"
```

### 3. Skills (already on this machine)

Personal skills live in `~/.cursor/skills/`:

- `git-commit` — full commit protocol when you ask to commit
- `create-pull-request` — `gh` PR workflow when you ask to open a PR

Skills are referenced from `user-rules.md` and load on demand.

## What stays in each project repo

Project repos (for example `fit`) should keep only stack- and domain-specific rules:

- API contracts, validation commands, E2E paths, framework layout, tool-specific notes

Portable rules live here in dotfiles, not duplicated in every repo.

## Sync checklist (new machine)

- [ ] Clone dotfiles repo to `~/dotfiles`
- [ ] Run `~/dotfiles/cursor/scripts/install-skills.sh`
- [ ] Run `print-user-rules.sh` and paste into Cursor User Rules
- [ ] Add Remote Rule import in each active project (or run `link-rules-to-project.sh`)
