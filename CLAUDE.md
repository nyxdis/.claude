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

### Architecture Planning (`/cs` plugin)

**Requires**: Install `cs` plugin via `/plugin` → `./claude-spec-marketplace`

| Command | Description |
|---------|-------------|
| `/cs:p <project-idea>` | Strategic project planner with Socratic requirements elicitation, PRD, and implementation plan |
| `/cs:i [project-id\|project-slug]` | Implementation progress tracker with PROGRESS.md checkpoint file, task tracking, and document sync |
| `/cs:s [project-id\|--list\|--expired]` | Project status, portfolio listing, find expired plans |
| `/cs:c <project-path\|project-id>` | Close out completed project, archive artifacts, generate retrospective |
| `/cs:log <on\|off\|status\|show>` | Toggle prompt capture logging for architecture work |
| `/cs:migrate` | Migrate projects from `docs/architecture/` to `docs/spec/` |
| `/cs:wt:create` | Create git worktree with Claude agent |
| `/cs:wt:status` | Show worktree status |
| `/cs:wt:cleanup` | Clean up worktrees |

Workflow: `/cs:p` to plan → `/cs:i` to implement → `/cs:s` to monitor → `/cs:c` to complete

**PROGRESS.md Checkpoint System**: The `/cs:i` command creates and maintains a PROGRESS.md file in the project directory that:
- Tracks task status (pending/in-progress/done/skipped) with timestamps
- Calculates phase and project progress automatically
- Logs divergences from the original plan
- Syncs state to IMPLEMENTATION_PLAN.md checkboxes and README.md frontmatter
- Persists state across Claude sessions

**Completed Spec Projects**:
- `docs/spec/completed/2025-12-13-agent-file-best-practices/` - Agent File Best Practices & Optimization
  - Completed: 2025-12-13
  - Outcome: success
  - Agents optimized: 115+ (120 files changed, 3,551 additions, 824 deletions)
  - Key docs: REQUIREMENTS.md, ARCHITECTURE.md, IMPLEMENTATION_PLAN.md, RETROSPECTIVE.md

**Completed Architecture Projects** (Legacy):
- `docs/architecture/completed/2025-12-12-prompt-capture-log/` - Prompt Capture Log
  - Completed: 2025-12-12
  - Outcome: partial (hooks integration needs real-world validation)
  - Key docs: REQUIREMENTS.md, ARCHITECTURE.md, RETROSPECTIVE.md
- `docs/architecture/completed/2025-12-12-arch-lifecycle-automation/` - Architecture Lifecycle Automation
  - Completed: 2025-12-12
  - Outcome: success
  - Key docs: REQUIREMENTS.md, ARCHITECTURE.md, RETROSPECTIVE.md
- `docs/architecture/completed/2025-12-12-git-fr-command/` - Git Workflow Commands Suite
  - Completed: 2025-12-12
  - Outcome: success
  - Key docs: REQUIREMENTS.md, ARCHITECTURE.md, RETROSPECTIVE.md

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

---

## Prompt Capture Hook

Logs prompts during `/cs:*` sessions for traceability and retrospective analysis. Part of the `cs` plugin.

- **Enable**: `/cs:log on` | **Disable**: `/cs:log off` | **Status**: `/cs:log status`
- **Auto-analysis**: On `/cs:c`, generates Interaction Analysis for retrospective

---

## Git Worktree Management

**Use the `cs` plugin** for worktree operations: `/cs:wt:create`, `/cs:wt:status`, `/cs:wt:cleanup`

Or use trigger phrases with the `worktree-manager` skill (included in `cs` plugin):
- "create worktree", "spin up worktrees", "worktree status", "cleanup worktrees"

**Initial prompt support**: Add `with prompt "template"` to auto-execute tasks in each worktree:
```
spin up worktrees for auth, payments with prompt "run tests for {{service}}"
```
Template variables: `{{service}}`, `{{branch}}`, `{{project}}`, `{{port}}`, `{{ports}}`

### Worktree Directory Discipline

**CRITICAL**: When working in a worktree, ALL file operations MUST target the worktree path, not the source repository.

Before creating/editing files, verify your working directory:
1. Check `cwd` from session context or run `pwd`
2. If in a worktree (e.g., `/Users/.../worktrees/.claude/feature-branch/`), ALL writes go there
3. If in source root (e.g., `~/.claude/`), switch to the worktree or confirm with user

If files were created in the wrong location, copy them to the worktree before committing.

## Plugin Maintenance

Plugin patches are stored in `~/.claude/patches/`. After plugin updates, reapply patches:
```bash
cp -r ~/.claude/patches/<plugin>-<version>/* ~/.claude/plugins/cache/claude-code-plugins/<plugin>/<version>/
```

For detailed repository structure, see `~/.claude/llms.txt`.

## Skills Quick Reference

Skills are in `~/.claude/skills/`. Key categories:
- **Documents**: `pdf`, `docx`, `xlsx`, `pptx`
- **Media**: `ai-multimodal`, `media-processing`, `chrome-devtools`
- **Development**: `frontend-development`, `backend-development`, `databases`, `devops`
- **AI/Prompting**: `anthropic-prompt-engineer`, `anthropic-architect`
- **Utilities**: `docs-seeker`, `changelog-generator`, `mcp-builder`

Invoke via Skill tool or trigger phrases defined in each skill's `SKILL.md`.

## Parallel Specialist Subagents

Specialist subagents live in `~/.claude/agents/` (10 categories). Full roster, routing table, and example patterns: `~/.claude/includes/agent-categories.md` — read it when picking a specialist you don't already know, not on every task.

**Default to a single agent or direct tool use.** Only fan out to multiple parallel specialists when the task is genuinely large AND cleanly decomposes into independent domains with no output dependencies (e.g. a multi-service feature touching frontend, backend, and security review at once). Routine or single-domain work should not reflexively spin up multiple agents — it spends tokens without buying speed.

- **Dependency awareness**: Serialize whenever one agent's output informs another's parameters.
- **Consolidation**: Synthesize parallel agent results into a unified response.

## API Response Validation
- Treat unexpected empties as suspicious. Do not proceed.
- Steps: STOP → try minimal query → ask user to confirm → document quirk in ~/.claude/learnings/.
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
