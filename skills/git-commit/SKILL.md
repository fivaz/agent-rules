---
name: git-commit
description: >-
  Create a git commit when the user explicitly asks. Use for commit, save work,
  or stage-and-commit requests. Covers status/diff/log review, staging, HEREDOC
  messages, hook failures, and amend safety.
disable-model-invocation: true
---

# Git Commit Protocol

Only create commits when the user explicitly asks. If unclear, ask first.

## Git safety

- NEVER update git config.
- NEVER run destructive/irreversible git commands (push --force, hard reset, etc.) unless the user explicitly requests them.
- NEVER skip hooks (`--no-verify`, `--no-gpg-sign`, etc.) unless the user explicitly requests it.
- NEVER force push to main/master; warn the user if they request it.
- Avoid `git commit --amend`. ONLY amend when ALL conditions are met:
  1. User explicitly requested amend, OR commit succeeded but pre-commit hook auto-modified files that need including
  2. HEAD commit was created by you in this conversation (verify: `git log -1 --format='%an %ae'`)
  3. Commit has NOT been pushed to remote (verify: git status shows "Your branch is ahead")
- If commit FAILED or was REJECTED by hook, NEVER amend — fix the issue and create a NEW commit.
- If you already pushed to remote, NEVER amend unless the user explicitly requests it (requires force push).
- NEVER commit changes unless explicitly asked.
- Do not commit files that likely contain secrets (`.env`, credentials.json, etc.). Warn the user if they request committing those files.

## Workflow

Run these in parallel first:

```bash
git status
git diff
git log -5 --oneline
```

Then:

1. Analyze staged and unstaged changes; draft a message focused on **why**, not just what.
2. Use Conventional Commits format (`feat:`, `fix:`, `chore:`, etc.).
3. Stage relevant files (not secrets).
4. Commit with a HEREDOC message:

```bash
git commit -m "$(cat <<'EOF'
Your message here.

EOF
)"
```

5. Run `git status` after commit to verify success.
6. If pre-commit hook fails, fix the issue and create a **new** commit (do not amend unless amend rules above apply).

## Empty commit

If there are no changes to commit (no untracked files and no modifications), do not create an empty commit.
