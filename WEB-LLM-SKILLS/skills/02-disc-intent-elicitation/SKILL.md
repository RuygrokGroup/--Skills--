---
name: 02-disc-intent-elicitation
description: Clarifies what the user actually wants (one-question-at-a-time interview with 70% codebase-backed auto-decisions up to ~95% intent confidence) and produces a contract-bound implementation plan before coding. Works in both normal agent sessions and planning mode.
metadata:
  invocation: user-workflow
---

# Intent Elicitation & Implementation Planning

## Overview

People often ask for a convention (*"build a dashboard"*, *"make it faster"*) rather than the underlying outcome. Catching that mismatch and grounding technical decisions in the codebase before touching code avoids 10x rework later.

`02-disc-intent-elicitation` unifies requirement clarification and implementation planning for both normal agent sessions and planning mode. *(For worked examples, red flags, PRD/risk templates, and plan examples, see [references/examples-and-guardrails.md](references/examples-and-guardrails.md) and [references/prd-risk-and-discovery.md](references/prd-risk-and-discovery.md).)*

---

## When to Use & Constraints

**Apply when:** clarifying what the user actually wants (who, why, success criteria, binding constraints) on an ambiguous ask, or turning settled requirements/specs into a step-by-step `### Task N:` implementation plan. *(Use `02-disc-solution-design-discovery` for open-ended approach brainstorming/design docs, and `02-disc-specification-authoring` for formal capability maps/specs.)*
**Skip when:** unambiguous small fixes, pure read-only info queries, or confidence is already `>= 95%` and no multi-file plan is needed.
**Fast-path rule:** For routine tasks (bug fixes, adding an endpoint, a database column, a UI component with clear specs), skip the full discovery chain and proceed directly to the relevant `04-eng-*`, `05-back-*`, or `06-ui-*` skill.
**Safety Guard:** Never treat assumed answers as authorization for security changes, financial transactions, legal compliance, or irreversible/destructive actions -- flag those explicitly for verification.

---

## The Process

### Step 0: Ground in Existing Context First
Read referenced files and connected code (*Look Before You Ask*) before asking anything. Never ask what the codebase already answers.

### Step 1: Hypothesize With a Confidence Number
State your current 1-sentence hypothesis and an honest `0-100%` confidence score. If `< 70%`, append what is still missing on the same line:
```text
HYPOTHESIS: You want a way to answer "how are we doing?" in standup, and "dashboard" was the convention that came to mind.
CONFIDENCE: ~30% -- missing: who it's for, what "metrics" means, and what success looks like
```

### Step 2: Ask One Question at a Time With a Guess Attached
```text
Q: <one focused question>
GUESS: <your hypothesis for the answer, with reasoning>
```
Wait for the reply before asking the next question. Never batch multiple questions: subsequent questions depend on the first answer, and reacting to a committed wrong guess exposes assumptions faster than generating answers from scratch. Occasionally guess boldly so an agreeable user pushes back.

### Step 3: Probe "Want vs. Should Want"
When the user answers with best-practice buzzwords (*"scalable"*, *"clean architecture"*, *"standard approach"*), ask:
> *"If you didn't have to justify this to anyone, what would you actually want?"*

### Step 4: Restate Intent in the User's Own Words
Once confidence reaches **~95%** (*test: can you predict their reaction to the next 3 questions?* -- if stuck after several rounds, pause and flag the missing foundation), write back a tight 6-line restate (`Out of scope` is mandatory):
```text
Here's what I now think you want:

- Outcome:      <one line>
- User:         <one line -- who benefits>
- Why now:      <one line -- what changed>
- Success:      <one line -- how we know it worked>
- Constraint:   <one line -- the binding limit>
- Out of scope: <one line -- what we're explicitly not doing>

Yes / no / refine?
```

### Step 5: Explicit Confirmation & Terminal Stop Rule (CRITICAL)
Do **not** accept *"Whatever you think is best"* (re-frame as two concrete choices), *"Sounds good"*, or *"Sure, let's go"* (ask *"Anything you'd refine?"*). Loop until an explicit **"yes"**.

When confirmed:
1. Deliver the confirmed Statement of Intent (and if a multi-file implementation plan is needed, write it to `docs/plans/YYYY-MM-DD-<feature-name>.md` using `### Task N:` headings, exact file paths/signatures, TDD steps, and a `## Clarifications & Presumed Decisions (Confidence >= 70%)` section for codebase-derived defaults).
2. Offer downstream paths: execute via `03-plan-execution`, draft formal specs via `02-disc-specification-authoring`, or explore approaches via `02-disc-solution-design-discovery`.
3. **Wait for explicit user approval** before modifying production code.
