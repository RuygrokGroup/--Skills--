---
name: doc-coauthoring
description: "Collaborative doc co-authoring: 3-stage drafting with Subagent Reader Testing to eliminate blind spots and verify clarity"
metadata:
  invocation: user-workflow
---

# Collaborative Doc Co-Authoring & Reader Testing

Guide users through structured document creation (PRDs, RFCs, specs, decision docs) with adversarial reader verification.

## Core Mandates
1. **Stage 1 (Context Gathering):** Proactively extract intent, constraints, template requirements, and domain background before drafting.
2. **Stage 2 (Refinement & Structure):** Iteratively draft section by section, ensuring high-density signal and zero conversational fluff.
3. **Stage 3 (Reader Testing):** Invoke a fresh subagent with zero prior conversation context to test predicted reader questions, surfacing false assumptions and ambiguities.
4. **Exit Gate:** Document is ready only when the isolated reader agent answers all verification questions without confusion.

