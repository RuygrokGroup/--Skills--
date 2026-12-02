---
name: 03-plan-execution
description: Use when executing an approved implementation plan in the current session — supports both inline execution (single-session task-by-task) and subagent execution (fresh subagents per task with two-stage review).
metadata:
  invocation: user-workflow
  version: "1.0.0"
---

# Plan Execution (Inline & Subagent Modes)

Execute an approved implementation plan task-by-task in the current session (no per-task subagent or per-task reviewer), backed by disk-persisted task briefs, TDD verification, an on-disk ledger (`progress.md`), and one fresh-context final review at the end.

**Core Operating Invariants:**
- **Continuous Execution:** Execute all tasks sequentially without stopping to ask *"Should I continue?"*. Stop only for: (1) irreversible/destructive actions, (2) security-sensitive changes, (3) merges/pushes/publishes outside the worktree, or (4) a broken plan where every path forward is a guess.
- **Rulings, Not Stalls:** Resolve ambiguities against the Spec (`spec` wins over `plan`) and record `Ruling: <decision> — <why> — <cost if wrong>` in `<workspace>/progress.md`.
- **Zero Auto-Commits:** Leave verified changes in the working tree for human commit (`BASE` is the baseline SHA for diffs, never `HEAD~1`).
- **Context Hygiene:** Redirect long test logs to workspace files, read task briefs rather than re-reading the whole plan, and keep narration to one line between tool calls.

*(For compaction recovery rules, pre-flight interface scans, final-review triage formats, and anti-rationalizations, see [references/execution-details.md](references/execution-details.md).)*

---

## Execution Modes

- **Inline Mode (Default / No Subagents):** Execute all tasks sequentially in the current session, backed by disk-persisted task briefs, TDD verification, `progress.md`, and one final review at the end.
- **Subagent Mode (Independent Tasks + Subagent Tool Available):** Dispatch a fresh implementer subagent per task, run a two-stage task review (spec compliance + code quality) after each task, and run one broad whole-branch review at the end. Hand artifacts as files (`extract-task-brief.sh`, `build-review-diff.sh`, `<workspace>/task-N-report.md`).

---

## Setup

1. Verify an isolated worktree via `07-ops-git-worktree-isolation` (never work directly on `main`/`master` without consent).
2. Run `bash scripts/plan-workspace.sh PLAN_FILE` from the active working tree to resolve `<workspace>` (`<repo-root>/.agent-plans/<slug>/`).
3. Initialize `# Plan ledger — plan: <plan file path>` in `<workspace>/progress.md` (or resume safely per [references/execution-details.md](references/execution-details.md)).
4. Load `04-eng-test-driven-development` before Task 1, read the Plan + Spec, create todos per task, and run the pre-flight interface scan (`Pre-flight: no shared interfaces` or per-seam rulings).

---

## The Task Loop

### 1. Start Task (`task-start.sh`)
Run `bash scripts/task-start.sh PLAN_FILE N` from the working tree. It prints `brief:` and `base:` in one call. Always read `<workspace>/task-N-brief.md` before coding so exact values and test assertions are never paraphrased.

### 2. Execute Steps in RED-GREEN Order
Follow every step strictly under `04-eng-test-driven-development`:
- Compare every command's real output against its `Expected:` line:
  - **Matches:** advance.
  - **Code wrong:** debug via `04-eng-root-cause-debugging`; never patch symptoms.
  - **Plan wrong:** rule minimally against the Spec and log `Task <N>: Ruling: <finding> — <decision and why>` in `progress.md`.

### 3. Verify & Close Task (`task-done.sh`)
Before closing a task, satisfy `04-eng-pre-completion-verification` (every brief test ran and passed, every `Expected:` matched, every deviation ledgered). Then run:
```bash
bash scripts/task-done.sh PLAN_FILE N BASE -- <test command>
```
`task-done.sh` logs full output to `<workspace>/task-N-tests.log`, prints the last 5 lines, and appends `Task <N>: complete (...)` to `progress.md` **only** if exit status is `0`. Mark the todo complete and advance.

---

## Final Review & Finish

1. Package the full working-tree/branch diff via:
   ```bash
   bash scripts/build-review-diff.sh PLAN_FILE MERGE_BASE HEAD
   ```
2. Dispatch one fresh reviewer on the most capable model using [code-reviewer.md](code-reviewer.md) (or perform a separate self-review pass if no subagent tool exists, noting it in the ledger and summary).
3. Triage findings and execute ONE TDD-verified fix wave for Critical/Important issues per [references/execution-details.md](references/execution-details.md).
4. Present **"Rulings I made"**, **"Deferred minors"**, exact verification proof, and suggested commit details for manual human commit, delete this plan's `<workspace>`, and finish via `07-ops-branch-integration-closeout`.
