---
name: create-pull-request
description: >-
  Create or update a GitHub pull request when the user explicitly asks. Use gh
  for all GitHub tasks. Covers branch status, push with -u, and PR body format.
disable-model-invocation: true
---

# Create Pull Request

Use the `gh` command via the Shell tool for ALL GitHub-related tasks.

Wait for explicit user instruction before creating/updating a PR that depends on pushed changes.

## Workflow

Run these in parallel first to understand branch state since diverging from the base branch:

```bash
git status
git diff
git branch -vv
git log --oneline -10
git diff main...HEAD
```

Adjust `main` if the repo uses a different default branch.

Then:

1. Analyze **all** commits that will be included in the PR (not just the latest).
2. Draft a PR summary with Summary bullets and a Test plan checklist.
3. Push if needed (requires user approval for network):

```bash
git push -u origin HEAD
```

4. Create the PR:

```bash
gh pr create --title "the pr title" --body "$(cat <<'EOF'
## Summary
- ...

## Test plan
- [ ] ...

EOF
)"
```

5. Return the PR URL when done.

## Notes

- Do not automatically push unless the user has approved pushing.
- When work is ready but not pushed, summarize the local branch, commit status, and the exact push command the user can approve.
