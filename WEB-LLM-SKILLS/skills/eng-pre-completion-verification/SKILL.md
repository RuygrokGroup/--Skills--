---
name: eng-pre-completion-verification
description: "Use before reporting implementation complete or a bug fixed. Run fresh build, type, lint, test and security checks after the last edit, review the diff and report any gaps."
metadata:
  invocation: proactive-model
---

# Pre-Completion Verification Loop

Comprehensive pre-completion verification protocol for any AI coding session (Cursor, Claude Code, Antigravity). Always detect the repository's native package manager (`pnpm-lock.yaml` -> `pnpm`, `bun.lock*` -> `bun`, `yarn.lock` -> `yarn`, `package-lock.json` -> `npm`) or toolchain (`go.mod`, `Cargo.toml`, `pyproject.toml`) before running checks (`<pm>` below).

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

Never mask failing exit codes behind `| head` or `| tail` (which hide failures or trigger `SIGPIPE` under `pipefail`). Capture output and exit status cleanly:

### Phase 1: Build Verification
```bash
# Detect PM (pnpm/bun/yarn/npm) or non-JS build tool
rc=0; out=$(<pm> run build 2>&1) || rc=$?; printf '%s\n' "$out" | tail -n 20; [ "$rc" -eq 0 ]
# Non-JS: go build ./... | cargo check --all-targets | python3 -m build
```

If build fails, STOP and fix before continuing.

### Phase 2: Type Check
```bash
# TypeScript projects
rc=0; out=$(<pm> exec tsc --noEmit 2>&1) || rc=$?; printf '%s\n' "$out" | head -n 30 || true; [ "$rc" -eq 0 ]

# Python projects
rc=0; out=$(pyright . 2>&1) || rc=$?; printf '%s\n' "$out" | head -n 30 || true; [ "$rc" -eq 0 ]   # or mypy .
```

Report all type errors. Fix critical ones before continuing.

### Phase 3: Lint Check
```bash
# JavaScript/TypeScript
rc=0; out=$(<pm> run lint 2>&1) || rc=$?; printf '%s\n' "$out" | head -n 30 || true; [ "$rc" -eq 0 ]

# Python / Go / Rust
rc=0; out=$(ruff check . 2>&1) || rc=$?; printf '%s\n' "$out" | head -n 30 || true; [ "$rc" -eq 0 ]   # or golangci-lint run / cargo clippy -- -D warnings
```

### Phase 4: Test Suite
```bash
# Run tests with coverage (aligned with eng-test-driven-development):
# pnpm test:coverage | bun run test:coverage | bun test --coverage | yarn test:coverage | npm run test:coverage
# Python: pytest --cov=src --cov-report=term-missing | Go: go test -cover ./... | Rust: cargo llvm-cov
rc=0; out=$(<pm> test --coverage 2>&1) || rc=$?; printf '%s\n' "$out" | tail -n 50; [ "$rc" -eq 0 ]
# Target: >= 80% coverage on new/changed code
```

Report:
- Total tests: X
- Passed: X
- Failed: X
- Coverage: X%

### Phase 5: Security and debug checks

Run the project's configured scanners with redaction enabled. Also run the lightweight source check from the installed scripts directory. Select `.agents/scripts`, `.claude/scripts` or the collection's `scripts` as appropriate.

```bash
bash .agents/scripts/scan-source.sh
```

The helper reports filenames only. Exit 0 means no pattern matches, 1 requires local review, and 2 means the check is inconclusive. Never paste matched lines, secrets or raw scanner logs. A clean pattern scan cannot replace the project's security tools. Report unavailable checks as NOT RUN and scanner errors as INCONCLUSIVE. Do not mark work READY while a required check is missing, inconclusive or has unresolved findings.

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
Security:  [PASS/FAIL/NOT RUN/INCONCLUSIVE] (X issues or reason)
Diff:      [X files changed]

Overall:   [READY/NOT READY] for completion / PR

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

Re-run the full `eng-pre-completion-verification` checklist before claiming done.
```

## Integration with Automation

This skill complements automated CI/linter checks by providing comprehensive pre-completion verification across build, types, lint, coverage, security, and git diffs.

**Verify & Stop:** Once `VERIFICATION REPORT` shows `READY` and all checks pass after your final edit, stop editing product code (proceed only to active plan-execution steps such as `task-done.sh`, next task, or final review).
