# Code Review Workflow (`/cr` + `/cr-fx`) — Full Reference

Read this file when actually running `/cr` or `/cr-fx` — not needed for unrelated tasks.

## `/cr` - Comprehensive Code Review

**Benefits:**
- **Parallel Analysis**: up to 6 specialist agents review simultaneously (Security, Performance, Architecture, Code Quality, Test Coverage, Documentation)
- **Severity-Driven**: Findings prioritized as Critical/High/Medium/Low with action timelines
- **Actionable Output**: Every finding includes file:line, impact description, and remediation code example
- **No Speculation**: Agents READ every file in scope—no guessing about unread code

**Execution Phases:**
1. **Discovery**: Settle the scope (the change against the default branch by default, a path, or `--all` for the whole repository), then map structure, entry points, configuration, and tests
2. **Parallel Review**: Deploy the specialist subagents the change calls for (up to 6) on the files in scope (security on `opus`, the rest on `sonnet`)
3. **Synthesis**: Deduplicate, cross-reference, and prioritize findings
4. **Report Generation**: Create, in `.claude/reviews/`, CODE_REVIEW.md, REVIEW_SUMMARY.md, REMEDIATION_TASKS.md

**Focus Modes:**
- `--focus=security`: OWASP Top 10 checklist, dependency CVE scan, secrets scanning
- `--focus=performance`: Benchmarking suggestions, database query analysis, caching strategy
- `--focus=maintainability`: Refactoring opportunities, technical debt quantification, complexity metrics

**Output Artifacts (in `.claude/reviews/`):**
```
CODE_REVIEW.md       # Full report with finding counts per dimension
REVIEW_SUMMARY.md    # Executive summary for quick review
REMEDIATION_TASKS.md # Actionable checklist by priority
```

## `/cr-fx` - Code Review Remediation

**Benefits:**
- **User Control**: AskUserQuestion at 5 decision points (severity, categories, conflicts, verification, commits)
- **Quick Mode**: `--quick` flag for automated defaults (Critical+High, all categories, tests+linters)
- **Specialist Routing**: Findings routed to appropriate subagent_type (security-engineer, backend-developer, etc.)
- **Verification**: code-reviewer verification passes catch silent failures, over-engineering, and test gaps

**Decision Points (Interactive Mode):**
1. **Severity Filter**: Which severities to address (Critical/High/Medium/Low)
2. **Category Selection**: Which finding types (Security/Performance/Architecture/Quality). Test Coverage and Documentation findings are handled by the supporting specialists when present
3. **Conflict Resolution**: How to handle fixes targeting same files (Sequential/Combined/Manual)
4. **Verification Depth**: Full (code-reviewer passes) / Quick (tests+linters) / Tests only / Skip
5. **Commit Strategy**: Review First / Single Commit / Separate Commits per category

**Agent Mapping:**
| Category | subagent_type | Focus |
|----------|---------------|-------|
| Security | `security-engineer` | Vulnerabilities, auth, secrets, OWASP |
| Performance | `backend-developer` | N+1 queries, caching, algorithms |
| Architecture | `refactoring-specialist` | SOLID, patterns, complexity |
| Code Quality | `refactoring-specialist` | Naming, DRY, dead code |
| Tests | `test-automator` | Coverage, edge cases, fixtures |
| Documentation | `documentation-engineer` | Docstrings, README, CHANGELOG |

**Quick Mode Example:**
```bash
# Fast remediation with sensible defaults
/cr-fx --quick

# Quick mode with overrides
/cr-fx --quick --severity=critical --category=security
```

**Verification passes (all `code-reviewer`, different prompts):**
- Silent failures: detect error swallowing and inadequate exception handling
- Simplification: identify over-engineered fixes, simplify where possible
- Test quality: verify test coverage and quality for all fixes

**Output:** `.claude/reviews/REMEDIATION_REPORT.md` with fix summary, agent deployment status, verification results
