---
name: 04-eng-pre-completion-verification
description: "Pre-completion verification loop across build, typecheck, lint, test coverage, secret/debug scans, and git diff checks before claiming work is done."
license: MIT
metadata:
  invocation: proactive-model
---

# Pre-Completion Verification Loop

Comprehensive pre-completion verification protocol for any AI coding session (Cursor, Claude Code, Antigravity). Always detect the repository's native package manager (`pnpm-lock.yaml` $\to$ `pnpm`, `bun.lock*` $\to$ `bun`, `yarn.lock` $\to$ `yarn`, `package-lock.json` $\to$ `npm`) or toolchain (`go.mod`, `Cargo.toml`, `pyproject.toml`) before running checks (`<pm>` below).

## Anti-Rationalization Guardrails

| Common Excuse | Reality / Enforced Mandate |
| :--- | :--- |
| *"It's just a tiny edit, the build/types shouldn't be affected."* | Unverified edits frequently break type contracts or adjacent imports. Run fresh verification after the final edit. |
| *"Tests passed earlier before my cleanup refactor."* | Stale runs prove nothing about the current working tree. Re-run tests after your last edit. |

## When to Use

Invoke this skill:
- After completing a feature or significant code change
- Before creating a PR
- When you want to ensure quality gates pass
- After refactoring

## Verification Phases

### Phase 1: Build Verification
```bash
# Detect PM (pnpm/bun/yarn/npm) or non-JS build tool
<pm> run build 2>&1 | tail -20
# Non-JS: go build ./... | cargo check --all-targets | python3 -m build
```

If build fails, STOP and fix before continuing.

### Phase 2: Type Check
```bash
set -o pipefail
# TypeScript projects
<pm> exec tsc --noEmit 2>&1 | head -30

# Python projects
pyright . 2>&1 | head -30   # or mypy .
```

Report all type errors. Fix critical ones before continuing.

### Phase 3: Lint Check
```bash
# JavaScript/TypeScript
<pm> run lint 2>&1 | head -30

# Python / Go / Rust
ruff check . 2>&1 | head -30   # or golangci-lint run / cargo clippy -- -D warnings
```

### Phase 4: Test Suite
```bash
# Run tests with coverage (detect runner: pnpm/bun/yarn pass --coverage directly; npm requires --)
# JS: pnpm test --coverage | bun test --coverage | yarn test --coverage | npm test -- --coverage
# Python: pytest --cov=. | Go: go test -cover ./... | Rust: cargo tarpaulin
<pm> test --coverage 2>&1 | tail -50  # (npm: npm test -- --coverage)
# Target: >= 80% coverage on new/changed code
```

Report:
- Total tests: X
- Passed: X
- Failed: X
- Coverage: X%

### Phase 5: Security Scan
```bash
# Check for secret tokens across code files (excluding vendor/build dirs)
grep -rn --exclude-dir={node_modules,.git,dist,build,.next,target,__pycache__,vendor} \
  -E "(sk-[a-zA-Z0-9]{20,}|api[_-]?key\s*[:=])" \
  --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" \
  --include="*.py" --include="*.go" --include="*.rs" --include="*.java" \
  . 2>/dev/null | head -10

# Check for leftover debug statements
grep -rn --exclude-dir={node_modules,.git,dist,build,.next,target,__pycache__,vendor} \
  -E "(console\.(log|debug)|debugger;|print\(|fmt\.Print|println!)" \
  --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" \
  --include="*.py" --include="*.go" --include="*.rs" \
  src/ app/ lib/ 2>/dev/null | head -10
```

### Phase 6: Diff Review
```bash
# Show what changed (working tree + staged + commits vs HEAD)
git status --short
git diff --stat HEAD
git diff --name-only HEAD
```

Review each changed file for:
- Unintended changes
- Missing error handling
- Potential edge cases

## Output Format

After running all phases, produce a verification report:

```
VERIFICATION REPORT
==================

Build:     [PASS/FAIL]
Types:     [PASS/FAIL] (X errors)
Lint:      [PASS/FAIL] (X warnings)
Tests:     [PASS/FAIL] (X/Y passed, Z% coverage)
Security:  [PASS/FAIL] (X issues)
Diff:      [X files changed]

Overall:   [READY/NOT READY] for PR

Issues to Fix:
1. ...
2. ...
```

## Continuous Mode

For long sessions, run verification every 15 minutes or after major changes:

```markdown
Set a mental checkpoint:
- After completing each function
- After finishing a component
- Before moving to next task

Re-run the full `04-eng-pre-completion-verification` checklist before claiming done.
```

## Integration with Automation

This skill complements automated CI/linter checks by providing comprehensive pre-completion verification across build, types, lint, coverage, security, and git diffs.
