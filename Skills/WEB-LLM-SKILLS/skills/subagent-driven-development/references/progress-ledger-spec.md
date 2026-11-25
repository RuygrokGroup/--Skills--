# Autonomous Execution Progress Ledger Specification

> **Standard Operating Procedure:** On-Disk Progress Ledgering (`progress.md`)  
> **Governing Skill:** `subagent-driven-development`  
> **Reference Standard:** `obra/superpowers` & `addyosmani/agent-skills`

---

## 1. Purpose & Physical Rationale

Context degradation is the primary failure mode of autonomous coding agents. Storing state exclusively in LLM conversational context guarantees failure over long sessions as compaction discards critical nuance.

The **On-Disk Progress Ledger** (`progress.md`) provides a physical, zero-token-tax anchor written directly to the workspace root or task directory. Any agent instance or fresh subagent can inspect `progress.md` and resume execution instantly with 100% fidelity.

---

## 2. Ledger Schema (`progress.md`)

```markdown
# Autonomous Execution Progress Ledger

## Metadata
- **Plan File:** docs/plans/YYYY-MM-DD-feature-name.md
- **Active Task ID:** Task-3
- **Branch / Worktree:** feature/user-auth-session
- **Last Updated:** 2026-11-20T15:40:00Z
- **Status:** IN_PROGRESS | PAUSED | COMPLETED | BLOCKED

## Completed Units (Verified by Tests)
- [x] Task-1: Schema migration & Drizzle models (Tests: PASS, 12 assertions, commit: 8f3a12b)
- [x] Task-2: Domain service logic & password hashing (Tests: PASS, 18 assertions, commit: 4b29c1e)

## Active Unit
- [ ] Task-3: Fastify controller endpoint & session cookie
  - Target files: `src/api/v1/auth.controller.ts`, `src/api/v1/auth.routes.ts`
  - In-flight phase: RED-GREEN-REFACTOR (TDD Step: GREEN)
  - Current blocker / ruling: None

## Subagent Handoff Payload (Fresh Context Seed)
- **Task Slice:** Task-3 specification from docs/plans/YYYY-MM-DD-feature-name.md#L45-L68
- **Context Boundaries:** Touch only `src/api/v1/auth.*`. Do not modify migrations or core auth service.
- **Verification Command:** `npm test -- src/api/v1/auth.controller.test.ts`
- **Resumption Workflow:** Re-load via `executing-plans` or `subagent-driven-development` from `progress.md`
```

---

## 3. Operational Invariants

1. **Write Before Yielding:** Before an agent completes a task unit or requests user input, it must update `progress.md` on disk.
2. **Atomic Verification:** A task is never marked complete in the ledger without a passing test suite run cited in the completed entry.
3. **Ruling Logging:** If an ambiguous branch or design choice is decided, log it under `Active Unit -> Rulings` to prevent fresh subagents from reopening settled questions.
