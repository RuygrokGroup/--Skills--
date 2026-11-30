---
name: 03-plan-bounded-autonomous-loops
description: "Operate, monitor, and safely recover bounded autonomous agent loops (sequential, continuous-pr, rfc-dag, infinite) with pre-loop gates, on-disk loop-state tracking, and hard stop caps."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Bounded Autonomous Loops Operator

Run, monitor, and safely halt long-running autonomous execution loops. Every loop must be bounded by explicit iteration/budget caps, isolated in a dedicated git worktree, and gated mechanically on disk so unattended runs cannot burn tokens or silently lower code quality.

---

## 1. Pre-Loop Safety Gate (Mandatory)

Do not start an autonomous loop until all four checks pass:
1. **Isolated Workspace:** Confirm clean git state on a dedicated branch/worktree (`07-ops-git-worktree-isolation`). Never target `main` or `master`.
2. **Baseline Green:** Run the project's full test/build suite (`04-eng-pre-completion-verification`) and `bash scripts/floor-guard.sh` (`.agents/scripts/floor-guard.sh` in linked projects) — refuse to start on a dirty or failing baseline.
3. **Quality Contract Active:** Ensure `CONSTRAINTS.md` exists (`03-plan-quality-constraints-contract`); if absent, enforce the Floor (`floor-guard.sh`) automatically.
4. **Explicit Stop Caps:** Lock `maxIterations`, `maxConsecutiveFailures` (default `2`), `tokenOrTimeBudget`, and rollback target before iteration 1.

---

## 2. Loop Topologies & Execution Modes

- **Topologies:**
  - `sequential`: Ordered task queue from a plan (`### Task N:`), wired through `scripts/task-start.sh` and `scripts/task-done.sh`.
  - `continuous-pr`: Iterative branch $\to$ PR review $\to$ fix loop bounded per PR wave (`07-ops-github-pull-request`).
  - `rfc-dag`: Dependency DAG across independent sub-tasks (`03-plan-subagent-plan-execution`).
  - `infinite`: Standing monitor/cleanup watcher with strict per-cycle budget and `maxIterations` safety cap.
- **Verification Modes:**
  - `safe` *(default)*: Full build, lint, test suite (`task-done.sh`), and `floor-guard.sh` between every iteration.
  - `fast`: Affected-module checks per step; automatically downgrade to `safe` on the first failure.

---

## 3. On-Disk Loop State Schema (`.agent-plans/<slug>/loop-state.json`)

Persist loop progress outside conversation memory inside the plan workspace (`scripts/plan-workspace.sh`):

```json
{
  "topology": "sequential",
  "mode": "safe",
  "baseCommit": "<40-char SHA>",
  "iteration": 3,
  "maxIterations": 12,
  "consecutiveNoProgress": 0,
  "maxConsecutiveNoProgress": 2,
  "lastGreenCommitOrDiff": "<short SHA or diff path>",
  "status": "running",
  "lastErrorSignature": null
}
```

### Per-Iteration Cycle
1. Check `iteration < maxIterations` and `consecutiveNoProgress < maxConsecutiveNoProgress`.
2. Run `scripts/task-start.sh PLAN_FILE N` (for plan tasks) and execute via TDD (`04-eng-test-driven-development`).
3. Run `scripts/task-done.sh PLAN_FILE N BASE -- <test command>` and `bash scripts/floor-guard.sh --base BASE`.
4. Update `loop-state.json`: reset `consecutiveNoProgress` to `0` on net progress; increment on zero progress or repeated failure.

---

## 4. Mandatory Escalation Triggers (Halt Immediately)

Pause the loop, preserve working-tree state (never auto-commit broken code), set `"status": "halted"` in `loop-state.json`, and escalate to the user if any trigger fires:
- `iteration >= maxIterations` or time/token budget exhausted
- `consecutiveNoProgress >= 2` across consecutive checkpoints
- **Repeated identical stack trace** or `floor-guard.sh` exit `1` violation
- Unresolvable merge conflict or missing credential/permission

Resume **only** after root cause resolution (`04-eng-root-cause-debugging`) and a green baseline check.
