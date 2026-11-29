---
name: 03-plan--subagent-plan-execution
description: Use when executing implementation plans with independent tasks in the current session. Fresh subagents per task, task review packages, fix loops, and on-disk ledgering.
disable-model-invocation: true
metadata:
  invocation: user-workflow
  version: "1.0.0"
---

# Subagent Plan Execution

Execute a plan by dispatching a fresh implementer subagent per task, a two-stage task review (spec compliance + code quality) after each task, and one broad whole-branch review at the end.

**Core Operating Invariants:**
- **Isolated Contexts:** Hand artifacts as files (`extract-task-brief.sh`, `build-review-diff.sh`, `<workspace>/task-N-report.md`). Never paste accumulated session history into later dispatches.
- **On-Disk Ledgering (`progress.md`):** Persist every ruling, fix round, and completed task immediately to `<workspace>/progress.md`. After compaction, trust `progress.md` and `git status` / `git diff` over memory.
- **Continuous Execution & Rulings:** Never pause between tasks for *"Should I continue?"*. Resolve plan/spec conflicts against the spec and record `Ruling: <decision> — <why> — <cost if wrong>`. Only stop for: (1) irreversible/destructive actions, (2) security-sensitive changes, (3) external/shared branch pushes/merges, or (4) a broken plan where every path is a guess.
- **Zero Auto-Commits:** Leave verified working-tree edits uncommitted for human review and manual commit.

---

## When to Use

- Plan from `03-plan--implementation-planning` has mostly independent tasks and a subagent tool is available for per-task review gates.
- Otherwise (inline chosen or no subagent tool exists), use `03-plan--inline-plan-execution`.

---

## Setup

1. Verify an isolated branch/worktree via `07-ops--git-worktree-isolation` (never start on `main`/`master` without explicit consent).
2. Run `bash WEB-LLM-SKILLS/scripts/plan-workspace.sh PLAN_FILE` from the active working tree to resolve `<workspace>` under `<repo-root>/.agent-plans/<slug>/` (never run `git clean -fdx` while active).
3. If `<workspace>/progress.md` exists, check Section 1 of [references/controller-edge-cases.md](references/controller-edge-cases.md) before resuming; otherwise initialize it with `# Plan ledger — plan: <plan file path>`.
4. Read the plan and referenced Spec (spec wins on conflict; note provisional status if no spec exists), create todos per task, and run [references/preflight.md](references/preflight.md).

---

## The Task Loop

*(For batching small identical edits or choosing subagent model tiers, read [references/controller-edge-cases.md](references/controller-edge-cases.md). Always specify the subagent model explicitly. When idle waiting on children, use bounded 5–10 minute stretches rather than short polling loops.)*

### 1. Extract Brief & Dispatch Implementer
1. Record `BASE=$(git rev-parse HEAD)`.
2. Run `bash WEB-LLM-SKILLS/scripts/extract-task-brief.sh PLAN_FILE N` from the working tree to write `<workspace>/task-N-brief.md`.
3. Dispatch one implementer (never parallel implementers on one working tree) using [implementer-prompt.md](implementer-prompt.md) containing only: (1) 1-line project fit, (2) brief path (*read first*), (3) prior interfaces/rulings needed, (4) ambiguity resolutions, and (5) report path (`task-N-report.md`). Keep exact magic strings/values inside the brief, and enforce the no-subagents rule for implementers.
4. Record the implementer's agent ID for rounds 1–3 of any fix loop.

### 2. Handle Report & Package Review Diff
- If status is `DONE_WITH_CONCERNS`, `NEEDS_CONTEXT`, or `BLOCKED`: follow Section 3 of [references/controller-edge-cases.md](references/controller-edge-cases.md).
- On `DONE`: run `bash WEB-LLM-SKILLS/scripts/build-review-diff.sh PLAN_FILE BASE HEAD` from the working tree to package working-tree + untracked diffs (and any manual commits vs `BASE`) into one file.

### 3. Review the Task (Spec Compliance + Code Quality)
Dispatch the task reviewer using [task-reviewer-prompt.md](task-reviewer-prompt.md) with 3 paths (brief, report, review diff package) plus verbatim `Global Constraints` from the plan/spec.
- Never skip task review, never accept a report missing either verdict, never pre-judge findings for the reviewer, and do not re-run tests the implementer already proved.
- If the reviewer raises `[WARNING] Cannot verify from diff` items, verify them via Section 4 of [references/controller-edge-cases.md](references/controller-edge-cases.md).

### 4. Fix Loop & Task Completion
- On Spec `[FAIL]`, Critical/Important issues, or confirmed `[WARNING]` gaps: read [references/fix-loop.md](references/fix-loop.md) before every round and dispatch [re-review-prompt.md](re-review-prompt.md).
- Once clean (or remaining items parked with rulings at round cap), append to `progress.md`:
  - `Task <N>: complete (working tree vs <base7> [or commits <base7>..<head7>], review clean)` *(or `<K> parked`)*
- Mark todo complete and advance to the next task.

---

## Final Review & Finish

When all tasks are complete, follow [references/final-review.md](references/final-review.md) (whole-branch diff package on the most capable model + single fix wave + scoped re-review), summarize verified changes and suggested commit details for the user, remove this plan's `<workspace>`, and close out via `07-ops--branch-integration-closeout`.
