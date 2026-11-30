---
name: 02-disc-intent-elicitation
description: Extracts what the user actually wants instead of what they assume they should ask for via a one-question-at-a-time interview until ~95% confidence before planning or coding.
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Intent Elicitation

## Overview

People often ask for a convention (*"build a dashboard"*, *"make it faster"*) rather than the underlying outcome. Catching that mismatch before specs or code exist avoids 10x rework later.

`02-disc-intent-elicitation` runs before `02-disc-solution-design-discovery` (approach exploration) and `02-disc-specification-authoring` (formal specs), asking one question at a time with your best guess attached until you can predict what the user will say next. *(For worked examples, rationalizations, and red flags, see [references/examples-and-guardrails.md](references/examples-and-guardrails.md).)*

---

## When to Use & Constraints

**Apply when:** the ask lacks *who*, *why*, *success*, or *binding constraints*; uses vague conventions; forces silent assumptions; or the user asks (*"interview me"*, *"grill me"*).
**Skip when:** unambiguous small fixes, pure read-only info queries, or confidence is already `>= 95%`.
**Fast-path rule:** For routine tasks (bug fixes, adding an endpoint, a database column, a UI component with clear specs), skip the full discovery chain and proceed directly to the relevant `04-eng-*` or `05-back-*` skill. Reserve the full elicitation → discovery → spec → plan chain for greenfield features, ambiguous requirements, or multi-day projects.
**Live-user constraint:** Do **not** run in CI, scheduled runs, or `03-plan-bounded-autonomous-loops` — flag underspecified asks as blockers instead of guessing.

---

## The Process

### Step 0: Ground in Existing Context First
Read referenced files and connected code per `02-disc-solution-design-discovery` (*Look Before You Ask*) before asking anything. Never ask what the codebase already answers.

### Step 1: Hypothesize With a Confidence Number
State your current 1-sentence hypothesis and an honest `0–100%` confidence score. If `< 70%`, append what is still missing on the same line:
```text
HYPOTHESIS: You want a way to answer "how are we doing?" in standup, and "dashboard" was the convention that came to mind.
CONFIDENCE: ~30% — missing: who it's for, what "metrics" means, and what success looks like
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
Once confidence reaches **~95%** (*test: can you predict their reaction to the next 3 questions?* — if stuck after several rounds, pause and flag the missing foundation), write back a tight 6-line restate (`Out of scope` is mandatory):
```text
Here's what I now think you want:

- Outcome:      <one line>
- User:         <one line — who benefits>
- Why now:      <one line — what changed>
- Success:      <one line — how we know it worked>
- Constraint:   <one line — the binding limit>
- Out of scope: <one line — what we're explicitly not doing>

Yes / no / refine?
```

### Step 5 & 6: Explicit Confirmation & Terminal Stop Rule (CRITICAL)
Do **not** accept *"Whatever you think is best"* (re-frame as two concrete choices), *"Sounds good"*, or *"Sure, let's go"* (ask *"Anything you'd refine?"*). Loop until an explicit **"yes"**.

When confirmed:
1. Deliver the confirmed Statement of Intent.
2. Offer downstream paths (save to `docs/intent/[topic].md` if approved, draft spec via `02-disc-specification-authoring`, or explore approaches via `02-disc-solution-design-discovery`).
3. **STOP YOUR TURN IMMEDIATELY.** Do not invoke tools or start downstream work in this turn.
