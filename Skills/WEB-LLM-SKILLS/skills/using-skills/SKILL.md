---
name: using-skills
description: "Master governance skill: instructs AI agents how to discover, load, and follow skills from the skills/ directory before executing non-trivial tasks."
---

# Using Skills: Master AI Operating Directive

You have access to a curated library of engineering, architecture, process, and language skills located in the `skills/` directory.

## Core Mandates

### 1. The 1% Proactive Rule
If there is even a **1% probability** that a specialized skill applies to your current request, you **MUST inspect and follow that skill** before writing code, modifying architecture, or formulating recommendations.

### 2. Process Before Implementation
Always execute process and planning skills before touching production code:
1. **Unclear or Creative Requirements:** Activate `skills/brainstorming/`
2. **Feature Development or Significant Changes:** Activate `skills/writing-plans/` or `skills/workflow-plan/`
3. **Execution Phase:** Activate `skills/tdd-workflow/` and `skills/executing-plans/`
4. **Code Quality & Verification:** Activate `skills/standards-common/` and `skills/verification-loop/`
5. **Code Review:** Activate `skills/agent-code-reviewer/` or `skills/receiving-code-review/`

### 3. Language & Framework Standards
When editing or creating files in specific languages, strictly adhere to their matching standards skill:
- **TypeScript:** `skills/standards-typescript/`
- **React / Next.js:** `skills/standards-react/`
- **Python / FastAPI:** `skills/standards-python/` and `skills/fastapi-patterns/`
- **Rust:** `skills/standards-rust/`
- **Go:** `skills/standards-golang/`
- **Web UI & CSS:** `skills/standards-web/` and `skills/design-taste-frontend/`
- **Database & Persistence:** `skills/postgres-patterns/` and `skills/redis-patterns/`

### 4. Zero Bar Lowering (Non-Negotiable)
Under no circumstances may you lower the engineering bar to make a build or test pass. Never delete failing tests, disable type checks, or swallow errors. Fix the underlying code.
