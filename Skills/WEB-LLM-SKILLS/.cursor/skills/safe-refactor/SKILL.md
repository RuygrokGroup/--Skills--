---
name: safe-refactor
description: Restructure code while strictly preserving observable runtime behavior. Enforces behavior-preservation boundaries, atomic migration of ownership, buildable intermediate states, and before-and-after proof.
metadata:
  origin: ECC / Caveman
---

# Safe Refactor Skill

The Safe Refactor skill guides architectural reorganization, code consolidation, and technical debt reduction with zero regressions. It strictly isolates structural refactoring from behavioral feature modifications.

## When to Activate

Trigger this skill whenever:
- Consolidating duplicate functions or modules into shared abstractions
- Moving files, modules, or services across architectural layers
- Splitting large files into cohesive smaller submodules (maintaining <400 lines)
- Modernizing deprecated APIs or refactoring to newer language idioms
- Improving readability, type safety, or performance without changing functionality

## Negative Triggers (When NOT to Use)

- Adding new user-facing functionality or changing business logic (use `lean-build` or `tdd-workflow`)
- Fixing incorrect runtime behavior or defects (use `surgical-patch`)
- Cleaning dead code without restructuring (use `refactor-cleaner`)

---

## The 5 Invariants of Safe Refactoring

1. **Strict Behavior Preservation:** All public interfaces, return values, exception types, ordering, and side-effects must remain identical before and after the change.
2. **One Boundary at a Time:** Move or restructure one layer or module at a time. Never perform simultaneous cross-cutting refactors across independent subsystems.
3. **Always Buildable & Testable:** Every intermediate commit and step must compile, typecheck, and pass existing tests.
4. **Zero Dependency & Config Inflation:** Do not introduce new third-party libraries, framework dependencies, or configuration knobs during a refactor.
5. **Dual-Proof Verification:** Capture existing test output *before* touching code, and verify the identical or expanded test suite passes *after* the change.

---

## Step-by-Step Refactoring Protocol

### Step 1: Establish Baseline & Boundary
1. **Define the Scope:** Identify the exact files, functions, and interfaces undergoing refactoring.
2. **Verify Baseline Tests:** Run existing tests to ensure 100% green baseline. If tests are sparse, write characterization tests covering current behavior first.

### Step 2: Extract & Redirect (Non-Destructive)
1. **Create New Structure:** Implement the new module or helper alongside the existing code without deleting old code yet.
2. **Redirect Callers:** Update callers one-by-one to use the new module, confirming compilation and tests pass after each caller is updated.
3. **Deprecate & Remove Old Structure:** Once all references are safely migrated, remove the obsolete code.

### Step 3: Dual-Proof Validation & Cleanup
1. **Run Full Test Suite:** Verify no behavioral regressions.
2. **Run Linter & Typechecker:** Ensure no dangling exports, unused types, or circular dependencies.
3. **Stop & Report:** Document the before-and-after file structure and proof of behavior preservation.

---

## Refactoring Guardrails Checklist
- [ ] Baseline test suite verified green before initiating changes
- [ ] No feature additions or behavior changes mixed into the refactoring PR
- [ ] No new third-party dependencies added
- [ ] Intermediate states remain compilable and testable
- [ ] All public contracts, signatures, and exceptions preserved
- [ ] Dual-proof test verification executed successfully
