# Controller Edge Cases, Model Selection & Rationalizations

Companion reference for `03-plan--subagent-plan-execution`. Covers ledger resuming, batching same-shape work, non-`DONE` implementer reports, `[WARNING] Cannot verify from diff` resolution, subagent model tiering, and anti-rationalization checks.

---

## 1. Resuming From an Existing Ledger

This plan's workspace already has `<workspace>/progress.md`.
- If the ledger's first line names your plan file, tasks with a `Task <N>: complete` line are **DONE** — do not re-dispatch them; resume at the first task without one.
- A task whose last line is a fix round is mid-loop: resume the loop at the next round.
- A ledger whose first line names a different plan file — or a stray ledger at `.agent-plans/progress.md` — belongs to another plan: leave it untouched and start a fresh workspace.

---

## 2. Batching Small Same-Shape Work

When the plan lists several tasks that are each a small, independent edit of the same kind (the same one-line fix, constant change, or field addition repeated across files), do not dispatch one subagent per task. Compose **one** dispatch brief listing every file and its change, send the batch to a single subagent, and review its diff as one unit. Reserve one-dispatch-per-task for work needing separate judgment, separate tests, or a distinct review surface.

---

## 3. Handling Reports That Are Not `DONE`

- **`DONE_WITH_CONCERNS`:** Read the flagged doubts before proceeding. Address correctness or scope concerns before review; note benign observations and proceed to review.
- **`NEEDS_CONTEXT`:** Supply the missing context and re-dispatch.
- **`BLOCKED`:** Diagnose the blocker:
  1. Context gap $\to$ supply missing context on the same model.
  2. Reasoning limit $\to$ re-dispatch on a more capable model.
  3. Task too large $\to$ split into smaller slices.
  4. Plan defect $\to$ rule against the spec, write a `Ruling:` line to `progress.md`, and re-dispatch with the ruling.
- **Never** retry the same prompt without changing inputs or model tier.

---

## 4. Resolving `[WARNING] Cannot Verify From Diff`

The task reviewer may report `[WARNING] Cannot verify from diff` items for requirements in unchanged code or across tasks. These do not block the rest of the review, but you must verify each item yourself before marking the task complete (since you hold cross-task context the reviewer lacks). If an item is a real gap, treat it as a failed spec review and send it into [fix-loop.md](fix-loop.md).

---

## 5. Subagent Model Selection

Always specify the model explicitly when dispatching a subagent (an omitted model inherits the coordinator's tier).
- **Cheap / fast tier:** Complete-code transcription or isolated 1–2 file mechanical edits.
- **Mid / standard tier (floor for prose implementers & task reviewers):** Multi-file integration, debugging, or scoped re-reviews of small fix diffs. *(Note: turn count beats token price — models that take 2–3x more turns cost more overall.)*
- **Most capable available model:** Architecture/design judgment, rounds 4–5 fix-loop escalations, and the **final whole-branch review**.

---

## 6. Common Rationalizations

| Excuse | Reality |
|---|---|
| *"Close enough on spec compliance"* | Spec gaps = not done. Fix or hit cap and adjudicate in ledger. |
| *"I'll fix it myself; dispatching is overhead"* | Controller edits pollute coordinator context and skip review. Resume the implementer. |
| *"One more round will converge"* | Past the cap, failure is structural. Adjudicate and park/route. |
| *"The fix was small, skip re-review"* | Unreviewed fixes cause regressions. Every round ends with a scoped re-review. |
| *"This finding is wrong, drop it silently"* | Adjudicate only at cap, and record a `Ruling:` line. |
| *"The implementer spawned its own reviewer"* | Duplicate seat over the same diff; forbid worker-spawned subagents. |
