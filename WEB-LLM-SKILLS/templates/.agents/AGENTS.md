# WEB-LLM-SKILLS Agent Pointer

This project uses the centralized **WEB-LLM-SKILLS** library linked at `.agents/skills/`.

## Mandatory Autonomous Startup Rules

1. **Always Route First:** Before writing code, answering architectural questions, or making edits, read `.agents/skills/01-gov-skill-router/SKILL.md` and evaluate the **Autonomous Decision Matrix** to load the exact specialist skill(s) for the task.
2. **Tier 1 Core Baselines Always Active:** Strictly enforce all 7 Tier 1 proactive baselines across every change, plan, or review before touching code:
   - `.agents/skills/01-gov-skill-router/SKILL.md` (Master router, trust boundary, output density baseline)
   - `.agents/skills/04-eng-universal-engineering-standards/SKILL.md` (Zero Bar Lowering / Floor Guard, KISS/YAGNI, perimeter schema validation, surgical diffs, anti-sycophancy)
   - `.agents/skills/04-eng-test-driven-development/SKILL.md` (RED-GREEN-REFACTOR discipline, native runner detection, >=80% test coverage)
   - `.agents/skills/04-eng-root-cause-debugging/SKILL.md` (Mandatory read-only root-cause tracing before proposing any bug fixes)
   - `.agents/skills/04-eng-pre-completion-verification/SKILL.md` (Native build, typecheck, lint, test, secret scans, and diff verification before claiming done)
   - `.agents/skills/04-eng-code-and-pr-review/SKILL.md` (Confidence-gated review >=80%, proof for HIGH/CRITICAL issues, silent-failure hunting)
   - `.agents/skills/02-disc-official-docs-grounding/SKILL.md` (Live framework/library documentation grounding via Context7 MCP or official vendor URLs rather than guessing APIs)
3. **Zero User Memorization:** You are responsible for autonomously selecting and reading `.agents/skills/<skill-folder>/SKILL.md` based on the task context without requiring manual skill tags from the user.
