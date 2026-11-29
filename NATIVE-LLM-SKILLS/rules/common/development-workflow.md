# Development Workflow

> This file extends [common/git-workflow.md](./git-workflow.md) with the full feature development process that happens before git operations.

The Feature Implementation Workflow describes the development pipeline: research, planning, TDD, code review, and then committing to git.

## Feature Implementation Workflow

0. **Research & Reuse** _(mandatory before any new implementation)_
   - **GitHub code search first:** Run `gh search repos` and `gh search code` to find existing implementations, templates, and patterns before writing anything new.
   - **Library docs second:** Use Context7 or primary vendor docs to confirm API behavior, package usage, and version-specific details before implementing.
   - **Exa only when the first two are insufficient:** Use Exa for broader web research or discovery after GitHub search and primary docs.
   - **Check package registries:** Search npm, PyPI, crates.io, and other registries before writing utility code. Prefer battle-tested libraries over hand-rolled solutions.
   - **Search for adaptable implementations:** Look for open-source projects that solve 80%+ of the problem and can be forked, ported, or wrapped.
   - Prefer adopting or porting a proven approach over writing net-new code when it meets the requirement.

1. **Plan First & Goal-Driven Execution (Assumption-First Protocol)**
   - Use **planner** agent to create implementation plan
   - **Assumption-First Directive:** Do not interrupt the user with interactive clarification questionnaires. Independently research the codebase, predict sensible working answers based on established conventions, and document them in the plan under `Clarifications & Presumed Decisions`.
   - The user reviews the complete plan and only needs to override decisions they disagree with.
   - Convert tasks into declarative, verifiable goals rather than open-ended tasks
   - For multi-step tasks, state explicit step gates:
     ```text
     1. [Step] -> verify: [check]
     2. [Step] -> verify: [check]
     3. [Step] -> verify: [check]
     ```
   - Conclude every plan with an explicit `Recommended Implementation Mode` (Build vs Build in Parallel / MultiTask)
   - Generate planning docs before coding: PRD, architecture, system_design, tech_doc, task_list
   - Identify dependencies and risks
   - Break down into phases

2. **TDD Approach (Test-First Verification)**
   - Use **tdd-guide** agent
   - For bugs: write a failing test reproducing the defect first; verify it fails before touching code
   - For features: write tests first (RED)
   - Implement minimal code to pass tests (GREEN) — pass the Senior Engineer Simplicity Test
   - Refactor cleanly with orthogonal edit immunity (IMPROVE)
   - Verify 80%+ coverage
   - **Frontend UI Quality:** Explicitly test and handle all 5 Data Contract states (`Loading`, `Empty`, `Error`, `Ready`, `Partial`)
   - **Public Website SEO Invariants:** Enforce crawlable `<a href="...">` links, Next.js `<Image priority>` on LCP heroes (never lazy-load LCP), genuine HTTP status codes (`200`, `301`/`308`, `404`/`410` without soft-404s), and preservation of direct `gtag.js` tracking without GTM

3. **Code Review & Reception**
   - Use **code-reviewer** agent immediately after writing code
   - Enforce **The Spec is a Vision Document**: silence is not permission for broken edge cases; evaluate what a reasonable user expects
   - Track **Declined to Judge**: explicitly enumerate any considered concerns set aside as out-of-scope
   - Apply **receiving-code-review** discipline: eliminate performative agreement ("You're totally right!"), verify technically before editing, apply YAGNI checks, and push back with evidence
   - Address CRITICAL and HIGH issues
   - Fix MEDIUM issues when possible

4. **Commit & Push**
   - Detailed commit messages
   - Follow conventional commits format
   - See [git-workflow.md](./git-workflow.md) for commit message format and PR process

5. **Pre-Review Checks**
   - Verify all automated checks (CI/CD) are passing
   - Resolve any merge conflicts
   - Ensure branch is up to date with target branch
   - Only request review after these checks pass
