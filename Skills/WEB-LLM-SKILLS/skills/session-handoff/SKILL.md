---
name: session-handoff
description: "Save and resume structured coding session handoffs (verified wins, failed approaches NOT to retry, file states, exact next step) and manage git workflow checkpoints without external daemon scripts."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Session Handoff & Workflow Checkpoints

Preserve complete working context across fresh chat sessions, context resets, or developer handoffs using plain Markdown files and lightweight git checkpoints.

---

## 1. Saving a Session Handoff

Create a new file per session under `docs/sessions/YYYY-MM-DD-<short-id>-session.md` (or `.agent/sessions/` for local-only scratch; confirm location before writing if workspace cleanliness matters). **Never append to an old session file.**

Populate **every** section honestly ("None yet" or "N/A" if empty—show full file content for user confirmation):

```markdown
# Session: YYYY-MM-DD
**Project / Topic:** [name — focus] | **Last Updated:** [timestamp]

## What We Are Building
[1–3 concise paragraphs with full goal and architectural context]

## What WORKED (with evidence)
- **[item]** — confirmed by: [exact test run, command output, or observed verification]

## What Did NOT Work (and why — CRITICAL)
- **[approach tried]** — failed because: [exact error/incompatibility so next session NEVER retries it]

## What Has NOT Been Tried Yet
- [specific queued next hypotheses or approaches]

## Current State of Files
| File | Status | Notes |
| :--- | :--- | :--- |
| `path/to/file.ts` | `[COMPLETE / IN_PROGRESS / BROKEN / NOT_STARTED]` | [context] |

## Decisions Made & Blockers
- **Decisions:** [choice + rationale]
- **Blockers / Open Questions:** [items requiring answers]

## Exact Next Step
[Precise first action, file, and validation check upon resume]
```

---

## 2. Resuming a Session Handoff (Read-Only Briefing First)

When resuming from a path, date, or latest handoff file (check `docs/sessions/`, `.agent/sessions/`, or legacy `~/.claude/session-data/` if present):
1. Read the entire handoff file completely before summarizing. Flag if any referenced files no longer exist or the handoff is >7 days old.
2. Output a concise briefing (`SESSION LOADED` / `CURRENT STATE` / **`WHAT NOT TO RETRY`** / `BLOCKERS` / `EXACT NEXT STEP`)—**never omit "What Not To Retry"**.
3. **Stop and wait for confirmation** before touching any product files.

---

## 3. Git Workflow Checkpoints (`create` / `verify` / `list`)

Use clean local git state for rollback safety between implementation phases:
- **Create Checkpoint:** Run build/test verification (`verification-loop`), ensure clean snapshot (`git rev-parse --short HEAD` + optional git stash/lightweight tag or commit when explicitly authorized), and note `timestamp | name | sha` in your session log.
- **Verify Against Checkpoint:** Compare `git diff --stat <sha>..HEAD`, changed files, passing test count, and coverage deltas (`PASS` / `FAIL`) to confirm zero regression.
