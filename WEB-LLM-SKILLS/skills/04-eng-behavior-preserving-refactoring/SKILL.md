---
name: 04-eng-behavior-preserving-refactoring
description: "Restructure or simplify code and remove dead code while strictly preserving observable runtime behavior. Enforces behavior-preservation boundaries, buildable intermediate states, and dual-proof test verification."
metadata:
  invocation: on-demand
---

# Safe Refactor & Simplification

Guides architectural cleanup, readability simplification, and dead-code removal with **zero behavioral regressions**. Strictly isolates structural refactoring from feature additions or bug fixes.

---

## When to Activate (and When NOT to)
- **Use for:** Consolidating duplicates, splitting large files (<~400 lines target when splitting cohesive modules; 800 lines hard ceiling per `04-eng-universal-engineering-standards`), extracting deeply nested blocks with early returns, simplifying `async/await` chains, unwinding over-abstracted single-use wrappers, or safely removing dead code/unused imports/exports.
- **Do NOT use for:** Adding new features (`04-eng-test-driven-development`), fixing broken runtime behavior (`04-eng-minimal-defect-patching`), or unrequested formatting churn outside active scope (`04-eng-universal-engineering-standards`).

---

## Anti-Rationalization Guardrails

| Common Excuse | Reality / Enforced Mandate |
| :--- | :--- |
| *"It's just moving files/renaming, no need to run tests before and after."* | Refactors break subtle imports, dynamic requires, and serialization contracts. Prove tests pass before AND after. |
| *"I noticed a bug / missing feature while cleaning up, I'll fix/add it in the same diff."* | Mixing structural refactoring with behavioral edits destroys review traceability. Keep them separate. |
| *"A test failed after simplifying, I'll update the assertion to match."* | Failed assertions prove your refactor changed behavior. Revert or fix the refactor--never relax assertions. |

---

## The 5 Invariants of Safe Refactoring

1. **Strict Behavior Preservation:** Public interfaces, return values, exceptions, ordering, and side effects stay identical before and after.
2. **Clarity Over Cleverness (Code Simplification):** Prefer early returns, descriptive naming, explicit destructuring, and linear control flow over nested ternaries or single-use premature abstractions.
3. **One Boundary at a Time:** Restructure one module or layer per step; never combine unrelated subsystem refactors.
4. **Zero Dependency & Config Inflation:** Never introduce new libraries or config knobs during refactoring.
5. **Dual-Proof Verification:** Run existing tests green *before* touching code (adding characterization tests first if untested) and prove the suite + typecheck + lint stay green *after* each change.

---

## Execution Protocol

1. **Establish Baseline:** Define exact target scope and verify baseline tests pass cleanly.
2. **Extract & Redirect (Non-Destructive):** Introduce simplified structure alongside old code, redirect callers incrementally, verify build/tests at each step, then delete legacy code.
3. **Simplify Readability & Dead Code:** Remove unused imports, dead locals, stray `console.log`/`print`, and commented-out code. For repo-wide dead code cleanup (`knip`, `vulture`, `deadcode`, `cargo-udeps`), follow the safety-tiered deletion loop in [references/dead-code-cleanup.md](references/dead-code-cleanup.md).
4. **Dual-Proof Validation & Stop:** Re-run full test suite, typechecker, and linter cleanly, then stop and report before/after structure.
