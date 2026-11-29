# GitHub PR Review & Formatter Quality Gate

Complements [SKILL.md](../SKILL.md) with multi-phase GitHub PR review workflows and native single-file formatting gates.

---

## Part A: GitHub Pull Request Review Mode

### 1. Fetch & Orient
* Resolve PR via number, URL, or branch (`gh pr view <NUMBER> --json ...` and `gh pr diff <NUMBER>`). *(If `gh` is unavailable, run local git diff review instead).*
* Read repository rules, contributing docs, and any linked PRDs/plans for intent.

### 2. Full-Context Head Inspection
Read every modified file **in full** (not just diff hunks) via local checkout or:
```bash
gh pr diff <NUMBER> --name-only | while IFS= read -r file; do
  gh api "repos/{owner}/{repo}/contents/$file?ref=<head-branch>" --jq '.content' | base64 -d
done
```
*(Large PRs >50 files: warn about scope and prioritize source code $\to$ tests $\to$ config/docs).*

### 3. Seven-Category Review Audit
Evaluate: **Correctness** (bugs, races, null paths), **Type Safety** (`any`/unsafe casts), **Pattern Compliance**, **Security** (SSRF/XSS/injection/secrets), **Performance** (N+1/indexes/loops/payloads), **Completeness** (tests/migrations/docs), and **Maintainability** (dead code/nesting). Enforce the $\ge 80\%$ confidence gate from `SKILL.md`.

### 4. Local Verification & Decision Rules
Run available typecheck, lint, test, and build commands and capture exact Pass/Fail status.
- **APPROVE:** Zero CRITICAL or HIGH findings, checks pass.
- **REQUEST CHANGES / COMMENT:** Any CRITICAL or HIGH issues (Draft PRs always receive `COMMENT`).
- Publish cleanly via `gh pr review <NUMBER> --approve|--request-changes|--comment --body "..."` or inline line comments (`gh api repos/{owner}/{repo}/pulls/<NUMBER>/reviews`) when authorized.

---

## Part B: Native Formatter Quality Gate (Zero External Hooks)

Run the repository's native formatter check matching each modified file extension before finalizing reviews or PRs:

| Extension | Check Command | Auto-Fix Command |
| :--- | :--- | :--- |
| `.ts`, `.tsx`, `.js`, `.jsx`, `.json`, `.md` | `npx biome check <file>` or `npx prettier --check <file>` | `npx biome check --write <file>` or `npx prettier --write <file>` |
| `.py`, `.pyi` | `ruff format --check <file>` | `ruff format <file>` |
| `.go` | `gofmt -l <file>` | `gofmt -w <file>` |
| `.rs` | `cargo fmt --check` | `cargo fmt` |

*(Prefer detected project-local runner `pnpm exec` / `bunx` / `yarn` / `npx --no-install`; pair with `04-eng--pre-completion-verification` for full lint/typecheck/test passes).*
