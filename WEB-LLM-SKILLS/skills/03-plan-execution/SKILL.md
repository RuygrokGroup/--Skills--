---
name: 03-plan-execution
description: Use when executing an approved implementation plan task-by-task -- unified workflow supporting both direct single-session execution and delegated subagent runs with shared .agent-plans/ briefs, TDD verification, progress.md ledger, and final diff review.
metadata:
  invocation: user-workflow
---

# Plan Execution

Execute an approved implementation plan task-by-task using one unified contract -- whether implemented directly in the current session or delegated to subagents -- backed by disk-persisted task briefs, RED-GREEN TDD verification, an on-disk ledger (`progress.md`), and one fresh-context final review at the end.

**Core Operating Invariants:**
- **Continuous Execution:** Execute all tasks sequentially without stopping to ask *"Should I continue?"*. Stop only for: (1) irreversible/destructive actions, (2) security-sensitive changes, (3) a user-requested merge/push/publish/PR that needs confirmation or failed, or (4) a broken plan where every path forward is a guess. Never *initiate* merges, pushes, publishes, PRs, commits, or branch/checkout changes on your own.
- **Rulings, Not Stalls:** Resolve ambiguities against the Spec (`spec` wins over `plan`) and record `Ruling: <decision> -- <why> -- <cost if wrong>` in `<workspace>/progress.md`.
- **Zero Auto Git Mutation:** Leave verified changes in the working tree for the human. Do not run `git checkout` / `git switch` / `git branch` / `git worktree add` / `git commit` / `git push` / `gh pr create` (or equivalents) unless the user explicitly requested that action in this session. Working on `main`/`master` with uncommitted edits is the default when that is already the checkout. (`BASE` is the baseline SHA for diffs, never `HEAD~1`.)
- **Context Hygiene:** Redirect long test logs to workspace files, read task briefs rather than re-reading the whole plan, and keep narration to one line between tool calls.
- **Delegation & Concurrency Guardrails:**
  - Never run parallel file-writing subagents on the same working tree unless each has an isolated workspace; coordinate and serialize `progress.md` updates in the parent session.
  - When delegating bounded tasks or reviews to subagents, pass `<workspace>/task-N-brief.md` so subagents follow the same TDD + `task-done.sh` verification contract, and rely on the harness's native `Auto` or cost-appropriate tier rather than forcing a heavy model.

*(For compaction recovery rules, pre-flight interface scans, final-review triage formats, and anti-rationalizations, see [references/execution-details.md](references/execution-details.md).)*

---

## Setup

*(Run script paths as `scripts/<name>.sh` inside this repo, or `.claude/scripts/<name>.sh` / `.agents/scripts/<name>.sh` in installed projects.)*

1. Stay on the current branch/checkout. Working on `main`/`master` is allowed and preferred when that is already the checkout. Do not create feature branches, switch branches, or add worktrees for isolation unless the user explicitly asked in this session. Record the current branch in `progress.md` as factual status only (never invent or switch to one).
2. Run `bash scripts/plan-workspace.sh PLAN_FILE` (or `.claude/scripts/plan-workspace.sh` / `.agents/scripts/plan-workspace.sh`) from the active working tree to resolve `<workspace>` (`<repo-root>/.agent-plans/<slug>/`).
3. Initialize `# Plan ledger -- plan: <plan file path>` in `<workspace>/progress.md` (or resume safely per [references/execution-details.md](references/execution-details.md)).
4. Load `04-eng-test-driven-development` before Task 1, read the Plan + Spec, create todos per task, and run the pre-flight interface scan (`Pre-flight: no shared interfaces` or per-seam rulings).

---

## The Task Loop

### 1. Start Task (`task-start.sh`)
Run `bash scripts/task-start.sh PLAN_FILE N` (or `.claude/scripts/task-start.sh` / `.agents/scripts/task-start.sh`) from the working tree. It prints `brief:` and `base:` in one call. Always read `<workspace>/task-N-brief.md` before coding (or pass its path to a delegated subagent) so exact values and test assertions are never paraphrased.

### 2. Execute Steps in RED-GREEN Order
Follow every step strictly under `04-eng-test-driven-development`:
- Compare every command's real output against its `Expected:` line:
  - **Matches:** advance.
  - **Code wrong:** debug via `04-eng-root-cause-debugging`; never patch symptoms.
  - **Plan wrong:** rule minimally against the Spec and log `Task <N>: Ruling: <finding> -- <decision and why>` in `progress.md`.

### 3. Verify & Close Task (`task-done.sh`)
Before closing a task, satisfy `04-eng-pre-completion-verification` (every brief test ran and passed, every `Expected:` matched, every deviation ledgered). Then run:
```bash
bash scripts/task-done.sh PLAN_FILE N BASE -- <test command>
# or in installed projects: bash .claude/scripts/task-done.sh (or .agents/scripts/task-done.sh) PLAN_FILE N BASE -- <test command>
```
`task-done.sh` logs full output to `<workspace>/task-N-tests.log`, prints the last 5 lines, and appends `Task <N>: complete (...)` to `progress.md` **only** if exit status is `0`. Mark the todo complete and advance.

---

## Final Review & Finish

1. Package the full working-tree/branch diff via:
   ```bash
   bash scripts/build-review-diff.sh PLAN_FILE MERGE_BASE HEAD
   # or in installed projects: bash .claude/scripts/build-review-diff.sh (or .agents/scripts/build-review-diff.sh) PLAN_FILE MERGE_BASE HEAD
   ```
2. Dispatch one fresh reviewer using [references/code-reviewer.md](references/code-reviewer.md) (relying on the harness's native `Auto` or cost-appropriate tier, or perform a separate self-review pass if no subagent tool exists, noting it in the ledger and summary).
3. Triage findings and execute ONE TDD-verified fix wave for Critical/Important issues per [references/execution-details.md](references/execution-details.md).
4. Present **"Rulings I made"**, **"Deferred minors"**, exact verification proof, and suggested commit details for the human to commit manually; delete this plan's `<workspace>`; stop. Do not open a merge/PR menu, create/switch branches, commit, push, or create a PR unless the user explicitly asks in this session.
