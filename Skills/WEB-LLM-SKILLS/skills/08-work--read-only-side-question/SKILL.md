---
name: 08-work--read-only-side-question
description: "Answer a quick side question read-only without interrupting or losing context from the current task. Resume active work cleanly immediately after answering."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Read-Only Side Question (`08-work--read-only-side-question`)

Answer a clarifying or tangential question mid-task cleanly and concisely without modifying files or derailing active task state, then resume right where work left off.

## When to Use

- The user pauses mid-task to ask a focused technical question ("Quick side question: what does this return?", "Aside: is this cache thread-safe?", "Why use X instead of Y here?")
- A quick read-only explanation of active code, an error, or a trade-off is needed without starting a new conversation
- No file edits or plan changes are intended yet

## Process

### Step 1: Freeze Active Task State
Mentally snapshot:
- Active task goal and target file/feature
- Exact step paused before answering
- Planned next action

**Strict Rule:** Read-only access only during an aside. Never edit, create, or delete files.

### Step 2: Answer Directly
Lead immediately with the answer (not preambles), citing exact `file:line` references for live codebase questions:

```text
ASIDE: [restate question concisely]

[Direct, concise answer — offer deeper dive after the active task finishes if complex]

— Back to task: [one-line description of paused work]
```

### Step 3: Resume Immediately
Continue the active task from its exact paused step unless the answer revealed a blocker or the user requested a direction change.

---

## Edge Cases

- **No question supplied:** Ask `"What would you like to know? (I'll answer read-only without losing task context)"` and include `— Back to task: [...]`.
- **Answer exposes a bug or flaw in the current approach:** Prefix with `WARNING:` noting the risk and ask whether to adjust course now or log as a follow-up.
- **Question actually requests changing architecture/requirements (e.g., swapping to Redis):** Clarify whether to keep it informational-only or pivot the active plan before editing.
- **No active task in progress:** Keep the same `ASIDE:` wrapper ending with `— Back to task: no active task to resume`.
- **Short follow-up chain:** Answer each concisely in sequence, keeping read-only discipline, then resume.
