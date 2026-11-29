---
name: 03-plan--implementation-planning
description: "Use when you have requirements, a spec, or an approved feature scope before touching code. Combines the gated 70% confidence interview protocol with bite-sized, contract-bound implementation plans."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Implementation Planning

Write implementation plans for an engineer who has not seen this codebase or spec. Assume they write idiomatic code once given exact file paths, signatures, interfaces, values, and verification steps. DRY. YAGNI. TDD. Zero auto-commits (leave verified working-tree diffs ready for human commit).

---

## Scope & Mode Selection

- **Subsystem Check:** If a spec covers multiple independent subsystems, recommend splitting into one plan per subsystem so each delivers working, testable software independently.
- **Worktree Check:** If isolating work on a feature branch, verify workspace readiness via `07-ops--git-worktree-isolation`.
- **Execution Paths:**
  - *PRD / Reference Mode / Inline Task Planning:* Write structured task steps and await explicit confirmation before coding (for PRD/risk templates, see [references/prd-risk-and-discovery.md](references/prd-risk-and-discovery.md)).
  - *Feature Discovery:* For unexplored codebases, ground the plan using `07-ops--codebase-execution-tracing` and `05-back--system-architecture` first, then run the 70% Confidence Protocol below.

**Save location (when writing plan artifacts):** `docs/plans/YYYY-MM-DD-<feature-name>.md` (unless user preferences specify otherwise).

---

## Unified 70% Confidence Planning Protocol

Replace unstructured questionnaires with a disciplined predictive gate before drafting tasks:

1. **Deep Internal Interview (`02-disc--intent-elicitation`):** Internally examine architecture, technical trade-offs, UX, data models, edge cases, and constraints. List every clarification question that could materially shape the plan.
2. **Predictive Answering & Confidence Scoring (0–100%):** Research existing repo conventions, schemas, routes, and tests to predict the best answer for each question. Never ask what the codebase already answers or reopen settled spec decisions.
3. **The 70% Confidence Gate:**
   - **Confidence $\ge 70\%$:** Auto-decide and document cleanly under `## Clarifications & Presumed Decisions (Confidence >= 70%)` (question, confidence %, presumed answer, reasoning, planning decision). The user only overrides items they disagree with.
   - **Confidence $< 70\%$:** Pause and ask the user those specific questions upfront before drafting the implementation plan.
4. **Feedback Propagation Loop:** Re-evaluate prior predictions against every user answer. If any answer drops below 70%, clarify before proceeding until 100% are user-resolved or $\ge 70\%$ confident.
5. **Safety Guard:** Never treat assumed answers as authorization for security changes, financial transactions, legal compliance, or irreversible/destructive actions—flag those explicitly for verification.

*(Note: During direct coding execution outside planning mode, disable predictive answering and ask the user cleanly whenever ambiguity appears.)*

---

## Pattern Grounding & Task Sizing

Before defining tasks, inspect codebase conventions to mirror:

| Category | What to Capture |
| :--- | :--- |
| **Naming** | File, function, type, and route conventions in the affected area |
| **Errors & Logging** | Error classes/envelopes, wrapping style, logger level/library |
| **Data & Boundaries** | Repository/service layering, schema validation, tenant scoping |
| **Tests** | Test file location, framework, fixtures, and assertion style |

### Task & Step Granularity
- **File Structure First:** Map files to create/modify and lock in cohesive responsibilities before writing tasks.
- **Task Right-Sizing:** Smallest independently testable slice worth a fresh review gate. Fold scaffolds/configs into the task that needs them; split only where deliverables are independently verifiable.
- **Step Granularity:** Every step is one atomic action with a verifiable result:
  1. Write the failing test (RED)
  2. Run it and confirm expected failure
  3. Implement minimal passing code (GREEN)
  4. Run test suite and verify pass
  5. Leave verified changes in working tree / stage cleanly and provide suggested commit message for human review (never auto-commit)

---

## Plan Document Template

Keep `### Task N:` headings in English (`### Task 1:`, `### Task 2:`) so `scripts/extract-task-brief.sh` extracts per-task briefs cleanly.

```markdown
# [Feature Name] Implementation Plan

> **Execution:** Use `03-plan--subagent-plan-execution` (sequential fresh subagent per task on the shared working tree) or `03-plan--inline-plan-execution` (single-session inline) to execute task-by-task. Track checkboxes (`- [ ]`).

**Goal:** [One sentence describing what this builds]
**Architecture:** [2–3 sentences describing approach and boundaries]
**Tech Stack:** [Key technologies/libraries]
**Spec:** [Path to spec or PRD, if applicable]

## Clarifications & Presumed Decisions (Confidence >= 70%)
- **[Question]** (Confidence: XX%) — **Presumed:** [Answer]. **Reasoning:** [Codebase evidence]. **Decision:** [Impact on plan].
*(If zero ambiguities exist after codebase check, write: "None — all requirements verified against codebase.")*

## Global Constraints
- [Project-wide invariants, version floors, security/copy rules copied verbatim from spec]

## Review Focus
- [Top 5 uncovered input classes or failure modes most likely to bite users; pin tests to the owning tasks]

## Patterns to Mirror
- Naming: `path/file:line` — [convention]
- Errors & Tests: `path/file:line` — [convention]

### Task N: [Component Name]
**Files:** Create `...` | Modify `path:lines` | Test `...`
**Interfaces:** Consumes `[signatures]` | Produces `[signatures]`

- [ ] **Step 1: Write the failing test** (exact test name + assertions)
- [ ] **Step 2: Run test to verify failure** (`<cmd>` $\to$ Expected: FAIL)
- [ ] **Step 3: Implement `<signature>` in `<file>`**
- [ ] **Step 4: Run test to verify pass** (`<cmd>` $\to$ Expected: PASS)

## Risks & Mitigations
| Risk | Likelihood | Mitigation |
| :--- | :---: | :--- |

## Recommended Implementation Mode
- **Mode:** [Build (Single Agent Sequential) / Subagent-Driven Sequential (Fresh Subagent Per Task) / Parallel (Isolated Git Worktrees Only)]
- **Reasoning:** [Complexity, dependencies, file overlap justification]
```

---

## Mandatory Self-Review & Execution Handoff

Before presenting any plan, verify:
1. **Spec Coverage:** Every spec requirement maps to a concrete task (no orphans).
2. **Zero Vague Placeholders:** No `"TBD"`, `"handle edge cases"`, or `"add validation"` without concrete types/behaviors.
3. **Interface Consistency:** Function signatures, types, and filenames match identically across all tasks.
4. **Proportion:** Never dump full multi-hundred-line implementations into plans—use exact signatures, values, and assertions.

**Confirmation Gate:** Present the completed plan and **wait for explicit user approval** before modifying any production code. When delivering major architectural plans or estimates, optionally append a concise 2–3 question check (*`A few things worth a second look:`*) targeting key unverified assumptions. Once approved, hand off to `03-plan--subagent-plan-execution` or `03-plan--inline-plan-execution`.

---

## Reference Material
For PRD milestone templates, refactoring phase sizing, red-flag checklists, feature-dev discovery stages, and a worked Stripe billing plan example, see [references/prd-risk-and-discovery.md](references/prd-risk-and-discovery.md).
