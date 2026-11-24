# Ruygrok Group Platform Skill Collection (`WEB-LLM-SKILLS`)

> A curated, high-density collection of engineering standards, architecture patterns, workflow protocols, and agent personas for AI coding assistants (**Cursor IDE**, **Claude Code**, and **Google Antigravity**).

Modeled on the minimalist, single-directory architecture of [`obra/superpowers`](https://github.com/obra/superpowers):
* **Zero Dependencies:** Pure Markdown and structured references. No `node_modules`, no complex compilers, no background daemons.
* **Unified Taxonomy:** Everything is a **Skill**. Coding rules, agent personas, commands, and workflows all live as clean, standardized `SKILL.md` packages inside `skills/`.
* **Zero Information Loss:** 100% of our engineering invariants, language rules, personas, and workflows are fully preserved.

---

## Quick Navigation & Structure

```text
WEB-LLM-SKILLS/
├── README.md       # Master catalog, usage instructions & governance guidelines
├── .gitignore      # Repository git hygiene
└── skills/         # Single source of truth for all capabilities (117 skills)
    ├── using-skills/           # Master meta-skill (universal AI bootstrapper)
    ├── standards-common/       # Core engineering invariants & quality floor guards
    ├── standards-typescript/   # TypeScript style, strict typing, immutability
    ├── standards-react/        # React & Next.js component architecture
    ├── agent-architect/        # Software architecture & domain modeling persona
    ├── agent-code-reviewer/    # Confidence-based code review persona
    ├── workflow-plan/          # Implementation planning protocol
    ├── api-design/             # REST API design patterns
    ├── tdd-workflow/           # Test-driven development loop
    └── ...
```

---

## How to Use Across AI Tools

### 1. In Cursor IDE
* **Reference Any Skill in Chat/Composer:** Simply type `@skills/<skill-name>/SKILL.md` (e.g. `@skills/standards-typescript/SKILL.md` or `@skills/workflow-plan/SKILL.md`).
* **Universal Rule:** You can instruct Cursor in user rules:
  > *"Before executing any non-trivial task, check `skills/` and follow the relevant `SKILL.md` instructions."*
* **Exporting to a Project:** Copy any skill directly to `.cursor/rules/<name>.mdc` in your target project if you want file-glob auto-attachment.

### 2. In Claude Code & Antigravity
* Claude Code and Google Antigravity natively read the `skills/` directory.
* Direct the model: `"Use the using-skills meta-skill to guide your task."`

---

## Master Skills Directory

### 🧠 1. Process & Planning
* **[using-skills](skills/using-skills/SKILL.md)** — Master governance meta-skill; teaches AI how to discover and apply skills.
* **[brainstorming](skills/brainstorming/SKILL.md)** — Socratic requirement discovery before building or planning.
* **[writing-plans](skills/writing-plans/SKILL.md)** — Granular, step-by-step implementation plan drafting.
* **[executing-plans](skills/executing-plans/SKILL.md)** — Executing plans with test verification and checkpointing.
* **[interview-me](skills/interview-me/SKILL.md)** — Interactive requirements elicitation interview protocol.
* **[investigate-first](skills/investigate-first/SKILL.md)** — Deep codebase investigation before proposing code edits.
* **[spec-driven-development](skills/spec-driven-development/SKILL.md)** — Spec-first engineering with contract verification.
* **[source-driven-development](skills/source-driven-development/SKILL.md)** — Grounding implementations strictly in existing repo patterns.
* **[constraint-driven-development](skills/constraint-driven-development/SKILL.md)** — Architecting against hard real-world operational constraints.
* **[planning](skills/planning/SKILL.md)** — Unified planning standards and risk management.

### 🛡️ 2. Core Standards & Quality Invariants
* **[standards-common](skills/standards-common/SKILL.md)** — Quality floor guards, simplicity (KISS), immutability, no swallowed errors, and atomic commits.
* **[tdd-workflow](skills/tdd-workflow/SKILL.md)** — Test-driven development (red-green-refactor) with zero skipped tests.
* **[verification-loop](skills/verification-loop/SKILL.md)** — Systematic verification protocol across linting, typechecking, and tests.
* **[systematic-debugging](skills/systematic-debugging/SKILL.md)** — Hypothesis-driven bug isolation and root-cause resolution.
* **[safe-refactor](skills/safe-refactor/SKILL.md)** — Behavior-preserving refactoring with regression barriers.
* **[surgical-patch](skills/surgical-patch/SKILL.md)** — Minimal diff engineering without unrelated reformatting.
* **[karpathy-guidelines](skills/karpathy-guidelines/SKILL.md)** — Pragmatic AI engineering principles and clean abstractions.

### 💻 3. Language & Framework Standards
* **[standards-typescript](skills/standards-typescript/SKILL.md)** — TypeScript conventions, strict typing, zero unvalidated `any`, and immutability.
* **[standards-react](skills/standards-react/SKILL.md)** — React/Next.js architecture, custom hooks, Server Components, and RTL testing.
* **[standards-python](skills/standards-python/SKILL.md)** — Pythonic design patterns, type hints, dataclasses, and pytest conventions.
* **[standards-rust](skills/standards-rust/SKILL.md)** — Rust safety invariants, RAII, ownership, cargo testing, and error handling.
* **[standards-golang](skills/standards-golang/SKILL.md)** — Go idioms, table-driven tests, goroutine lifecycles, and error wrapping.
* **[standards-web](skills/standards-web/SKILL.md)** — HTML/CSS standards, accessibility (WCAG), Core Web Vitals, and CSP security.
* **[fastapi-patterns](skills/fastapi-patterns/SKILL.md)** — Production FastAPI async routes, Pydantic schemas, and dependency injection.
* **[nestjs-patterns](skills/nestjs-patterns/SKILL.md)** — NestJS enterprise architecture on Fastify, providers, and modules.
* **[python-patterns](skills/python-patterns/SKILL.md)** — Advanced Python design patterns, generators, and context managers.

### 🗄️ 4. Database, Cloud & Architecture
* **[api-design](skills/api-design/SKILL.md)** — REST API conventions: resource naming, pagination, status codes, versioning, and rate limiting.
* **[backend-patterns](skills/backend-patterns/SKILL.md)** — Production backend architecture, service boundaries, and persistence decoupling.
* **[postgres-patterns](skills/postgres-patterns/SKILL.md)** — PostgreSQL query optimization, B-tree/GIN indexing, schema design, and RLS.
* **[redis-patterns](skills/redis-patterns/SKILL.md)** — Cache-aside strategies, key namespacing, TTL policies, and connection pooling.
* **[docker-patterns](skills/docker-patterns/SKILL.md)** — Multi-stage Docker builds, non-root execution, and minimal image layers.
* **[security-review](skills/security-review/SKILL.md)** — Automated code auditing against OWASP Top 10 vulnerabilities.

### 🎨 5. Frontend, Design & User Experience
* **[design-taste-frontend](skills/design-taste-frontend/SKILL.md)** — Premium design system: color palettes, typography scales, layout tokens, and UI components.
* **[frontend-design](skills/frontend-design/SKILL.md)** — Aesthetic direction, editorial typography, and anti-AI-slop design studio rules.
* **[figma-designer](skills/figma-designer/SKILL.md)** — Figma MCP integration: two-layer color tokens, auto-layout, and living Foundation frames.
* **[frontend-architecture](skills/frontend-architecture/SKILL.md)** — Next.js / Vite architecture, 5-state contract, and Zero-LocalStorage law.
* **[landing-page-design](skills/landing-page-design/SKILL.md)** — Conversion-focused landing page geometry, hero sections, and social proof layouts.
* **[responsive-design-system](skills/responsive-design-system/SKILL.md)** — 4-tier breakpoint geometry (mobile, tablet, desktop, wide) and fluid sizing.
* **[website-seo-system](skills/website-seo-system/SKILL.md)** — Technical SEO, metadata, OpenGraph, JSON-LD schemas, and Core Web Vitals.
* **[break-ui](skills/break-ui/SKILL.md)** — Visual regression testing and edge-case boundary testing for complex web UIs.
* **[unslop](skills/unslop/SKILL.md)** — Stripping generic, low-effort AI copy and visual patterns.
* **[theme-factory](skills/theme-factory/SKILL.md)** — Dynamic theme generation across light/dark modes with cohesive color theory.

### 🤖 6. Specialized Agent Personas
* **[agent-architect](skills/agent-architect/SKILL.md)** — Principal software architect for system topology, domain boundaries, and blueprints.
* **[agent-code-reviewer](skills/agent-code-reviewer/SKILL.md)** — High-confidence code review with strict false-positive suppression (>80% confidence).
* **[agent-planner](skills/agent-planner/SKILL.md)** — Strategic implementation planner and risk analyst.
* **[agent-security-reviewer](skills/agent-security-reviewer/SKILL.md)** — Security auditor for credentials, injection, auth flows, and supply chain.
* **[agent-build-error-resolver](skills/agent-build-error-resolver/SKILL.md)** — Minimal diff build and type error triage specialist.
* **[agent-database-reviewer](skills/agent-database-reviewer/SKILL.md)** — Database schema, migration, and query review specialist.
* **[agent-performance-optimizer](skills/agent-performance-optimizer/SKILL.md)** — Latency reduction, caching, memory profiling, and query tuning.
* **[agent-silent-failure-hunter](skills/agent-silent-failure-hunter/SKILL.md)** — Detector of swallowed exceptions, empty catches, and unlogged errors.
* **[agent-spec-miner](skills/agent-spec-miner/SKILL.md)** — Reverse-engineer specs, invariants, and test matrices from legacy code.
* **[agent-tdd-guide](skills/agent-tdd-guide/SKILL.md)** — Strict test-driven development coach.
* **[agent-e2e-runner](skills/agent-e2e-runner/SKILL.md)** — End-to-end browser automation runner.
* **[agent-a11y-architect](skills/agent-a11y-architect/SKILL.md)** — Web accessibility (WCAG 2.1 AA) and semantic HTML auditor.
* **[agent-code-simplifier](skills/agent-code-simplifier/SKILL.md)** — Eliminates speculative abstraction and dead code while preserving contracts.
* *(Plus: `agent-chief-of-staff`, `agent-code-explorer`, `agent-doc-updater`, `agent-docs-lookup`, `agent-evaluator`, `agent-harness-optimizer`, `agent-loop-operator`, `agent-marketing`, `agent-opensource-manager`, `agent-seo-specialist`)*.

### ⚡ 7. Actionable Workflow Prompts
* **[workflow-plan](skills/workflow-plan/SKILL.md)** — Structured planning workflow with risk analysis and user gate.
* **[workflow-feature-dev](skills/workflow-feature-dev/SKILL.md)** — Guided end-to-end feature delivery.
* **[workflow-quality-gate](skills/workflow-quality-gate/SKILL.md)** — Pre-merge quality verification gate.
* **[workflow-review-pr](skills/workflow-review-pr/SKILL.md)** — Deep multi-perspective automated PR review.
* **[workflow-security-scan](skills/workflow-security-scan/SKILL.md)** — Secret detection, path traversal, and dependency scan.
* **[workflow-test-coverage](skills/workflow-test-coverage/SKILL.md)** — Coverage gap analysis and automated test synthesis.
* **[workflow-build-fix](skills/workflow-build-fix/SKILL.md)** — Automated build/compile error remediation.
* **[workflow-refactor-clean](skills/workflow-refactor-clean/SKILL.md)** — Safe dead code and abstraction cleanup.
* **[workflow-project-init](skills/workflow-project-init/SKILL.md)** — New project scaffolding with established standards.
* **[workflow-pr](skills/workflow-pr/SKILL.md)** — Polished GitHub Pull Request generator.

### 📄 8. Document & Format Engineering
* **[docx](skills/docx/SKILL.md)** — Word document processing, XML schema validation, and tracked changes.
* **[pdf](skills/pdf/SKILL.md)** — PDF generation, layout extraction, and document processing.
* **[pptx](skills/pptx/SKILL.md)** — PowerPoint presentation design, master slides, and vector graphics.
* **[xlsx](skills/xlsx/SKILL.md)** — Excel spreadsheet engineering, formulas, formatting, and data tables.

### 🔌 9. Lifecycle, Collaboration & Meta Skills
* **[mcp-builder](skills/mcp-builder/SKILL.md)** — Building and connecting Model Context Protocol tools (with `references/mcp-servers.json`).
* **[skill-creator](skills/skill-creator/SKILL.md)** — Authoring and benchmarking new high-leverage skills.
* **[using-git-worktrees](skills/using-git-worktrees/SKILL.md)** — Parallel development branch isolation using git worktrees.
* **[subagent-driven-development](skills/subagent-driven-development/SKILL.md)** — Parallel subagent coordination with isolated context.
* **[finishing-a-development-branch](skills/finishing-a-development-branch/SKILL.md)** — Branch cleanup, squash preparation, and merge readiness.
* **[receiving-code-review](skills/receiving-code-review/SKILL.md)** — Objective, non-defensive evaluation of review comments.
* **[token-compression](skills/token-compression/SKILL.md)** — High-density, fluff-free responses with zero conversational filler.
* **[idea-refine](skills/idea-refine/SKILL.md)** — Divergent and convergent structured ideation.
* **[internal-comms](skills/internal-comms/SKILL.md)** — 3P status reports, incident updates, and engineering memos.
* **[doc-coauthoring](skills/doc-coauthoring/SKILL.md)** — 3-stage collaborative document drafting.
* **[deprecation-and-migration](skills/deprecation-and-migration/SKILL.md)** — Zero-downtime deprecation and schema migration protocols.
* **[discernment-nudge](skills/discernment-nudge/SKILL.md)** — Critical reflection checks after consequential architectural decisions.
* **[claude-api](skills/claude-api/SKILL.md)** — Anthropic SDK integration, adaptive thinking, and prompt tuning.

---

## Skill Intake & Quality Guidelines

1. **Selective Cherry-Picking (Zero Bloat):**  
   Never bulk-copy external repositories. We maintain a curated, high-density core. Every bolted-on skill must offer a distinct, non-redundant capability.
2. **Platform Stack Alignment:**  
   Candidate skills must directly enhance the **Ruygrok Group Platform Infrastructure**:
   * **Frontend:** Next.js + React + TypeScript on Cloudflare Workers / Edge.
   * **Backend:** Node.js (NestJS on Fastify) + TypeScript + Drizzle ORM on AWS Lambda.
   * **Specialized Services:** Rust (low latency/high CPU), Python with FastAPI (data/AI), Go (infrastructure).
   * **Persistence & Identity:** Neon Postgres (AWS), Cloudflare R2 storage, WorkOS authentication.
   * *(Native mobile / React Native skills belong in the sibling `NATIVE-LLM-SKILLS` repository)*.
3. **Immutability & Safety First:**  
   Strict security protocols: zero hardcoded credentials, boundary input sanitization, and immutable data flow in all sample code.
4. **Token Denseness & Clean Formatting:**  
   Maximize reasoning output while minimizing static context bloat. Use clean ASCII formatting (`[PASS]`, `[FAIL]`, `[GOOD]`, `[BAD]`) to avoid terminal corruption.
5. **Strict Commit Governance (Zero Auto-Commits):**  
   AI assistants may prepare, validate, and stage changes, but **MUST NEVER run `git commit`**. The commit command is formatted and presented for the human developer to review and execute manually.

---

## License
MIT
