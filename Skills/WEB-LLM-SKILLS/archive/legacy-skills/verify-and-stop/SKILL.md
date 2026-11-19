---
name: verify-and-stop
description: Prove completed work satisfies acceptance criteria with the smallest sufficient proof set and stop immediately without expanding scope or adding unrequested edits.
metadata:
  origin: ECC / Caveman
---

# Verify and Stop Skill

The Verify and Stop skill establishes hard completion boundaries for autonomous agents. It prevents agents from continuing into endless loops of unsolicited refactoring, decorative tests, extra formatting, or scope expansion after the core task criteria are satisfied.

## When to Activate

Trigger this skill whenever:
- A feature implementation, bugfix, or refactoring phase has completed
- The user asks to "check", "verify", "test", or "confirm" if a task is finished
- Running final gate checks before PR creation or branch handoff
- Pre-commit verification checks

## Negative Triggers (When NOT to Use)

- The task is in the middle of active feature development (use `tdd-workflow` or `lean-build`)
- Code fails to build or has unresolved type errors (use `build-error-resolver`)

---

## Core Invariants

1. **Smallest Sufficient Proof Set:** Translate acceptance criteria into the narrowest decisive set of verification checks. Run targeted unit/integration tests before running slow full-suite builds.
2. **Zero Post-Green Churn:** Once all acceptance proofs pass, **STOP IMMEDIATELY**. Do not add stylistic polish, do not refactor working code, do not add extra documentation, and do not invent new tests.
3. **No Unrequested Product Edits:** If invoked for verification, do not modify application code unless explicitly authorized to fix discovered defects.
4. **Exact Status Categorization:** Always classify proof results into four unambiguous categories:
   - `PASSED`: Explicitly verified with passing automated proof.
   - `FAILED`: Explicitly executed and failed assertion.
   - `UNAVAILABLE`: Tooling, credentials, or environment not configured.
   - `BLOCKED`: Dependency or upstream system prevented test execution.

---

## Step-by-Step Verification Protocol

### Phase 1: Derive Acceptance Proofs
Map each user requirement directly to an automated verification command:
- Requirement 1 $\rightarrow$ `npm test -- -t "specific test name"`
- Requirement 2 $\rightarrow$ `npm run build` or typecheck command
- Requirement 3 $\rightarrow$ Lint or security audit check

### Phase 2: Execute Proofs (Narrow to Wide)
1. **Focused Gate:** Run the specific unit test or command covering the changed files.
2. **Integration Gate:** Run module-level tests and TypeScript/compiler typechecks.
3. **Full Build Gate (if relevant):** Run production build check only if changes impact package boundaries.

### Phase 3: Deliver Crisp Status & Cease Execution
Cease calling tools immediately. Deliver the standard verification receipt:

```markdown
### Verification Summary
- **Status:** PASSED (or FAILED / BLOCKED)
- **Commands Executed:**
  - `npm test -- test/feature.test.ts`: PASSED (3/3 assertions)
  - `npm run typecheck`: PASSED (0 errors)
- **Unresolved Risks / Out of Scope:** None
- **Completion State:** Work complete. No further edits required.
```

---

## Common Verification Failures & Strict Proof Evidence

Evidence before claims, always. No completion claims without fresh verification evidence:

| Claim | Requires | Not Sufficient (Rejection Criteria) |
|---|---|---|
| **Tests pass** | Test command output showing 0 failures | Previous run, "should pass", extrapolation |
| **Linter clean** | Linter output showing 0 errors | Partial file check, assumed clean |
| **Build succeeds** | Build command exit 0 | Linter passing, compiler not run |
| **Bug fixed** | Original failure scenario reproduced & passes | Implementation touched, assumed resolved |
| **Regression test works** | Verified Red-Green failure/pass cycle | Test passes once without proving red |
| **Subagent completed** | VCS diff inspection confirming edits | Subagent reports "success" |
| **Requirements met** | Line-by-line acceptance criteria mapped | Tests pass but requirement unchecked |

---

## Rationalization Prevention Table

| Excuse | Operational Reality |
|---|---|
| *"Should work now"* | RUN the verification command and prove it. |
| *"I'm confident in this change"* | Confidence is not evidence. |
| *"Just this once without testing"* | Zero exceptions. |
| *"Linter passed"* | Linter does not replace compilation or test suite. |
| *"Subagent said it succeeded"* | Inspect VCS diff independently. |
| *"Partial test check is enough"* | Partial check proves nothing across boundaries. |

---

## Guardrails Checklist
- [ ] Automated proof executed for each acceptance condition
- [ ] No unsolicited code changes introduced after tests passed
- [ ] Results categorized accurately (`PASSED`, `FAILED`, `UNAVAILABLE`, `BLOCKED`)
- [ ] Agent halted tool execution immediately upon verification completion
