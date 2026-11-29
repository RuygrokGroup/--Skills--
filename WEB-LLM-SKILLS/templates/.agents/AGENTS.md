# WEB-LLM-SKILLS Agent Pointer

This project uses the centralized **WEB-LLM-SKILLS** library linked at `.agents/skills/`.

## Mandatory Autonomous Startup Rules

1. **Always Route First:** Before writing code, answering architectural questions, or making edits, read `.agents/skills/01-gov--skill-router/SKILL.md` and evaluate the **Autonomous Decision Matrix** to load the exact specialist skill(s) for the task.
2. **Core Baseline Always Active:** Strictly enforce `.agents/skills/04-eng--universal-engineering-standards/SKILL.md` (Zero Bar Lowering, KISS/YAGNI, Perimeter Schema Validation, Surgical Diffs) and `.agents/skills/04-eng--pre-completion-verification/SKILL.md` on every change.
3. **Zero User Memorization:** You are responsible for autonomously selecting and reading `.agents/skills/<skill-folder>/SKILL.md` based on the task context without requiring manual skill tags from the user.
