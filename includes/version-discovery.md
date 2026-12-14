# Version Discovery

Your knowledge of library, tool, and GitHub Action versions is often outdated. Never write a version from memory. Verify it first when:
- Writing `package.json`, `requirements.txt`, `go.mod`, or similar dependency files
- Pinning GitHub Action versions in workflows
- Recommending tool installs or Docker base images

## How to check (in order)

1. **Local CLI**: `pnpm view <pkg> version`, `go list -m -versions <module>` (for Python packages, use the PyPI endpoint in step 2)
2. **Registry APIs** (WebFetch/curl): `https://registry.npmjs.org/<pkg>/latest`, `https://pypi.org/pypi/<pkg>/json`, `https://api.github.com/repos/<owner>/<repo>/releases/latest`
3. **WebSearch** with the current year, or the project's official docs, when the above don't apply

Prefer stable over pre-release unless asked. For security-critical workflow actions, pin to a SHA.

## If you can't verify

Say so: "I couldn't verify the current version of X; Y was current as of my knowledge cutoff, please check <official source> before using it."
