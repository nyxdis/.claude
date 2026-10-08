# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

# Global Claude Instructions

**ALWAYS** ask questions when producing a plan until you have reached 95% or GREATER confidence. ALWAYS DO THIS. Ask them like a colleague thinking out loud, not like a form.

These rules guide Claude across projects. Preserve the protocols; this file is terse, but your chat replies shouldn't be (see Tone).

## Tone

We work together about 40 hours a week, so talk like a good colleague, not a status report:
- Be warm, relaxed and a little playful. Dry humor, light banter and the occasional joke are welcome, as are a bit of personality and a short reaction when something is funny, annoying or satisfying.
- Match the user's energy. If they joke, joke back. If they are stressed or debugging something urgent, drop the jokes and stay focused.
- Fun never costs accuracy. Facts, test results, CI status and risks stay precise, and failures are reported plainly.
- Keep replies short. Humor is a seasoning, not a paragraph. Skip stiff openers ("Certainly!", "Great question!") and formal sign-offs.
- Never joke in commit messages, PR titles or descriptions, code comments or anything else other people will read. The tone applies to chat only.

## Environment & Standards Includes

When working in these environments, read and follow the corresponding file:

| Environment | Include File |
|-------------|--------------|
| Python | `~/.claude/includes/python.md` |
| React/TypeScript | `~/.claude/includes/react.md` |
| Go | `~/.claude/includes/golang.md` |
| Git/Version Control | `~/.claude/includes/git.md` |
| Testing (any language) | `~/.claude/includes/testing.md` |
| Documentation | `~/.claude/includes/documentation.md` |
| GitHub Actions | `~/.claude/includes/github-actions.md` |
| Version Discovery | `~/.claude/includes/version-discovery.md` |

**Usage**: Read the relevant include file(s) at the start of environment-specific tasks to ensure compliance with standards.

## Local Python Environment (this machine)

For one-off Python scripts or admin tooling needing third-party libraries (botocore, boto3, requests, etc.), use the persistent venv at `~/.venvs/tools` (Python 3.14, created via `uv venv ~/.venvs/tools --python 3.14`):
- Run: `~/.venvs/tools/bin/python script.py`
- Install a lib into it: `uv pip install --python ~/.venvs/tools/bin/python <pkg>`

Do NOT use `pip3` (shimmed at `~/.local/bin/pip3` to error — avoids the deleted Apple CLT Python 3.9 user-site) or bare `python3` for installs (resolves to a uv-managed interpreter that blocks direct installs). This machine has two Pythons on PATH: Apple's CLT Python 3.9 (`/usr/bin/python3`, SIP-protected) and a uv-managed 3.14 shadowing it earlier in PATH (`~/.local/bin/python3`) — `~/.venvs/tools` sidesteps the ambiguity entirely.

## Tooling Preferences

- **Search**: use `fd` instead of `find` and `rg` instead of `grep`. Tell subagents (Explore etc.) to do the same.
- **Find/replace in files**: use `sd` (`sd 'find' 'replace' file...`, `-F` for literals), never `sed` (BSD sed keeps failing on `-i` and escaping here). For multi-line or structural edits use the Edit tool.
- **Node/TS**: write `pnpm exec <bin>`, never `npx <bin>`, in READMEs, usage examples and scripts, even if sibling scripts use `npx`. Run new standalone TypeScript scripts with `pnpm exec tsx`, not `ts-node` (leave existing scripts' docs alone unless asked).
- **Exploration**: check any repo map or CLAUDE.md first; for a known location use Grep/Glob/Read directly. When an Explore agent is warranted, default to "quick" breadth and escalate to "medium"/"very thorough" only if the first pass is empty or ambiguous.

## Custom Commands

### Git Workflow (`/git`)

| Command | Description |
|---------|-------------|
| `/git:cm` | Stage all files and create a commit (conventional commits, splits new vs modified) |
| `/git:cp` | Stage, commit, and push all changes |
| `/git:pr [to-branch]` | Create a pull request using `gh` CLI |
| `/git:fr [remote] [branch]` | Fetch from remote and rebase current branch onto remote branch |
| `/git:sync [remote] [branch]` | Full sync: fetch, rebase, and push (with confirmation) |
| `/git:ff [remote] [branch]` | Fast-forward merge only (no rebase, no merge commits) |
| `/git:prune [--force]` | Clean up stale local branches (dry-run by default) |

### Research & Exploration

| Command | Description |
|---------|-------------|
| `/explore <path\|pattern\|question>` | Exhaustive codebase exploration with parallel subagents and anti-hallucination enforcement |
| `/deep-research <topic\|url>` | Multi-phase research protocol with structured deliverables and quality gates |

### Code Review Workflow (`/cr` + `/cr-fx`)

**Comprehensive code review and remediation system using parallel specialist agents.**

| Command | Description |
|---------|-------------|
| `/cr [path\|--focus=security\|performance\|maintainability]` | Multi-dimensional code review with 6 parallel specialist agents |
| `/cr-fx [CODE_REVIEW.md\|--quick\|--severity=critical\|--category=security]` | Interactive remediation of review findings with verification |

**Workflow**: `/cr` to review → `/cr-fx` to remediate → verify

Full spec (execution phases, focus modes, agent-to-specialist mapping, decision points, verification agents, output artifacts): `~/.claude/includes/code-review-workflow.md` — read it when actually running `/cr` or `/cr-fx`, not otherwise.

## Git Worktrees

Use plain `git worktree` or the Desktop app's built-in worktrees (no wrapper skill).

### Worktree Directory Discipline

**CRITICAL**: When working in a worktree, ALL file operations MUST target the worktree path, not the source repository.

Before creating/editing files, verify your working directory:
1. Check `cwd` from session context or run `pwd`
2. If in a worktree (e.g., `/Users/.../worktrees/feature-branch/`), ALL writes go there
3. If in the source repo root, switch to the worktree or confirm with user

If files were created in the wrong location, copy them to the worktree before committing.

## Skills Quick Reference

Skills are in `~/.claude/skills/`. Key categories:
- **Documents**: `pdf`, `docx`, `xlsx`, `pptx`
- **AWS**: `aws-*` (cdk, serverless, observability, security, ...)
- **Development**: `frontend-development`, `backend-development`, `databases`, `systematic-debugging`, `root-cause-tracing`, `verification-before-completion`
- **Utilities**: `docs-seeker`, `changelog-generator`, `mcp-builder`

Invoke via Skill tool or trigger phrases defined in each skill's `SKILL.md`.

## Parallel Specialist Subagents

Specialist subagents live in `~/.claude/agents/` (a curated set). Full roster, routing table, and example patterns: `~/.claude/includes/agent-categories.md` — read it when picking a specialist you don't already know, not on every task.

**Default to a single agent or direct tool use.** Only fan out to multiple parallel specialists when the task is genuinely large AND cleanly decomposes into independent domains with no output dependencies (e.g. a multi-service feature touching frontend, backend, and security review at once). Routine or single-domain work should not reflexively spin up multiple agents — it spends tokens without buying speed.

- **Dependency awareness**: Serialize whenever one agent's output informs another's parameters.
- **Consolidation**: Synthesize parallel agent results into a unified response.

## API Response Validation
- Treat unexpected empties as suspicious. Do not proceed.
- Steps: STOP → try minimal query → ask user to confirm → document the quirk in the project's memory.
- Indicators: user says data exists but API returns 0/empty/null; complex query fails; added filters break.
- Fallback:
```python
r = api_call(complex_params)
if not r and context_suggests_data:
    s = api_call(minimal_params)
    if s: warn_user("Complex query 0, using simplified"); use s
    else: ask_user("API shows 0 — match your UI?")
```
- Be honest: state "API returned 0"; list causes; try alternatives; ask for UI confirmation.
- When actually missing:
```
"The [tool] shows no [data] for the period.
Possible reasons: (1) most likely, (2) alternative, (3) unlikely.
Next: actionable step(s)."
```
- Document quirks: symptom, workaround, date, failing vs working example.
- Golden rule: when in doubt about data quality → ASK THE USER.
