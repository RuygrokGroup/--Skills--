# Inline Plan Execution Details & Anti-Rationalization Reference

Companion reference for `03-plan--inline-plan-execution`. Contains pre-flight interface scan rules, compaction recovery details, final-review triage protocol, and common rationalizations.

---

## 1. Setup, Ledger Recovery & Pre-Flight Scan

- **Shared Workspace:** `03-plan--inline-plan-execution` and `03-plan--subagent-plan-execution` share the exact `.agent-plans/<slug>/` workspace and `progress.md` format so executors can swap mid-flight.
- **Compaction Recovery:** If `progress.md` already exists and its first line names your plan (`# Plan ledger — plan: <plan file path>`), any task with `Task <N>: complete` is done—verify on disk (`git status` / `git diff`) and resume at the next incomplete task. Leave ledgers belonging to other plans untouched. Never run `git clean -fdx` while `.agent-plans/` is active.
- **Pre-Flight Interface Scan:** Before Task 1, inspect every `Interfaces:` block across tasks. For every producer $\to$ consumer link, log one ledger row comparing what Task A produces against what Task B consumes (or log `Pre-flight: no shared interfaces`). Resolve conflicts against the Spec immediately via a `Ruling:` line.

---

## 2. Final Review Triage & Single Fix Wave

After all tasks pass `task-done.sh`, package the whole branch diff via `bash WEB-LLM-SKILLS/scripts/build-review-diff.sh PLAN_FILE MERGE_BASE HEAD` and dispatch one fresh reviewer on the most capable model using [code-reviewer.md](../code-reviewer.md) (passing the diff path, plan/spec paths, `Review Focus`, and ledger `Ruling:` lines).
- **No subagent tool available:** Perform a separate self-review pass against the diff package using `../code-reviewer.md`, write `Final review: self-review (no subagent tool)` to `progress.md`, and explicitly disclose this limitation in your final summary.
- **Triage via `04-eng--code-and-pr-review`:**
  - **Critical / Important:** Fix in ONE TDD-verified pass (reproducing failing test $\to$ minimal fix $\to$ full green suite). Record `Final: fixed <finding> — <test name> RED→GREEN, suite <N>/<N>`. Do **not** dispatch a second reviewer.
  - **Declined to fix:** Record `Final: Ruling: <finding> — <why code stands> — <cost if wrong>`.
  - **Minor:** Record `Final: minor (deferred): <one-liner>` (do not fix in the pass) and list exhaustively under **"Deferred minors"** at handoff.

---

## 3. Common Rationalizations

| Excuse | Reality |
|---|---|
| *"I remember what Task N says"* | Memory summarizes; the brief holds exact signatures and constants. Read it. |
| *"Skip watching the test fail first"* | A test never seen failing proves nothing. Watch RED before GREEN. |
| *"Run the full suite only at the end"* | Per-task `task-done.sh` runs localize regressions immediately. |
| *"The plan is wrong, I'll silently fix it"* | Fix against the spec AND record a `Ruling:` line. Unledgered deviation hides decisions. |
| *"Check in with user between tasks"* | Continuous execution avoids stalling; only the four hard stops pause work. |
| *"I read my own diff; final reviewer is redundant"* | Same-author blind spots miss regressions; one fresh review is the floor. |
| *"Fix is obvious, no failing test needed"* | The failing test is the proof the finding existed and is fixed. |
| *"I'll polish minor nits while in there"* | Unrequested edits add risk and suite churn. Log minors; let the user decide. |
