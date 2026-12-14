---
description: Create a pull request
argument-hint: [to-branch] [from-branch]
---

## Variables

TO_BRANCH: $1 (defaults to the repository default branch, from `gh repo view --json defaultBranchRef --jq .defaultBranchRef.name`)
FROM_BRANCH: $2 (defaults to current branch)

## Workflow
- Use `gh` command to create a pull request from {FROM_BRANCH} to {TO_BRANCH} branch.

## Notes
- If `gh` command is not available, instruct the user to install and authorize GitHub CLI first.