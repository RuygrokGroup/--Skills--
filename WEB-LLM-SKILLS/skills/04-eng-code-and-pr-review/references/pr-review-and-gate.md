# GitHub PR Review & Formatter Quality Gate

Complements [SKILL.md](../SKILL.md) with multi-phase GitHub PR review workflows and native single-file formatting gates.

---

## Part A: GitHub Pull Request Review Mode

### 1. Fetch & Orient
* Resolve PR via number, URL, or branch (`gh pr view <NUMBER> --json ...` and `gh pr diff <NUMBER>`). *(If `gh` is unavailable, run local git diff review instead).*
* Read repository rules, contributing docs, and any linked PRDs/plans for intent.

### 2. Full-Context Head Inspection
Read every modified/added file **in full** (not just diff hunks) via local head checkout or `gh api` (skipping deletions `D`, resolving renames, and guarding large `>1 MB` blobs via `size`):
```bash
gh pr diff <NUMBER> --name-status | awk '$1 != "D" {print $NF}' | while IFS= read -r file; do
  size=$(gh api "repos/{owner}/{repo}/contents/$file?ref=<head-branch>" --jq '.size // 0' 2>/dev/null || echo 0)
  if [ "$size" -gt 1048576 ]; then
    echo "SKIP >1MB blob: $file ($size bytes) -- inspect via local git show"
    continue
  fi
  gh api "repos/{owner}/{repo}/contents/$file?ref=<head-branch>" --jq '.content' | base64 -d
done
```
*(Large PRs >50 files: warn about scope and prioritize source code -> tests -> config/docs).*

### 3. Seven-Category Review Audit
Evaluate: **Correctness** (bugs, races, null paths), **Type Safety** (`any`/unsafe casts), **Pattern Compliance**, **Security** (SSRF/XSS/injection/secrets), **Performance** (N+1/indexes/loops/payloads), **Completeness** (tests/migrations/docs), and **Maintainability** (dead code/nesting). Enforce the >= 80% confidence gate from `SKILL.md`.

### 4. Local Verification & Decision Rules
Run available typecheck, lint, test, and build commands and capture exact Pass/Fail status.
- **APPROVE:** Zero CRITICAL or HIGH findings, checks pass.
- **REQUEST CHANGES / COMMENT:** Any CRITICAL or HIGH issues (Draft PRs always receive `COMMENT`).
- Publish cleanly via `gh pr review <NUMBER> --approve|--request-changes|--comment --body "..."` or inline line comments (`gh api repos/{owner}/{repo}/pulls/<NUMBER>/reviews`) when authorized.

---

## Part B: Native Formatter Quality Gate (Read-Only Check)

During read-only review, run **only** the formatter check command matching each modified file extension. Never run `--write` / auto-fix commands during a read-only review -- include them solely as remediation hints for the author:

| Extension | Read-Only Review Check | Author Remediation Hint (Do Not Run in Review) |
| :--- | :--- | :--- |
| `.ts`, `.tsx`, `.js`, `.jsx`, `.json`, `.md` | `npx biome check <file>` or `npx prettier --check <file>` | `npx biome check --write <file>` or `npx prettier --write <file>` |
| `.py`, `.pyi` | `ruff format --check <file>` | `ruff format <file>` |
| `.go` | `gofmt -l <file>` | `gofmt -w <file>` |
| `.rs` | `cargo fmt --check` | `cargo fmt` |

*(Prefer detected project-local runner `pnpm exec` / `bunx` / `yarn` / `npx --no-install`; pair with `04-eng-pre-completion-verification` for full lint/typecheck/test passes).*
