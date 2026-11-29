---
name: 04-eng--minimal-defect-patching
description: Fix bugs and small behavior defects at the narrowest responsible layer. Enforces strict zero-drift guardrails, minimal diffs, regression proof, and prohibits unrelated cleanups.
disable-model-invocation: true
metadata:
  invocation: router-on-demand
---

# Surgical Patch Skill

The Surgical Patch skill enforces high-discipline, zero-drift bug remediation. When an agent is tasked with fixing a bug or unexpected behavior, it must change only the narrowest layer responsible, avoid scope creep, and provide regression proof.

## When to Activate

Trigger this skill whenever:
- Fixing an existing bug, defect, or edge-case failure
- Resolving a runtime exception or failed assertion
- Addressing an unexpected behavior report
- Applying a minimal hotfix in a production or release branch

## Negative Triggers (When NOT to Use)

- Adding a new product feature (use `04-eng--test-driven-development` or `03-plan--inline-plan-execution`)
- Restructuring clean code or removing dead code without changing behavior (use `04-eng--behavior-preserving-refactoring`)
- The root cause is still unknown or ambiguous (use `04-eng--root-cause-debugging` first)

---

## The 5 Invariants of a Surgical Patch

1. **Narrowest Responsible Layer:** Always modify the exact function or statement where the invariant broke. Never patch a symptoms layer upstream (e.g. adding a null check in the UI) if the defect originates in data transformation or the API layer.
2. **Preserve Surrounding Behavior:** Do not change function signatures, return shapes, or side effects unless the bug fix explicitly demands it.
3. **Zero "Drive-By" Cleanup:** Strictly forbid renaming variables, reformatting unrelated lines, refactoring surrounding code, or updating dependencies outside the fix.
4. **Focused Regression Proof:** Add or update *only* the specific unit or integration test that reproduces the bug and proves it cannot regress.
5. **Exact Match & Minimal Diffs:** Every replacement block must match existing code whitespace and characters exactly without unnecessary churn.

---

## Step-by-Step Execution Protocol

### Phase 1: Reproduce & Localize
1. **Capture the Failing Case:** Write a minimal failing test or reproduction command that demonstrates the incorrect behavior.
2. **Trace the Mechanism:** Follow the call stack down to the single boundary or condition that computes the wrong value.
3. **Verify Pre-Existing State:** Ensure existing test suite passes (except for the failing case).

### Phase 2: Formulate Minimal Patch
1. **Identify Single Seam:** Choose the minimal statement, condition, or expression to change.
2. **Verify Blast Radius:** Check all callers of the target function to ensure no unintended side effects.
3. **Apply In-Place Fix:** Apply the minimal change without touching adjacent lines or comments.

### Phase 3: Regression Proof & Exit
1. **Run Regression Test:** Verify the previously failing test now passes.
2. **Run Nearest Affected Gate:** Run tests in the same module/package to verify no regressions.
3. **Stop Immediately:** Do not continue editing or polishing. Report the root cause, the exact diff, and the passing proof.

---

## Bad vs. Good Practice Examples

### [BAD]: Scope Creep & Drive-By Cleanup
```typescript
// Changing formatting, renaming identifiers, and adding unrequested helpers
- export function calculateDiscount(price: number, code: string): number {
-   if (code == "SUMMER") return price * 0.9;
-   return price;
- }
+ export const computePromotionalDiscount = (price: number, promoCode?: string): number => {
+   // Refactored to arrow function and cleaned up naming
+   if (!promoCode) return price;
+   const normalized = promoCode.trim().toUpperCase();
+   const DISCOUNT_MAP: Record<string, number> = { SUMMER: 0.1, WINTER: 0.15 };
+   return price * (1 - (DISCOUNT_MAP[normalized] ?? 0));
+ };
```

### [GOOD]: Surgical Patch
```typescript
export function calculateDiscount(price: number, code: string): number {
-   if (code == "SUMMER") return price * 0.9;
+   if (code?.trim().toUpperCase() === "SUMMER") return price * 0.9;
    return price;
}
```

---

## Guardrails Checklist
- [ ] Bug reproduced before fix applied
- [ ] Changed lines strictly limited to the defect mechanism
- [ ] No unrelated files, variables, or functions altered
- [ ] Regression test added or existing test updated to assert fix
- [ ] Nearest test suite passes
- [ ] Agent stopped execution without unsolicited follow-up edits

## Anti-Rationalization Guardrails

| Common Excuse | Reality / Enforced Mandate |
| :--- | :--- |
| *"While fixing this line, I'll clean up naming/formatting nearby."* | Drive-by cleanups cause unrelated diff noise and subtle regressions. Change only the defect mechanism. |
| *"I can infer the bug by reading without adding a regression test."* | Without a reproducing regression test, the same defect can reappear in the next commit. |
