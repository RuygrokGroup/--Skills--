# Specification Templates & Guardrails

Companion reference for `02-disc-specification-authoring`. Contains the full Specification template, Delta Spec template, rationalizations, and red flags.

---

## 1. Full Specification Template (`docs/specs/YYYY-MM-DD-<topic>.md`)

```markdown
# Spec: [Project/Feature Name] -- V[N]

## Objective
[What we're building and why. User stories or acceptance criteria.]

## Tech Stack
[Framework, language, key dependencies with versions]

## Commands
[Build, test, lint, dev -- full executable commands with flags]

## Project Structure
[Directory layout with descriptions]

## Code Style
[One real representative snippet + key conventions]

## Testing Strategy
[Framework, test locations, coverage expectations, test levels]

## Boundaries
- Always: [Run tests before commits, validate inputs, follow naming]
- Ask first: [DB schema changes, adding dependencies, CI edits]
- Never: [Commit secrets, edit vendor dirs, delete failing tests]

## Success Criteria
[Specific, testable conditions -- e.g. LCP < 2.5s, load < 500ms, CLS < 0.1]

## Out of Scope (Deferred)
[V2 backlog items explicitly excluded from V1: what, and why deferred]

## Open Questions
[Unresolved decisions needing human input]
```

---

## 2. Delta Spec Template (`docs/specs/YYYY-MM-DD-<change>-delta.md`)

```markdown
# Spec Delta: [Change Name]

Status: proposed

## Objective
[The change and why. Which deferred item or new requirement this implements.]

## Current Behavior
[Link to the relevant section of the original shipped spec.]

## New Behavior
[What will be true after the change.]

## Success Criteria
[Specific, testable conditions -- including what must NOT change.]

## Boundaries
[Only deltas from the original spec's boundaries; everything else inherits.]
```

After the delta ships, fold the outcome back into the original spec (bumping its `V[N]` label) and update the delta's `Status:` to `implemented`.

---

## 3. Common Rationalizations & Red Flags

| Rationalization | Reality |
|---|---|
| *"Too simple for a spec"* | Simple tasks don't need long specs, just a 2-line testable acceptance criterion. |
| *"Write the spec after coding"* | That's docs, not spec; value comes from surfacing assumptions *before* code. |
| *"Good new idea, fold into V1 mid-build"* | Park in `Out of Scope (Deferred)` so V1 stays bounded. |
| *"Edit the shipped spec directly"* | Author a focused Delta Spec (`*-delta.md`) so the change stays reviewable. |
| *"Decompose modules during planning"* | Capability boundaries must be gated before writing monolithic specs. |

**Red Flags:** Starting code without requirements; V1 growing mid-build; writing spec and plan/code in the same turn; one spec bundling independent capabilities without an approved Phase 0 capability map.
