# Ruygrok Group Platform Skill Collection (`WEB-LLM-SKILLS`)

> A curated, high-density collection of language-agnostic engineering standards, architecture patterns, workflow protocols, and specialist skills for AI coding assistants (**Cursor IDE**, **Claude Code**, and **Google Antigravity**).

Modeled on the minimalist, single-directory architecture of [`obra/superpowers`](https://github.com/obra/superpowers):
* **Zero Dependencies:** Pure Markdown and self-contained skill utilities. No `node_modules`, no complex installers, no background daemons.
* **Unified Taxonomy:** Everything is a **Skill**. Engineering invariants, specialist playbooks, and actionable workflows all live as clean, non-overlapping `SKILL.md` packages inside `skills/`.
* **Universal & Stack-Agnostic Core:** Base coding standards define clean, general engineering logic once (`coding-standards`) so models adapt naturally to the repository's active stack, paired with deep opt-in playbooks when working in specific frameworks or persistence layers.
* **Invocation Clarity:** Every skill declares `metadata.invocation` as either **`[Proactive Standard]`** (engineering guardrails applied automatically) or **`[User Workflow]`** (explicit task playbooks triggered on demand).

---

## Quick Navigation & Structure

```text
WEB-LLM-SKILLS/
├── README.md       # Master catalog (all 74 skills), usage guides & intake governance
├── LICENSE         # MIT license
└── skills/         # Single source of truth for all capabilities (74 skills)
    ├── using-skills/           # Master meta-skill (universal AI bootstrapper)
    ├── coding-standards/       # Universal language-agnostic engineering & quality floor guards
    ├── writing-plans/          # Unified gated planning & contract breakdown
    ├── tdd-workflow/           # Test-driven development & coverage closure
    ├── code-review/            # High-confidence review, PR audit & silent-failure hunt
    ├── security-review/        # OWASP Top 10, secret/SSRF defense & surface audits
    ├── verification-loop/      # Pre-completion build, type, lint, test & diff gates
    └── ...
```

---

## How to Use Across AI Tools

### 1. In Cursor IDE
* **Reference Any Skill in Chat/Composer:** Type `@skills/<skill-name>/SKILL.md` (e.g. `@skills/coding-standards/SKILL.md` or `@skills/writing-plans/SKILL.md`).
* **Universal User Rule:** Add to Cursor User Rules:
  > *"Before executing any non-trivial task, check `skills/` and follow `skills/using-skills/SKILL.md`."*

### 2. In Claude Code & Google Antigravity
* Both tools natively read the `skills/` directory.
* Direct the assistant: *"Use the `using-skills` meta-skill to guide your task."*

---

## Master Skills Directory (74 Canonical Skills)

### 1. Meta, Discovery & Planning (9)
* **[using-skills](skills/using-skills/SKILL.md)** `[Proactive Standard]` — Master governance directive (1% Proactive Rule, trust boundary, canonical SDLC routing).
* **[brainstorming](skills/brainstorming/SKILL.md)** `[Proactive Standard]` — Socratic requirement discovery and design shaping before building.
* **[interview-me](skills/interview-me/SKILL.md)** `[User Workflow]` — Interactive one-question-at-a-time requirements elicitation protocol.
* **[writing-plans](skills/writing-plans/SKILL.md)** `[User Workflow]` — Gated 70% confidence planning engine, risk assessment, PRD tracking, and bite-sized contract steps.
* **[executing-plans](skills/executing-plans/SKILL.md)** `[User Workflow]` — Single-session plan execution with shared SDD progress ledger and completion contract.
* **[spec-driven-development](skills/spec-driven-development/SKILL.md)** `[User Workflow]` — Specification-first engineering with contract verification.
* **[source-driven-development](skills/source-driven-development/SKILL.md)** `[Proactive Standard]` — Grounding architecture and implementation decisions strictly in verified sources and docs.
* **[constraint-driven-development](skills/constraint-driven-development/SKILL.md)** `[User Workflow]` — Codifying project quality bars as measurable `CONSTRAINTS.md` contracts with de facto tooling.
* **[subagent-driven-development](skills/subagent-driven-development/SKILL.md)** `[User Workflow]` — Parallel fresh subagents per plan task with two-stage spec & quality review.

### 2. Core Engineering Standards, Testing & Verification (8)
* **[coding-standards](skills/coding-standards/SKILL.md)** `[Proactive Standard]` — Universal engineering invariants, Anti-Bar-Lowering Floor Guard, Anti-Sycophancy, security hygiene, and cross-stack examples.
* **[tdd-workflow](skills/tdd-workflow/SKILL.md)** `[Proactive Standard]` — RED-GREEN-REFACTOR discipline, native runner/PM detection, coverage-gap closure (>=80%), and TDD evidence reporting.
* **[verification-loop](skills/verification-loop/SKILL.md)** `[Proactive Standard]` — Pre-completion gate across build, typecheck, lint, test coverage, secret scans, and git diffs.
* **[code-review](skills/code-review/SKILL.md)** `[Proactive Standard]` — Read-only polyglot code & PR review (>=80% confidence gate, HIGH/CRITICAL proof, Karpathy simplicity, formatter gate, silent-failure hunting).
* **[receiving-code-review](skills/receiving-code-review/SKILL.md)** `[Proactive Standard]` — Objective, non-defensive technical verification of code review feedback.
* **[systematic-debugging](skills/systematic-debugging/SKILL.md)** `[Proactive Standard]` — Falsification-ranked root-cause investigation and four-phase debugging without speculative fixes.
* **[safe-refactor](skills/safe-refactor/SKILL.md)** `[Proactive Standard]` — Behavior-preserving refactoring, code simplification, and tiered dead-code cleanup.
* **[surgical-patch](skills/surgical-patch/SKILL.md)** `[Proactive Standard]` — Minimal-diff defect remediation at the narrowest responsible layer with zero drive-by cleanup.

### 3. Behavioral Discipline & Quality Helpers (4)
* **[karpathy-guidelines](skills/karpathy-guidelines/SKILL.md)** `[Proactive Standard]` — Think before coding, simplicity first, surgical changes, and goal-driven execution.
* **[e2e-testing](skills/e2e-testing/SKILL.md)** `[User Workflow]` — End-to-end Playwright & Agent Browser journeys, Page Object Model, flake quarantine, and trace management.
* **[build-error-resolver](skills/build-error-resolver/SKILL.md)** `[User Workflow]` — Polyglot incremental compiler/type-error resolution (TS, Go, Rust, Python, JVM) without masking warnings.
* **[deprecation-and-migration](skills/deprecation-and-migration/SKILL.md)** `[Proactive Standard]` — Systematic zero-downtime API deprecation and schema migration workflows.

### 4. Backend, APIs, Persistence & Security (10)
* **[architect](skills/architect/SKILL.md)** `[Proactive Standard]` — Principal system architecture, domain boundaries, scalability, and ADRs.
* **[api-design](skills/api-design/SKILL.md)** `[Proactive Standard]` — REST API conventions: resource naming, status codes, pagination, filtering, error envelopes, and rate limiting.
* **[backend-patterns](skills/backend-patterns/SKILL.md)** `[Proactive Standard]` — Production backend architecture, service/repository boundaries, caching, and resilience patterns.
* **[nestjs-patterns](skills/nestjs-patterns/SKILL.md)** `[Proactive Standard]` — NestJS enterprise architecture on Fastify, modules, providers, DTO validation, and guards.
* **[fastapi-patterns](skills/fastapi-patterns/SKILL.md)** `[Proactive Standard]` — Production FastAPI async routes, Pydantic v2 schemas, dependency injection, and auth.
* **[python-patterns](skills/python-patterns/SKILL.md)** `[Proactive Standard]` — Pythonic idioms, typing protocols, async patterns, generators, and robust package design.
* **[postgres-patterns](skills/postgres-patterns/SKILL.md)** `[Proactive Standard]` — PostgreSQL B-tree/GIN/partial indexing, RLS optimization, `EXPLAIN ANALYZE` review, `SKIP LOCKED`, and pooling.
* **[redis-patterns](skills/redis-patterns/SKILL.md)** `[Proactive Standard]` — Redis data structures, cache-aside patterns, distributed locks, rate limiting, and pub/sub.
* **[docker-patterns](skills/docker-patterns/SKILL.md)** `[Proactive Standard]` — Multi-stage Docker builds, non-root containers, networking, and Compose hygiene.
* **[security-review](skills/security-review/SKILL.md)** `[Proactive Standard]` — OWASP Top 10 checklist, secrets/SSRF/SQLi remediation, cloud infra security, and MCP/agent surface audits.

### 5. Frontend, Design Systems, UX & SEO (11)
* **[frontend-architecture](skills/frontend-architecture/SKILL.md)** `[Proactive Standard]` — Next.js (websites) vs. Vite React (webapps) split, 5-state Data Contract, Zero-LocalStorage law, and mobile ergonomics.
* **[design-taste-frontend](skills/design-taste-frontend/SKILL.md)** `[Proactive Standard]` — Complete production design kit, typography/palette dealing, layout geometry, and Chrome visual QA scripts.
* **[frontend-design](skills/frontend-design/SKILL.md)** `[Proactive Standard]` — Concise aesthetic direction, typography authority, and anti-AI-slop visual rules.
* **[figma-designer](skills/figma-designer/SKILL.md)** `[Proactive Standard]` — Figma MCP design system rules: two-layer tokens, auto-layout variables, and component variant matrices.
* **[landing-page-design](skills/landing-page-design/SKILL.md)** `[Proactive Standard]` — Conversion-focused landing page structure, 1:1:1 intent law, proof, and objection handling.
* **[responsive-design-system](skills/responsive-design-system/SKILL.md)** `[Proactive Standard]` — 4-tier breakpoint geometry, mobile-first enhancement, container queries, and 44x44px touch floors.
* **[website-seo-system](skills/website-seo-system/SKILL.md)** `[Proactive Standard]` — Build-time SEO & crawlability (Next.js metadata, `sitemap.ts`, JSON-LD, CWV targets, `gtag.js`) and site audit checklist.
* **[a11y-architect](skills/a11y-architect/SKILL.md)** `[Proactive Standard]` — WCAG 2.2 AA accessibility architecture, semantic HTML, ARIA patterns, and keyboard focus audits.
* **[break-ui](skills/break-ui/SKILL.md)** `[User Workflow]` — Stress-testing UI layouts with adversarial edge-case data (long names, RTL, missing images, extreme overflows).
* **[unslop](skills/unslop/SKILL.md)** `[Proactive Standard]` — Stripping generic template styling, visual bloat, and AI-cliché copy from existing interfaces.
* **[theme-factory](skills/theme-factory/SKILL.md)** `[User Workflow]` — Multi-theme palette & typography styling toolkit for HTML pages, decks, and documents.

### 6. Development Lifecycle, Git, Ops & Diagnostics (13)
* **[code-explorer](skills/code-explorer/SKILL.md)** `[User Workflow]` — Execution-path tracing, dependency mapping, and architecture discovery across existing repos.
* **[performance-optimizer](skills/performance-optimizer/SKILL.md)** `[Proactive Standard]` — Latency reduction, memory profiling, query tuning, bundle optimization, and caching analysis.
* **[spec-miner](skills/spec-miner/SKILL.md)** `[User Workflow]` — Reverse-engineering formal Requirement and Invariant specs from existing legacy codebases.
* **[docs-lookup](skills/docs-lookup/SKILL.md)** `[User Workflow]` — Resolving current library/framework documentation and API references via Context7 MCP / primary docs.
* **[docs-and-codemaps](skills/docs-and-codemaps/SKILL.md)** `[User Workflow]` — Generating token-lean `docs/CODEMAPS/` architecture maps and syncing docs from real source files.
* **[using-git-worktrees](skills/using-git-worktrees/SKILL.md)** `[User Workflow]` — Creating isolated git worktrees cleanly with verified baseline tests.
* **[finishing-a-development-branch](skills/finishing-a-development-branch/SKILL.md)** `[User Workflow]` — Structured merge/PR/cleanup/discard completion workflow once tests pass.
* **[create-pr](skills/create-pr/SKILL.md)** `[User Workflow]` — Analyzing branch commits & templates to push clean, well-structured GitHub Pull Requests.
* **[project-init](skills/project-init/SKILL.md)** `[User Workflow]` — Detecting repo stack manifests and producing a dry-run skills onboarding plan.
* **[pm2-setup](skills/pm2-setup/SKILL.md)** `[User Workflow]` — Analyzing project services to generate PM2 ecosystem configurations and startup helpers.
* **[autonomous-loops](skills/autonomous-loops/SKILL.md)** `[User Workflow]` — Managing bounded autonomous execution loops with checkpoints, stop conditions, and stall escalation.
* **[session-handoff](skills/session-handoff/SKILL.md)** `[User Workflow]` — Saving/resuming evidence-backed Markdown session handoffs and managing git checkpoints.
* **[harness-audit](skills/harness-audit/SKILL.md)** `[User Workflow]` — Auditing agent harness setups across 7 reliability/context/security dimensions plus model-tier routing.

### 7. Skills Engineering, Learning, Evaluation & Tooling (6)
* **[mcp-builder](skills/mcp-builder/SKILL.md)** `[User Workflow]` — Designing, implementing, evaluating, and configuring Model Context Protocol servers (TS/Python + `references/mcp-servers.json`).
* **[skill-creator](skills/skill-creator/SKILL.md)** `[User Workflow]` — Authoring, benchmarking, git-history extracting, auditing, and packaging high-leverage skills.
* **[session-learning](skills/session-learning/SKILL.md)** `[User Workflow]` — Extracting, overlap-auditing, and formatting reusable session patterns & portable instincts.
* **[output-evaluator](skills/output-evaluator/SKILL.md)** `[User Workflow]` — Scoring agent responses against a 5-axis rubric (accuracy, completeness, clarity, actionability, conciseness).
* **[claude-api](skills/claude-api/SKILL.md)** `[Proactive Standard]` — Anthropic Claude SDK usage: model IDs, adaptive thinking, streaming, and prompt tuning.
* **[opensource-manager](skills/opensource-manager/SKILL.md)** `[User Workflow]` — Preparing private repositories for clean open-source release with secret sanitization and contributor docs.

### 8. Document & Format Engineering (4)
* **[docx](skills/docx/SKILL.md)** `[User Workflow]` — Word document creation, OOXML manipulation, tracked changes, and schema validation.
* **[pdf](skills/pdf/SKILL.md)** `[User Workflow]` — PDF text/table extraction, form filling, annotation, and programmatic PDF generation.
* **[pptx](skills/pptx/SKILL.md)** `[User Workflow]` — PowerPoint slide creation, master layouts, visual QA thumbnails, and XML validation.
* **[xlsx](skills/xlsx/SKILL.md)** `[User Workflow]` — Excel spreadsheet modeling, dynamic formulas, LibreOffice recalculation, and formatting.

### 9. Communication, Productivity, Ideation & Strategy (9)
* **[aside](skills/aside/SKILL.md)** `[User Workflow]` — Answering mid-task side questions cleanly without derailing or losing active workflow state.
* **[jira](skills/jira/SKILL.md)** `[User Workflow]` — Fetching Jira tickets, deriving acceptance criteria/tests, commenting, and transitioning statuses via MCP/REST.
* **[chief-of-staff](skills/chief-of-staff/SKILL.md)** `[User Workflow]` — 4-tier multi-channel message triage, reply drafting, and scheduling follow-through workflows.
* **[marketing-campaign](skills/marketing-campaign/SKILL.md)** `[User Workflow]` — End-to-end marketing positioning, landing copy, email sequences, social posts, ad variants, and calendars.
* **[doc-coauthoring](skills/doc-coauthoring/SKILL.md)** `[User Workflow]` — Three-stage collaborative document drafting with blind-spot reader verification.
* **[internal-comms](skills/internal-comms/SKILL.md)** `[User Workflow]` — 3P status updates, incident reports, engineering memos, and leadership briefings.
* **[idea-refine](skills/idea-refine/SKILL.md)** `[User Workflow]` — Divergent and convergent ideation turning raw prompts into sharpened high-leverage concepts.
* **[discernment-nudge](skills/discernment-nudge/SKILL.md)** `[Proactive Standard]` — Appending 2–3 critical reflection prompts after major architectural plans or estimates.
* **[token-compression](skills/token-compression/SKILL.md)** `[Proactive Standard]` — High-density, zero-fluff communication maximizing technical signal per token.

---

## Skill Intake & Quality Guidelines

1. **Selective Cherry-Picking (Zero Bloat):**  
   Never bulk-copy external repositories. Maintain a curated, non-overlapping core where every added skill contributes a genuinely distinct capability.
2. **Platform Stack Alignment:**  
   Candidate skills should strengthen or align cleanly with the **Ruygrok Group Platform Infrastructure**:
   * **Frontend:** Next.js + React + TypeScript on Cloudflare Workers / Edge (plus Vite SPAs for private webapps).
   * **Backend:** Node.js (NestJS on Fastify) + TypeScript + Drizzle ORM on AWS Lambda.
   * **Specialized Services:** Rust (low latency/high CPU), Python with FastAPI (data/AI), Go (infrastructure).
   * **Persistence & Identity:** Neon Postgres (AWS), Cloudflare R2 storage, WorkOS authentication.
   * *(Native mobile / React Native skills belong in the sibling `NATIVE-LLM-SKILLS` repository).*
3. **Immutability, Openness & Safety First:**  
   Keep base standards general and adaptable across stacks; enforce zero hardcoded credentials, schema validation at trust boundaries, and immutable data flow.
4. **Token Density & Progressive Disclosure:**  
   Keep `SKILL.md` entrypoints focused and clean (<~300–500 lines), offloading deep specifications or large examples into `references/`. Keep formatting crisp and ASCII-safe (`[PASS]`, `[FAIL]`, `[GOOD]`, `[BAD]`).
5. **Strict Commit Governance (Zero Auto-Commits):**  
   AI assistants may prepare, validate, and summarize changes, but **MUST NEVER run `git commit` automatically**. Present exact verification results and suggested commit details for the human developer to review and commit manually.

---

## License
MIT
