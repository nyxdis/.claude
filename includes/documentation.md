# Documentation Standards

Follow the documentation conventions a project already has. The standards below apply where it has none, and to projects you set up.

## Specialist Agents

Specialists for documentation work, when a piece is worth delegating (see "Planner and coders" in CLAUDE.md):

| Agent | Location | Use For |
|-------|----------|---------|
| `documentation-engineer` | `~/.claude/agents/06-developer-experience/` | Documentation systems, automation, site building |
| `technical-writer` | `~/.claude/agents/08-business-product/` | User-facing docs, tutorials, guides |
| `api-documenter` | `~/.claude/agents/07-specialized-domains/` | API documentation, OpenAPI specs, SDK docs |

## README Structure

Every project has a README.md with these sections, in this order. Leave out a section that has nothing to say.

| Section | Content |
|---------|---------|
| Title and one-line description | What the project does |
| Overview | 2-3 sentences: purpose, who it is for, key capabilities |
| Quick Start | Clone, install, configure (`cp .env.example .env`), run, as one copyable block |
| Prerequisites | Runtime version, required tools, external services |
| Installation | Only if it differs from Quick Start |
| Configuration | Table of environment variables: name, description, default, required |
| Usage | Basic command, then API examples |
| Development | Project structure, how to run tests, how to lint, format and type-check |
| Deployment | Brief instructions or a link to the deployment docs |
| Contributing | Link to CONTRIBUTING.md |
| License | License name with a link to LICENSE |

## API Documentation (OpenAPI)

- Write the contract as OpenAPI 3.1 in `api/openapi.yaml`.
- Give every operation a meaningful `operationId`, since code generators use it.
- Include examples in schemas.
- Document every error response, not only the success case.
- Define shared schemas and responses once under `components` and reference them with `$ref`.
- Version the API in the URL path (`/v1/`).

## Architecture Decision Records (ADRs)

ADRs live in `docs/adr/`, one file per decision, named `NNNN-kebab-case-title.md` and numbered from `0001-record-architecture-decisions.md`. Keep the template beside them as `template.md`.

```markdown
# ADR-NNNN: Title

## Status
[Proposed | Accepted | Deprecated | Superseded by ADR-XXXX]

## Date
YYYY-MM-DD

## Context
The issue motivating the decision, the forces at play (technical, business, social), constraints and requirements.

## Decision
The change, stated clearly and concisely.

## Consequences
### Positive
### Negative
### Neutral

## Alternatives Considered
### Alternative 1: [Name]
Description, pros, cons, and why it was not chosen.

## References
Relevant documentation, discussion threads, related ADRs.
```

## Inline Code Documentation

Comment the why, not the what:

- Add a comment for a complex algorithm, a non-obvious business rule, or a workaround (with a link to the issue). Document the parameters, returns and exceptions of public APIs.
- Add none for self-explanatory code or to restate what the code does.

Markers:

```
TODO: what needs to be done
TODO(username): assigned task with owner
FIXME: something is broken and needs fixing
HACK: temporary workaround (include issue link)
NOTE: important information for future readers
```

## Changelog

Keep `CHANGELOG.md` in [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format with [Semantic Versioning](https://semver.org/spec/v2.0.0.html):

- An `## [Unreleased]` section at the top, then one `## [x.y.z] - YYYY-MM-DD` section per release, newest first.
- Entries grouped under **Added**, **Changed**, **Deprecated**, **Removed**, **Fixed** and **Security**.
- Each entry references its issue or pull request (`#123`) where there is one.
- Compare links for every version at the bottom of the file.
