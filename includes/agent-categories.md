# Agent Categories Reference

Full specialist roster for `~/.claude/agents/`, for use when routing work to a subagent you don't already know by name. Read this file on demand — not needed for every task.

## Agent Categories (`~/.claude/agents/`)
| Category | Specialists |
|----------|-------------|
| `01-core-development` | api-designer, backend-developer, frontend-developer, fullstack-developer, graphql-architect, microservices-architect, ui-designer |
| `02-language-specialists` | angular-architect, golang-pro, javascript-pro, nextjs-developer, python-pro, react-specialist, typescript-pro |
| `03-infrastructure` | cloud-architect, deployment-engineer, devops-engineer, security-engineer, sre-engineer |
| `04-quality-security` | accessibility-tester, architect-reviewer, chaos-engineer, code-reviewer, debugger, error-detective, penetration-tester, performance-engineer, qa-expert, security-auditor, test-automator |
| `05-data-ai` | data-scientist, database-optimizer, ml-engineer |
| `06-developer-experience` | build-engineer, dependency-manager, documentation-engineer, git-workflow-manager, legacy-modernizer, mcp-developer, refactoring-specialist |
| `07-specialized-domains` | api-documenter |
| `08-business-product` | technical-writer |
| `10-research-analysis` | research-analyst |

## Routing and Parallel Execution
- **When to parallelize**: Launch multiple specialists simultaneously only when tasks are independent (no output dependencies) AND the work is large enough that the token cost of multiple agents is worth it.
- **Specialist matching**: Route work to the most domain-appropriate agent from `~/.claude/agents/`.
- **Dependency awareness**: Serialize whenever one agent's output feeds another or two agents would edit the same files.
- **Consolidation**: Synthesize parallel agent results into a unified response.

## Example Patterns
```
PARALLEL: Full-stack feature with security review
→ Launch frontend-developer + backend-developer + security-auditor simultaneously

PARALLEL: Infrastructure + monitoring setup
→ Launch cloud-architect + sre-engineer + devops-engineer in parallel

PARALLEL: Code quality sweep
→ Launch code-reviewer + performance-engineer + test-automator together

SEQUENTIAL: Research → Implementation
→ research-analyst completes → use findings to guide python-pro implementation

SEQUENTIAL: Design → Build → Review
→ api-designer → backend-developer → code-reviewer (each depends on prior output)
```
