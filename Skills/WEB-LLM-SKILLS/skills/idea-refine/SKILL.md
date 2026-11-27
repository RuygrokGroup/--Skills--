---
name: idea-refine
description: "Idea refine: refine raw ideas into actionable, high-leverage concepts using structured divergent and convergent ideation frameworks"
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Idea Refine Protocol

Transform raw, vague ideas into sharp, testable, scope-bounded product or engineering concepts.

## Phase 1: Understand & Diverge

1. **HMW Reframing:** Restate the raw prompt as a crisp `"How Might We help [target user] achieve [outcome] without [friction]?"` statement.
2. **Sharpening Questions (3–5 max):** Target user/ICP, concrete success metric, hard constraints (time, budget, stack), and why existing solutions fail.
3. **Guided Divergence (5–8 Variants):** Generate distinct variations using:
   - **Inversion:** What if the user did zero manual configuration?
   - **Constraint Removal:** What if cost/latency were 10x lower?
   - **SCAMPER (Combine / Simplify / Eliminate):** Strip to the single highest-leverage wedge.

---

## Phase 2: Converge & Pre-Mortem

1. **Feasibility × Impact Matrix:** Rank variants by engineering effort vs. user value.
2. **12-Month Pre-Mortem:** *"Imagine this shipped and failed completely 12 months from now — list the top 3 reasons why."* Convert each failure into an explicit testable assumption.
3. **Select One Wedge:** Recommend a concrete MVP direction with clear rationale.

---

## Phase 3: One-Pager Output (`docs/ideas/<idea-name>.md`)

```markdown
# Idea: <Name>
- **Problem Statement (HMW):** ...
- **Recommended Direction & Why:** ...
- **Top 3 Fatal Assumptions to Validate First:** ...
- **MVP Scope (In):** ...
- **Explicit Not Doing (Out):** ...
- **Next Step:** `interview-me` / `spec-driven-development` / `writing-plans`
```
