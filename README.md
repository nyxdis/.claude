# ~/.claude

Personal Claude Code configuration.

| Path | Contents |
|------|----------|
| `CLAUDE.md` | Global instructions (tone, planning rules, includes table, commands) |
| `agents/` | Curated subagents, grouped by category (see `includes/agent-categories.md`) |
| `skills/` | Standalone skills (documents, AWS, backend/frontend, debugging, utilities) |
| `commands/` | Slash commands: `/git:*`, `/explore`, `/deep-research`, `/cr`, `/cr-fx` |
| `includes/` | Per-environment standards, loaded on demand via the table in `CLAUDE.md` |
| `settings.json` | Permissions, auto-mode environment, status line |
| `statusline-command.sh` | Status line: model, directory, context and rate-limit usage |

No plugins are required.
