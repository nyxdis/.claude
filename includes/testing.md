# Testing Standards (Cross-Language)

Follow the testing conventions a project already has. The standards below apply where it has none, and to projects you set up.

## Specialist Agents
Specialists for testing work, when a piece is worth delegating (see "Planner and coders" in CLAUDE.md):

| Agent | Category | Use For |
|-------|----------|---------|
| `test-automator` | 04-quality-security | Test frameworks, automation, CI integration |
| `qa-expert` | 04-quality-security | Test strategy, coverage analysis, quality gates |
| `performance-engineer` | 04-quality-security | Load testing, performance benchmarks |
| `chaos-engineer` | 04-quality-security | Resilience testing, failure injection |
| `accessibility-tester` | 04-quality-security | a11y testing, WCAG compliance |

## Guiding Principles
1. **Test behavior, not implementation** - Tests should verify what code does, not how
2. **Arrange-Act-Assert (AAA)** - Clear structure in every test (Given-When-Then in BDD-style suites)
3. **One assertion per concept** - Tests should fail for one reason
4. **Deterministic** - No flaky tests; mock external dependencies
5. **Fast** - Unit tests should run in milliseconds
6. **Independent** - Tests should not depend on each other

Follow the test pyramid: many unit tests (business logic, pure functions), some integration tests (API contracts, database interactions), few end-to-end tests (critical user journeys, smoke tests).

## Coverage Requirements

Defaults for projects you set up; in an existing project, use the thresholds it already sets and don't introduce new ones unasked.

| Type | Minimum | Target |
|------|---------|--------|
| Unit | 80% | 90% |
| Branch | 75% | 85% |
| Integration | Critical paths | All APIs |
| E2E | Happy paths | Key journeys |

Cover business logic and domain rules, edge cases and boundary conditions, error handling paths, and input validation. Don't cover third-party library internals, simple getters and setters, framework boilerplate, or generated code.

## Test Naming Convention

| Language | Format | Example |
|----------|--------|---------|
| Python | `test_<unit>_<scenario>_<expected_result>` | `test_user_login_with_invalid_password_raises_auth_error` |
| TypeScript | `describe('<unit>')` with `it('<expected result> when <scenario>')` | `it('returns reduced price when discount applied')` |
| Go | `Test<Unit>_<Scenario>_<ExpectedResult>` | `TestUserLogin_InvalidPassword_ReturnsAuthError` |

## Test Levels

| Level | Scope | Rules |
|-------|-------|-------|
| Unit | One function, method or class | No database, network or filesystem; under 100ms per test |
| Integration | Interaction between components, API contracts | Real database in a container; isolate each test in a transaction that is rolled back |
| E2E | Complete user journeys in a real browser (Playwright) | Critical journeys only; locate elements by role and accessible name |

## Mocking

Mock at boundaries (an external API, the clock, the network), not internal helpers of the code under test. Pick the test double by purpose: a stub for canned answers, a mock to verify an interaction, a fake for a working in-memory implementation, a spy to record calls on the real implementation.

## Test Data

- Python: shared fixtures in `conftest.py`; build a fixture from other fixtures instead of repeating data.
- TypeScript: factory functions in `test/factories/` that return a valid object and accept overrides (`createUser({ role: 'admin' })`), with generated values from `@faker-js/faker`.

## Async Tests

- Python: `pytest-asyncio` with `@pytest.mark.asyncio`.
- TypeScript: `async`/`await`; avoid the `done` callback.
- Go: bound the wait with `context.WithTimeout` and fail on `ctx.Done()`.

## Snapshot Testing

Use snapshots for complex UI components, API response structures, configuration output and serialized data. Don't use them for frequently changing data, random or timestamp values, or large objects that are hard to review. Prefer an inline snapshot for small data.

## CI Integration

Run in this order, each as its own step: unit tests with coverage, integration tests (`docker compose up -d` before, `docker compose down` after), end-to-end tests against a production build, then upload coverage.

Parallel execution:

```bash
pytest -n auto              # pytest-xdist
vitest --pool=threads
go test -parallel 4 ./...
```

## Flaky Test Prevention

| Cause | Solution |
|-------|----------|
| Race conditions | Use proper synchronization |
| Time-dependent | Mock time/use fixed timestamps |
| Order-dependent | Ensure test isolation |
| External services | Mock or use containers |
| Resource cleanup | Use proper teardown |

Retries are a last resort: fix the cause first. Where a retry is unavoidable, enable it in CI only (`retry: process.env.CI ? 2 : 0`).
