---
name: 08-work--technical-doc-coauthoring
description: "Collaborative doc co-authoring: 3-stage drafting with Subagent Reader Testing to eliminate blind spots and verify clarity"
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Collaborative Doc Co-Authoring & Reader Testing

Guide structured creation of high-stakes technical documents (PRDs, RFCs, ADRs, specs, decision docs) with adversarial reader verification.

## Stage 1: Context & Constraint Gathering

Before drafting prose, clarify only what is missing in one concise batch:
1. **Target Audience & Decision:** Who reads this, and what decision/action must it unlock?
2. **Hard Constraints:** Timeline, architecture boundaries, non-goals, compliance/security limits.
3. **Required Template / Length:** Target format (`RFC`, `ADR`, `PRD`) and depth.

---

## Stage 2: Iterative Section-by-Section Drafting

1. **Outline First:** Agree on section headings and 1-line scope per section before writing full body prose.
2. **Scaffold & Critique:** Draft one cohesive section at a time using concrete tables, typed contracts, and explicit trade-offs—zero filler paragraphs.
3. **Explicit Non-Goals:** Every RFC/PRD must include an **Out of Scope / Non-Goals** section to prevent silent scope drift.

---

## Stage 3: Blind Subagent Reader Testing (Exit Gate)

Before declaring a critical spec/RFC ready:
1. Write **3–5 realistic reader questions** a newcomer or reviewer would ask (edge cases, failure modes, ownership, rollback).
2. Dispatch a fresh subagent (or read with zero prior context) given **only the drafted document** + those questions:
   ```text
   Read ONLY the attached document and answer these 4 questions strictly from its text.
   Flag any ambiguity, undefined term, or missing failure mode as [GAP].
   ```
3. Fix every `[GAP]` directly inside the document until an isolated reader answers every question accurately without external verbal explanation.
