---
name: disc-specification-authoring
description: "Use when writing or updating a feature specification before coding. Capture capabilities, requirements and changes to shipped behavior in capability maps, specs and delta specs under docs/specs/."
metadata:
  invocation: user-workflow
---

# Specification Authoring

Write a structured specification before writing code so user and agent share verified acceptance criteria and boundaries. *(For full Markdown templates, delta spec format, rationalizations, and red flags, see [references/spec-templates.md](references/spec-templates.md).)*

- **Inspect Existing Code First:** Read referenced schemas, routes, and architecture before drafting; never ask what the codebase already answers.
- **Discovery Before Spec:** Use `disc-intent-elicitation` to clarify ambiguous intent/turn specs into `### Task N:` plans, and `disc-solution-design-discovery` for open-ended approach exploration and design docs. Use this skill when formal Phase 0 Capability Maps or Phase 1/Delta Specs under `docs/specs/` are required.

---

## When to Use

Starting a project/feature with incomplete requirements, multi-module changes, architectural choices, `>30m` implementations, or evolving a shipped spec via V1/V2 scoping and delta specs. Skip for unambiguous single-line fixes.

---

## The Gated Workflow

```text
SPECIFY (Phase 0 Map + Phase 1 Spec) --> Human Approves --> disc-intent-elicitation
```

### Phase 0: Capability Map (Only When Bundling Multiple Capabilities)
Skip Phase 0 for single-capability features. Decompose first when requirements bundle independently testable modules (e.g. `identity`, `billing`, `notifications`, `reporting`):
- Propose a compact table (`Module id` kebab-case, `Responsibility`, `Depends on` -- acyclic, arrows one way) plus `Build order`.
- Gate human approval on the capability map before writing per-module specs (`docs/specs/capability-map.md`, `docs/specs/<module>.md`).

### Phase 1: Specify (Greenfield) or Delta Spec (Post-Ship)
1. **Surface Assumptions Immediately:** List `ASSUMPTIONS I'M MAKING` before drafting so misunderstandings surface early.
2. **Cover Six Core Areas:** `Objective`, `Commands` (full flags), `Project Structure`, `Code Style` (1 real snippet), `Testing Strategy`, and `Boundaries` (`Always` / `Ask first` / `Never`), plus `Success Criteria` (reframe vague wishes like *"faster"* into measurable targets like `LCP < 2.5s`), `Out of Scope (Deferred)` for V2 ideas, and `Open Questions`.
3. **Storage & Format:** Save under `docs/specs/YYYY-MM-DD-<topic>.md` (or `*-delta.md` for post-ship changes) using [references/spec-templates.md](references/spec-templates.md). If the project already uses OpenSpec, keep its native storage/format instead of duplicating.
4. **Stop After Writing the Spec (CRITICAL):** Summarize the spec + Open Questions, ask for approval, and **STOP YOUR TURN IMMEDIATELY**. Never invoke `disc-intent-elicitation` or edit code in the same turn.

---

## Verification Checklist

- [ ] Covers all six core areas (or Delta Spec objective, criteria, and boundary deltas)
- [ ] Saved under `docs/specs/` (or existing OpenSpec convention); V2 ideas captured under `Out of Scope (Deferred)`
- [ ] Multi-capability work had an approved Phase 0 capability map first
- [ ] Turn ended cleanly awaiting explicit human approval before planning/coding
