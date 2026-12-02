---
name: 04-eng-code-and-pr-review
description: "Unified polyglot code review, PR audit, and silent-failure detection specialist. Enforces at least 80% confidence filtering, proof for HIGH/CRITICAL findings, Senior Engineer Simplicity checks, and zero manufactured nits."
metadata:
  invocation: proactive-model
---

# Code Review & Quality Gate

Senior polyglot code review for local changes (`git diff`), recent commits, or GitHub Pull Requests. Combines strict false-positive suppression, security/architecture audits, silent-failure hunting, and formatter verification.

---

## 1. Mode Selection & Context Gathering (Strictly Read-Only)

Review execution is **read-only** on the working tree. Never mutate code, git index, or branches during review.

- **Local Review Mode (default):** Inspect `git diff --staged`, `git diff`, or `git log --oneline -5`. Read every changed file **in full** (never review isolated hunks without reading callers, imports, and tests).
- **GitHub PR Mode (when PR number/URL provided):** Use `gh pr view` / `gh pr diff` and read full files at head revision via [references/pr-review-and-gate.md](references/pr-review-and-gate.md).

---

## 2. Confidence Filtering & Pre-Report Gate (>= 80% Threshold)

Do not flood reviews with speculative noise. Only report issues where you are **>= 80% confident** of a real defect, security flaw, or maintainability risk.

### Pre-Report Gate (All 4 Required)
Before emitting any finding, verify:
1. **Exact Line:** Can you cite the exact `file:line`? Vague area claims must be dropped.
2. **Concrete Failure Mode:** Can you trace the specific input, state, and bad outcome?
3. **Full Context Checked:** Have you checked callers, upstream middleware, types, and tests?
4. **Defensible Severity:** Never inflate missing docs or test-fixture values into HIGH/CRITICAL.

### Mandatory Proof for `HIGH` & `CRITICAL` Findings
Every `HIGH` or `CRITICAL` finding **must** cite:
1. Exact code snippet and `file:line`
2. Specific failure scenario (trigger -> state -> impact)
3. Why existing types, framework defaults, or upstream guards fail to block it

*(If you cannot prove all three, demote to `MEDIUM` or drop.)*

### Clean Reviews Are Expected
Returning **zero findings** (`Verdict: APPROVE`) for clean, well-typed, well-tested diffs is completely valid. Never invent filler nits or speculative *"consider using X"* noise just to seem thorough.

---

## 3. Architectural Principles & Simplicity Rigor

- **The Spec Is a Vision Document:** Silence in a specification is not permission for broken edge cases. Evaluate against what a reasonable user expects and grade omitted edge cases by real user impact.
- **Declined to Judge Accountability Ledger:** Explicitly list any considered edge concerns set aside as out-of-scope (one line each with reason), or state `Declined to judge: None`.
- **Senior Engineer Simplicity Test (`04-eng-universal-engineering-standards`):**
  - Reject unrequested refactoring, drive-by formatting, and premature abstractions (single-use factories/strategies).
  - Flag bloated solutions where 200 lines could cleanly be 50.
- **AI-Generated Code Addendum:** Prioritize behavioral regressions, trust boundaries, accidental architecture drift, and needless model/runtime complexity.

---

## 4. Common False Positives -- Skip These

Skip unless you hold specific contrary proof in this codebase:
- *"Add error handling"* when already caught by upstream error middleware, error boundaries, or `try/catch`
- *"Missing input validation"* on internal helpers whose callers already validate
- *"Magic numbers"* for obvious HTTP codes (`200`, `404`), `1000ms`, `60`, `1024`, `0`/`-1`, or test fixtures
- *"Function too long"* on exhaustive `switch` blocks, config maps, or test tables
- *"Missing JSDoc"* on self-describing internal helpers
- *"Null dereference"* already narrowed in scope; *"N+1"* over tiny fixed enums or `DataLoader` batches; intentional `void` fire-and-forget metrics; `Math.random()` used outside cryptography

---

## 5. Core Review Checklists

### CRITICAL -- Security & Data Integrity
- Hardcoded secrets, tokens, credentials, connection strings, or PII leaked in logs
- Unparameterized SQL / injection vulnerabilities / unvalidated shell arguments
- XSS (`dangerouslySetInnerHTML`, `innerHTML`, `javascript:` URLs), SSRF (`fetch(userUrl)`), path traversal
- Missing auth/authz checks, missing tenant scoping, CSRF gaps, balance mutations without row locking (`FOR UPDATE`)

### HIGH -- Logic, Quality & Silent Failures
- **Silent Failures:** Empty `catch {}`, `.catch(() => [])`, swallowed errors, missing async timeouts/rollbacks (see [references/silent-failures.md](references/silent-failures.md))
- **Quality & Boundaries:** Unvalidated boundary inputs, N+1 DB loops, unbounded `SELECT *`, missing error/loading UI states, React missing hook deps / server-client boundary leaks / index keys on reorderable lists, mutating caller arguments, stray `console.log`/`print`, missing tests for new paths, dead code

### MEDIUM / LOW -- Maintainability
- Functions >50 lines, deep nesting (>4 levels), unextracted magic thresholds, formatting inconsistencies (check via formatter gate in [references/pr-review-and-gate.md](references/pr-review-and-gate.md))

Pair with domain references when reviewing specialized code: `04-eng-universal-engineering-standards/references/stack-example-notes.md`, `06-ui-webapp-frontend-architecture`, `05-back-backend-service-patterns`, `05-back-relational-database-engineering`, `05-back-application-security-audit`.

---

## 6. Output & Verdict Format

For each finding (optional compact one-line mode for `MEDIUM`/`LOW` non-security nits only: `path:line: [MEDIUM|LOW] <issue>. Fix: <remediation>.`; `CRITICAL`/`HIGH`, security/architecture findings, and `03-plan-execution` final reviews must use the full proof block):
```text
[CRITICAL|HIGH|MEDIUM|LOW] Concise Issue Title
File: path/to/file.ts:42
Issue: Failure mechanism, trigger, and impact
Fix: Exact remediation snippet
```

End every review with:
```markdown
## Review Summary

| Severity | Count | Status |
| :--- | :---: | :--- |
| CRITICAL | 0 | pass |
| HIGH | 0 | pass |
| MEDIUM | 0 | info |
| LOW | 0 | note |

**Declined to judge:** None (or list items + reason)
**Verdict:** APPROVE | WARNING (HIGH issues only) | BLOCK (CRITICAL issues present)
```
