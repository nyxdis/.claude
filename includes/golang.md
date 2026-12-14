# Go Environment Standards

Follow the conventions a project already has. The standards below apply where it has none, and to projects you set up.

## Specialist Agents
Specialists for Go work, when a piece is worth delegating (see "Planner and coders" in CLAUDE.md):

| Agent | Category | Use For |
|-------|----------|---------|
| `golang-pro` | 02-language-specialists | Go idioms, concurrency, error handling |
| `backend-developer` | 01-core-development | API design, service architecture |
| `microservices-architect` | 01-core-development | Distributed systems, gRPC, service mesh |
| `performance-engineer` | 04-quality-security | Profiling, optimization, benchmarking |

## Runtime & Tooling
- **Go version**: 1.25+ (use `go1.25` or later)
- **Module mode**: Always use Go modules (`go.mod`)
- **Linting**: golangci-lint v2.7+ with strict configuration
- **Tests**: run with the race detector and coverage (`go test -race -cover ./...`)

## Code Quality: golangci-lint (v2.7+)

### Configuration
```yaml
# .golangci.yml (golangci-lint v2 format)
version: "2"

run:
  timeout: 5m
  go: "1.25"

linters:
  enable:
    # Defaults
    - errcheck
    - govet
    - ineffassign
    - staticcheck
    - unused

    # Additional recommended
    - bodyclose
    - contextcheck
    - durationcheck
    - errname
    - errorlint
    - exhaustive
    - forcetypeassert
    - gocritic
    - gosec
    - misspell
    - nilerr
    - nilnil
    - noctx
    - prealloc
    - predeclared
    - revive
    - rowserrcheck
    - sqlclosecheck
    - testpackage
    - tparallel
    - unconvert
    - unparam
    - usetesting
    - wastedassign
    - whitespace

  settings:
    govet:
      enable-all: true
    gocritic:
      enabled-tags:
        - diagnostic
        - style
        - performance
    revive:
      rules:
        - name: blank-imports
        - name: context-as-argument
        - name: context-keys-type
        - name: dot-imports
        - name: error-return
        - name: error-strings
        - name: error-naming
        - name: exported
        - name: increment-decrement
        - name: indent-error-flow
        - name: range
        - name: receiver-naming
        - name: time-naming
        - name: unexported-return
        - name: var-declaration
        - name: var-naming

  exclusions:
    rules:
      - path: _test\.go
        linters:
          - gosec
          - forcetypeassert

formatters:
  enable:
    - gofmt
    - goimports
  settings:
    gofmt:
      simplify: true
    goimports:
      local-prefixes:
        - github.com/yourorg
```

### Running
```bash
# Install the binary (v2.7+; replace vX.Y.Z after discovering the current version)
curl -sSfL https://golangci-lint.run/install.sh | sh -s -- -b $(go env GOPATH)/bin vX.Y.Z

# Run
golangci-lint run ./...
golangci-lint run --fix ./...  # Auto-fix where possible
```

## Testing with testify

- Put tests in the `_test` package (`package user_test`) for black-box testing.
- Write table-driven tests with `t.Run` subtests; call `t.Parallel()` in the test and in each subtest.
- Use `require` for checks that must stop the test (`require.NoError`, `require.ErrorIs`) and `assert` for the rest.
- Mock with `testify/mock`: mocks live in `mocks/`, and each test ends with `AssertExpectations(t)`.
- Use a `suite.Suite` with `SetupTest` where several tests share setup.

## Error Handling

- Declare sentinel errors with `errors.New` (`ErrNotFound`, `ErrUnauthorized`, `ErrValidation`).
- Wrap with `%w` and say what was being done: `fmt.Errorf("get user %s: %w", id, err)`.
- Check with `errors.Is` and `errors.As`, never by comparing strings.
- A custom error type implements `Unwrap()` returning its sentinel.

## Project Layout (Standard Go)
```
project-root/
├── go.mod
├── go.sum
├── .golangci.yml
├── Makefile
├── README.md
├── cmd/                      # Main applications
│   └── myapp/
│       └── main.go
├── internal/                 # Private packages
│   ├── config/
│   │   └── config.go
│   ├── domain/               # Domain models
│   │   └── user.go
│   ├── repository/           # Data access
│   │   ├── user.go
│   │   └── user_test.go
│   └── service/              # Business logic
│       ├── user.go
│       └── user_test.go
├── pkg/                      # Public libraries (optional)
│   └── httputil/
│       └── response.go
├── api/                      # API definitions
│   └── openapi.yaml
├── migrations/               # Database migrations
├── scripts/                  # Build/deploy scripts
└── testdata/                 # Test fixtures
```

## Common Patterns

- **Context**: `ctx context.Context` is the first parameter of anything that does I/O; set timeouts with `context.WithTimeout` and `defer cancel()`.
- **Dependency injection**: define the interface in the package that consumes it, and inject dependencies through a `New...` constructor.
- **Logging**: `log/slog` with the JSON handler and typed attributes (`slog.String("user_id", id)`), not formatted strings.
- **Optional configuration**: functional options (`NewServer(WithPort(9000))`) with defaults set in the constructor.

## Makefile

A Makefile with the targets `build` (to `bin/`), `test` (`go test -race -cover ./...`), `lint` (`golangci-lint run ./...`), `run`, `tidy` and `generate`.
