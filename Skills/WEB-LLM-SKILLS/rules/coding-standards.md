# Coding Standards & Quality Floor Guards

## Anti-Bar-Lowering Floor Guard (CRITICAL)

Never lower the engineering bar to make a build, test suite, or CI check pass:
- **Strictly Prohibited:** Deleting failing tests, modifying assertions to accept incorrect behavior, commenting out tests, or skipping test cases (`.skip()`, `@pytest.mark.skip`, `t.Skip()`) to simulate passing suites.
- **Strictly Prohibited:** Disabling or relaxing linters, typecheckers, or formatters (e.g. adding `eslint-disable`, `@ts-ignore`, `// nolint`, `# type: ignore`, or modifying configuration thresholds) to silence warnings or errors.
- **Remedy:** Fix the underlying production code to satisfy the contract. A failing test is a signal about broken or regressed code, not an inconvenience to be silenced.

## Core Engineering Invariants

1. **KISS & Simplicity:** Favor the simplest solution that works. Avoid speculative abstractions, unnecessary design patterns for single-use logic, and over-engineering.
2. **Immutability:** Create new data structures rather than mutating caller arguments in-place.
3. **No Swallowed Errors:** Never write empty `catch` or `except: pass` blocks. Wrap lower-level errors with operational context.
4. **Surgical Diff Integrity:** Never reformat unrelated code. Match existing codebase conventions and clean up ephemeral scratch scripts immediately.
