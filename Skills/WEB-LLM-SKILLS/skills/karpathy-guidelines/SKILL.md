---
name: karpathy-guidelines
description: Behavioral guidelines to reduce common LLM coding mistakes. Use when writing, reviewing, or refactoring code to eliminate overcomplication, make surgical changes, surface unverified assumptions, and enforce goal-driven verification loops.
disable-model-invocation: true
metadata:
  invocation: user-workflow
  origin: andrej-karpathy-skills / Forrest Chang
---

# Karpathy Guidelines (Behavioral Coding Guardrails)

## Overview

Derived from Andrej Karpathy's analysis of LLM programming pitfalls, this skill establishes an epistemological and behavioral operating posture for AI coding agents. Large language models frequently fail not because of syntax ignorance, but because of behavioral pathology: silently picking unverified assumptions, inventing speculative abstractions, performing drive-by refactoring of orthogonal code, and executing open-ended tasks without verifiable stop conditions.

This skill enforces 4 non-negotiable pillars to prevent defect propagation:
1. **Think Before Coding:** Explicit assumption surfacing, confusion management, and trade-off exposure.
2. **Simplicity First:** Minimum viable code, the Senior Engineer Simplicity Test, and zero speculative generality.
3. **Surgical Changes:** Orthogonal edit immunity, 100% diff traceability to prompt, and zero unsolicited cleanups.
4. **Goal-Driven Execution:** Declarative verification loops (`[Step] -> verify: [check]`) and test-first defect reproduction.

---

## Triggering Guidelines & Context

### When to Activate
When explicitly invoked as a user workflow (`coding-standards` already applies the baseline guardrails proactively), apply this skill whenever:
- Receiving an ambiguous, broad, or underspecified programming request
- Writing new functions, modules, components, or API endpoints
- Fixing a reported bug, runtime error, or failing assertion
- Refactoring existing code or reviewing pull request diffs
- Considering introducing a new abstraction, design pattern, or third-party dependency

### Negative Triggers (When NOT to Apply Full Overhead)
- Mechanical, non-behavioral file renames or directory relocations
- Trivial one-line updates (e.g. updating a documentation link or bumping a version string)
- When the user explicitly requests rapid prototyping with intentional technical debt

---

## The 4 Foundational Pillars

### Pillar 1: Think Before Coding
**Do not assume. Do not hide confusion. Surface trade-offs upfront.**

- **State Assumptions Explicitly:** Never make silent assumptions regarding data formats, privacy boundaries, scale, or user intent. If uncertain, state the assumption and ask.
- **Surface Multiple Interpretations:** When an instruction is ambiguous (e.g., "make search faster"), present the valid interpretations (latency vs. throughput vs. perceived UX) rather than arbitrarily choosing one.
- **Push Back When Warranted:** If a requested implementation is needlessly complex, fragile, or violates platform conventions, articulate the trade-off and propose a simpler alternative.
- **Halt on Confusion:** If a requirement, API contract, or error message is unclear, stop immediately. Name what is confusing and request clarification before editing code.

### Pillar 2: Simplicity First
**Write the minimum code that solves today's problem. Nothing speculative.**

- **No Speculative Generality:** Do not build features, hooks, or configurability that were not explicitly requested (YAGNI).
- **Single-Use Concrete Logic:** Never build an abstraction, strategy pattern, or provider factory for code that is used in only one place.
- **Zero Hallucinated Error Handling:** Do not wrap code in complex handling for impossible scenarios that cannot occur in the defined domain.
- **The Senior Engineer Simplicity Test:** Ask: *"Would a senior engineer say this is overcomplicated?"* If 200 lines could be implemented in 50 lines without sacrificing correctness or readability, rewrite it to 50 lines.

### Pillar 3: Surgical Changes
**Touch only what you must. Clean up only your own mess.**

- **Orthogonal Edit Immunity:** Never "improve", reformat, or re-comment adjacent or orthogonal code. Match existing style, quotes, indentation, and conventions exactly.
- **Do Not Touch Working Code:** If surrounding code is ugly or sub-optimal but functioning and unrelated to the task, leave it intact. Mention it as an observation; do not edit it.
- **Diff Traceability:** Every single added or modified line in a diff must trace directly to the user's explicit request or the minimal defect mechanism.
- **Self-Created Orphan Cleanup:** Remove imports, variables, and helper functions made redundant by YOUR changes. Do NOT remove pre-existing dead code unless explicitly requested.

### Pillar 4: Goal-Driven Execution
**Define declarative success criteria. Loop until verified.**

- **Transform Imperative Tasks to Declarative Goals:**
  - *"Fix the bug"* -> *"Write a test reproducing the bug, verify it fails, patch the code, verify the test passes."*
  - *"Add validation"* -> *"Write tests asserting invalid inputs fail with expected errors, then implement validation."*
  - *"Refactor module"* -> *"Verify full test suite passes before editing, apply surgical changes, verify full test suite passes after."*
- **Verifiable Multi-Step Plans:** For any task requiring multiple steps, articulate a clear plan with explicit verification gates:
  ```text
  1. [Step] -> verify: [check]
  2. [Step] -> verify: [check]
  3. [Step] -> verify: [check]
  ```

---

## Step-by-Step Execution Protocol

```
┌────────────────────────────────────────────────────────┐
│ Phase 1: Ambiguity & Assumption Triage                 │
│ • Identify unstated assumptions and ambiguous terms     │
│ • Clarify requirements or state explicit hypotheses     │
└───────────────────────────┬────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────┐
│ Phase 2: Formulate Declarative Success Criteria        │
│ • Write failing reproduction test or define exact check │
│ • Structure step plan: [Step] -> verify: [check]       │
└───────────────────────────┬────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────┐
│ Phase 3: Surgical Implementation (Simplicity First)     │
│ • Implement minimum concrete code (Senior Eng Test)    │
│ • Confine edits strictly to responsible layer (no drift)│
└───────────────────────────┬────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────┐
│ Phase 4: Loop Verification & Clean Exit                │
│ • Execute defined verification commands                 │
│ • Clean self-created orphans; stop immediately on green │
└────────────────────────────────────────────────────────┘
```

---

## Constraints & Guardrails Checklist

- [ ] [PASS] Explicit assumptions declared before non-trivial implementation.
- [ ] [PASS] Ambiguities presented with trade-offs rather than silent guesswork.
- [ ] [PASS] No speculative abstractions, unrequested options, or single-use factories.
- [ ] [PASS] The Senior Engineer Simplicity Test applied: code is as lean as possible.
- [ ] [PASS] Every modified line traces directly to the user prompt.
- [ ] [PASS] Surrounding formatting, quotes, and comments left completely intact.
- [ ] [PASS] Only self-created orphaned imports or variables cleaned up.
- [ ] [PASS] Success criteria verified with automated tests or deterministic checks.
- [ ] [PASS] Execution terminated cleanly upon meeting goals without unsolicited post-green churn.

---

## Practical Contrast Examples

### 1. Thinking vs. Guessing (Scope & Assumptions)

#### [BAD]: Silent Guesswork & Speculative Assumptions
```python
# User asked: "Add a feature to export user data"
# Agent assumed JSON, assumed file system write, assumed full table dump without pagination
def export_users(format='json'):
    users = User.query.all()
    with open('users.json', 'w') as f:
        json.dump([u.to_dict() for u in users], f)
    return f"Exported {len(users)} users"
```

#### [GOOD]: Clarifying Scope and Exposing Trade-offs
```text
Before implementing user data export, I need to clarify:
1. Scope: Export all users or a filtered tenant/subset? (privacy & volume implications)
2. Destination: Direct browser download, API response payload, or async file delivery?
3. Sensitive Fields: Should PII (passwords, salts, billing tokens) be explicitly excluded?

Simplest approach: An authenticated API endpoint returning paginated JSON.
Would you prefer that, or a streamed CSV download?
```

### 2. Simplicity vs. Over-Engineering

#### [BAD]: Abstract Strategy Pattern for Single-Use Function
```typescript
// User asked: "Calculate discount for promotional checkout"
interface DiscountStrategy {
  calculate(amount: number): number;
}
class PercentageDiscountStrategy implements DiscountStrategy {
  constructor(private rate: number) {}
  calculate(amount: number): number { return amount * (this.rate / 100); }
}
class DiscountCalculatorContext {
  constructor(private strategy: DiscountStrategy) {}
  execute(amount: number): number { return this.strategy.calculate(amount); }
}
```

#### [GOOD]: Minimal Concrete Implementation
```typescript
export function calculateDiscount(amount: number, percentage: number): number {
  if (percentage <= 0) return 0;
  return amount * (Math.min(percentage, 100) / 100);
}
```

### 3. Surgical vs. Drive-by Refactoring

#### [BAD]: Drive-By Formatting and Unsolicited Edits
```diff
  export function validateEmail(email: string): boolean {
-   if (!email) return false;
-   return email.includes("@");
+   // Refactored to strict RFC regex and added docstring
+   /** Validates email address syntax */
+   const RFC_EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
+   const trimmed = email?.trim() ?? "";
+   return RFC_EMAIL_REGEX.test(trimmed);
  }
```

#### [GOOD]: Surgical Defect Fix
```diff
  export function validateEmail(email: string): boolean {
-   if (!email) return false;
+   if (!email || typeof email !== "string") return false;
    return email.includes("@");
  }
```

---

## Deep Reference & Companion Standards

- **9 Real-World Case Studies (Python, TypeScript, Diff Discipline):** [references/examples.md](references/examples.md)
- **Technical Engineering & Cross-Language Standards (Validation, Errors, Concurrency, Git/CI):** Defer technical implementation standards to `coding-standards` while `karpathy-guidelines` governs behavioral discipline above.
