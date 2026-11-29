---
name: 03-plan--bounded-autonomous-loops
description: "Operate, monitor, and safely recover bounded autonomous agent loops (sequential, continuous-pr, rfc-dag, infinite) with pre-loop gates, explicit stop conditions, and stall escalation."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Autonomous Loops Operator

Start, monitor, and safely intervene on long-running autonomous execution loops. Enforce strict stop conditions, git isolation, and verification gates so loops never burn budget on repeated failures.

---

## 1. Pre-Loop Safety Checklist (Mandatory Before Starting)

1. Confirm clean repository state and isolated branch/worktree (`07-ops--git-worktree-isolation`).
2. Verify baseline tests and build pass before the first iteration.
3. Confirm an **explicit bounded stop condition** (`maxIterations`, goal predicate, budget cap) and rollback path.
4. Confirm active quality/verification gates (`04-eng--pre-completion-verification`).

---

## 2. Loop Topologies & Modes

- **Patterns:** `sequential` (ordered task queue), `continuous-pr` (iterative PR cycle), `rfc-dag` (dependency DAG across sub-tasks), `infinite` (standing watcher with budget & stop rules).
- **Modes:**
  - `safe` (default): Full build, lint, test verification and checkpoint between every iteration.
  - `fast`: Narrower affected-module checks where acceptable; revert to `safe` on first failure.

---

## 3. Monitoring & Safe Intervention Protocol

Track checkpoints cleanly under `docs/plans/` or session ledgers:
- Active loop pattern, current phase, and last green checkpoint
- Passing vs. failing checks and time/token budget drift

### Mandatory Escalation Triggers (Pause & Intervene Immediately)
Stop the loop, reduce scope, and report to the user if any occur:
- Zero net progress across **two consecutive checkpoints**
- **Repeated identical stack traces** or retry storms
- Token/time cost drifting outside the configured budget window
- Merge conflicts blocking queue advancement

Resume **only** after root cause resolution and passing verification checks.
