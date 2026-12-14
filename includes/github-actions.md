# GitHub Actions Standards

Follow the workflow conventions a repository already has. The standards below apply where it has none, and to workflows you set up.

## Specialist Agents

| Agent | Category | Use For |
|-------|----------|---------|
| `devops-engineer` | 03-infrastructure | CI/CD pipeline design, workflow optimization |
| `deployment-engineer` | 03-infrastructure | Deployment workflows, release automation |
| `sre-engineer` | 03-infrastructure | Reliability, monitoring integration |
| `security-engineer` | 03-infrastructure | Workflow security, secret management |
| `cloud-architect` | 03-infrastructure | Multi-cloud deployments, OIDC setup |

## Tool Usage Patterns

```bash
# Workflow management
gh workflow list                    # List all workflows
gh workflow view [name]             # View workflow details
gh workflow run [name]              # Manually trigger workflow
gh workflow disable [name]          # Disable a workflow

# Run inspection
gh run list                         # List recent runs
gh run view [id]                    # View run details
gh run view [id] --log              # View run logs
gh run watch [id]                   # Watch run in progress
gh run rerun [id]                   # Re-run a workflow

# Secret management
gh secret list                      # List repository secrets
gh secret set [name]                # Set a secret
gh secret delete [name]             # Delete a secret

# Environment management
gh api repos/{owner}/{repo}/environments  # List environments

# Local testing with act
act -l                              # List workflow jobs
act -j [job-name]                   # Run specific job
act push                            # Simulate push event
act pull_request                    # Simulate PR event
act -s GITHUB_TOKEN=[token]         # Pass secrets
```

## Version Discovery

Before pinning an action version, look it up as `~/.claude/includes/version-discovery.md` describes. An action's releases page is `github.com/<owner>/<action>/releases`. In examples and templates, write `@vX  # Discover current version` instead of a version from memory.

## File Layout

```
.github/
  workflows/
    ci.yml              # Continuous Integration
    cd.yml              # Continuous Deployment
    release.yml         # Release automation
    codeql.yml          # Security scanning
  actions/
    <name>/action.yml   # Composite actions
```

## Workflow Defaults

- Set `permissions: contents: read` at workflow level and add further permissions per job, only where that job needs them (for example `id-token: write` on the deploy job).
- Add a `concurrency` group of `${{ github.workflow }}-${{ github.ref }}` with `cancel-in-progress: true` to CI workflows.
- CI runs on pushes to `main` and on pull requests against it. Lint and test run as separate jobs; build needs both and uploads its output as an artifact.
- Use the project's package manager in workflow steps and in the setup action's `cache` option (pnpm for Node projects you set up, see `react.md`).
- Releases trigger on `v*` tags, with `contents: write` (plus `packages: write` when publishing), and create the GitHub release with generated release notes.
- Where a build must be reproducible, pin the runner image (`ubuntu-24.04` instead of `ubuntu-latest`). Current images and their installed software: `github.com/actions/runner-images`.

## Reuse

| Composite action | Reusable workflow |
|------------------|-------------------|
| Shared steps within a job | Shared entire jobs |
| No secrets handling needed | Secrets handling required |
| Simpler, fewer dependencies | Complex multi-job logic |
| Published to marketplace | Organization-internal |

Environment variables do not propagate into a reusable workflow: pass them as inputs. Pass secrets explicitly or with `secrets: inherit`.

## Security

- **Third-party actions:** pin to a full commit SHA, since a tag can be moved.
- **Cloud authentication:** use OIDC (`id-token: write` plus the provider's auth action and a role or workload identity scoped to the repository) instead of long-lived keys stored as secrets.
- **Secrets:** keep deployment secrets in GitHub environments and set `environment:` on the job. Mask a sensitive value before a step can print it (`::add-mask::`).
- **Inputs:** validate `workflow_dispatch` inputs (for example a version against a pattern) before using them in a shell step.
- **Fork pull requests:** `pull_request_target` has write access. Use it only behind a maintainer gate such as a `safe-to-test` label.
- **Self-hosted runners:** separate runners for public and private repositories, no untrusted code, ephemeral runners for sensitive workloads, isolated environments (containers or VMs), runner software kept current.

## Related Includes

- `~/.claude/includes/version-discovery.md` - Version discovery protocol
- `~/.claude/includes/git.md` - Git workflow standards
