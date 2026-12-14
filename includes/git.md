# Git & Version Control Standards

## Specialist Agents
Specialists for version control work, when a piece is worth delegating (see "Planner and coders" in CLAUDE.md):

| Agent | Category | Use For |
|-------|----------|---------|
| `git-workflow-manager` | 06-developer-experience | Branch strategies, workflows, automation |
| `code-reviewer` | 04-quality-security | PR reviews, code quality, best practices |
| `devops-engineer` | 03-infrastructure | CI/CD pipelines, Git hooks, automation |

## Git Worktrees

For multi-branch or parallel work, use plain `git worktree` (`git worktree add .claude/worktrees/<name> -b <branch>`, `git worktree remove`) or the Desktop app's built-in worktrees. Always verify `pwd` before writing files so edits land in the worktree, not the source checkout.

## Conventional Commits

All commits MUST follow the [Conventional Commits](https://www.conventionalcommits.org/) specification.

### Format
```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types
| Type | Description |
|------|-------------|
| `feat` | New feature for the user |
| `fix` | Bug fix for the user |
| `docs` | Documentation only changes |
| `style` | Formatting, missing semicolons, etc. (no code change) |
| `refactor` | Code change that neither fixes a bug nor adds a feature |
| `perf` | Performance improvement |
| `test` | Adding or correcting tests |
| `build` | Changes to build system or external dependencies |
| `ci` | Changes to CI configuration files and scripts |
| `chore` | Other changes that don't modify src or test files |
| `revert` | Reverts a previous commit |

### Scope
Optional, but recommended for larger projects:
```
feat(auth): add OAuth2 login support
fix(api): handle null response from external service
docs(readme): update installation instructions
```

### Breaking Changes
Indicate with `!` after type/scope or `BREAKING CHANGE:` in footer:
```
feat(api)!: change response format for user endpoint

BREAKING CHANGE: The user endpoint now returns an object instead of an array.
```

### Examples
```bash
# Feature
feat(users): add email verification flow

# Bug fix with issue reference
fix(cart): prevent negative quantities

Fixes #123

# Refactor with body
refactor(database): migrate from callbacks to async/await

Modernize database layer to use async/await pattern.
This improves readability and error handling.

# Breaking change
feat(api)!: rename endpoints to follow REST conventions

BREAKING CHANGE: All endpoints now use plural nouns.
- /user -> /users
- /product -> /products
```

## Branch Naming

### Format
```
<type>/<ticket-id>-<short-description>
```

### Types
| Prefix | Purpose |
|--------|---------|
| `feature/` | New features |
| `fix/` | Bug fixes |
| `hotfix/` | Urgent production fixes |
| `refactor/` | Code refactoring |
| `docs/` | Documentation updates |
| `test/` | Test additions/updates |
| `chore/` | Maintenance tasks |

### Examples
```
feature/PROJ-123-user-authentication
fix/PROJ-456-cart-calculation-error
hotfix/PROJ-789-payment-gateway-timeout
refactor/PROJ-101-extract-validation-service
docs/PROJ-102-api-documentation
```

### Rules
- Use lowercase
- Use hyphens (not underscores)
- Keep descriptions short but meaningful
- Include ticket ID when available

## Linear History (Squash & Merge)

### Strategy
- **Default**: Squash merge for feature branches
- **Result**: One commit per feature/fix in main branch
- **Benefit**: Clean, readable history

### PR Merge Settings
```
[x] Allow squash merging
    Default commit message: Pull request title and description

[ ] Allow merge commits
[ ] Allow rebase merging
```

### Workflow
```bash
# Create feature branch
git checkout -b feature/PROJ-123-new-feature

# Make commits (can be messy during development)
git commit -m "wip: initial implementation"
git commit -m "wip: add tests"
git commit -m "fix: address review feedback"

# Push and create PR
git push -u origin feature/PROJ-123-new-feature

# PR gets squash-merged with clean message:
# "feat(module): add new feature (#123)"
```

## Git Configuration Recommendations

```bash
# Rebase by default when pulling
git config --global pull.rebase true

# Auto-setup remote tracking
git config --global push.autoSetupRemote true

# Prune deleted remote branches
git config --global fetch.prune true

# Better diff algorithm
git config --global diff.algorithm histogram

# Sign commits (if using GPG)
git config --global commit.gpgsign true
```

## Pre-commit Hooks

### Setup with pre-commit
```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: vX  # Discover current version
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-json
      - id: check-added-large-files
        args: ['--maxkb=1000']
      - id: check-merge-conflict
      - id: detect-private-key

  - repo: https://github.com/commitizen-tools/commitizen
    rev: vX  # Discover current version
    hooks:
      - id: commitizen
        stages: [commit-msg]

  # Language-specific hooks added per project
```

### Installation
```bash
uv tool install pre-commit
pre-commit install
pre-commit install --hook-type commit-msg
```

## Protected Branch Rules

### Main/Master Branch
- Require pull request reviews (1+ approval)
- Require status checks to pass
- Require linear history
- Require signed commits (optional but recommended)
- Do not allow force pushes
- Do not allow deletions

### Release Branches
- Same as main, plus:
- Restrict who can push

## PR Guidelines

### Title
Follow Conventional Commits format:
```
feat(auth): implement SSO login
fix(api): handle rate limiting gracefully
```

### Description Template
```markdown
## Summary
Brief description of changes.

## Changes
- List of specific changes
- Another change

## Testing
- [ ] Unit tests added/updated
- [ ] Integration tests pass
- [ ] Manual testing completed

## Related Issues
Closes #123
```

### Review Checklist
- [ ] Code follows project style guidelines
- [ ] Tests cover new functionality
- [ ] Documentation updated if needed
- [ ] No sensitive data in commits
- [ ] Commit messages follow conventions

## Common Git Operations

### Sync with the default branch (Rebase)
```bash
git fetch origin
git rebase origin/<default-branch>
# Resolve conflicts if any
git push --force-with-lease
```

### Interactive Rebase (Local Cleanup)
```bash
# Clean up last 3 commits before pushing
git rebase -i HEAD~3
```

### Undo Last Commit (Keep Changes)
```bash
git reset --soft HEAD~1
```

### Cherry-pick to Another Branch
```bash
git checkout target-branch
git cherry-pick <commit-hash>
```

### Find Commit That Introduced Bug
```bash
git bisect start
git bisect bad HEAD
git bisect good <known-good-commit>
# Test and mark each commit
git bisect good/bad
# When done
git bisect reset
```
