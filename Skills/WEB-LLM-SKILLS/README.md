# Ruygrok Group — Platform Development & Management Skill Collection

> **Organization:** **Ruygrok Group**  
> **Core Purpose:** The central skill collection designed for the collective actions towards developing and managing a platform, primarily geared towards websites and webapps.  
> **Repository:** `WEB-LLM-SKILLS`  
> **Target Harnesses:** **Google Antigravity**, **Cursor IDE**, and **Claude Code**  
> **Governance:** [SKILL_INTAKE_SOP.md](./SKILL_INTAKE_SOP.md) & [SKILL_COLLECTIONS_REFERENCE.md](./SKILL_COLLECTIONS_REFERENCE.md)  
> **Git Commit Policy:** Manual Developer Commits (No Automated AI Commits)  

---

## 1. Executive Summary & Purpose

This repository houses the personal, unified agent skill collection and software engineering knowledge base for **Ruygrok Group**. 

The collection is designed for the collective actions required to develop, scale, and manage a modern platform, with primary engineering gearing toward production **websites and webapps**. Rather than relying on generic, bloated public plugins, this repository provides a curated, polyglot foundation tuned specifically for Ruygrok Group's architecture. It equips autonomous AI coding agents across **Google Antigravity**, **Cursor**, and **Claude Code** with exact architectural patterns, strict quality guardrails, and deterministic execution protocols.

Providing access to 45 agents, 43 skills, and 72 legacy command shims across all supported harnesses.

### Repository Architecture & Quick Status
|-- agents/           # 45 specialized subagents for delegation

| Feature | Count |
| --- | --- |
| Agents | 45 agents |
| Commands | 72 commands |
| Skills | 43 skills |

---

## 2. Provenance & Skill Ingestion Methodology

### Where This Collection Comes From
1. **Consolidated Core Foundation:** Bootstrapped from a modern polyglot core, heavily pruned to strip away non-stack runtimes (legacy Java/Spring, PHP/Laravel, .NET, C++, Swift/Kotlin native mobile, and extraneous open-source repository overhead).
2. **Cherry-Picked External Collections:** Systematically harvested high-leverage capabilities from external repositories and sister collections:
   - **From Caveman Code (Candidate #1):**
     - `surgical-patch`: Zero-drift bug remediation modifying only the narrowest responsible layer.
     - `investigate-first`: Evidence-based diagnosis strictly separating symptoms from causes prior to editing.
     - `verify-and-stop`: Scope-locked validation stopping immediately upon satisfying acceptance criteria.
     - `token-compression`: High-density, fluff-free communication preserving 100% technical facts and diffs.
     - `safe-refactor`: Behavior-preserving structural changes with buildable intermediate states.
     - `lean-build`: Anti-overengineering constraints eliminating speculative provider factories and config bloat.
   - **From Agent Skills by Addy Osmani (Candidate #2):**
     - `constraint-driven-development`: Written quality contracts (`CONSTRAINTS.md`) and automated floor guards catching silenced checks, deleted tests, or weakened thresholds.
     - `doubt-driven-development`: Adversarial review protocol (CLAIM $\rightarrow$ EXTRACT $\rightarrow$ DOUBT $\rightarrow$ RECONCILE $\rightarrow$ STOP) biased to disprove before non-trivial decisions stand.
     - `code-simplification`: Dedicated complexity and nesting reduction pass with block-level `simplify-ignore` protection.
     - `source-driven-development`: Authoritative documentation grounding and citation protocol (DETECT $\rightarrow$ FETCH $\rightarrow$ IMPLEMENT $\rightarrow$ CITE) with HTTP revalidation caching.
     - `interview-me`: Disciplined one-question-at-a-time requirement elicitation with attached hypotheses until reaching ~95% confidence before planning or coding.
     - `spec-driven-development`: Forward SDD lifecycle featuring Phase 0 Capability Map modular decomposition and gated PRD specifications.
     - `deprecation-and-migration`: Safely sunsetting code, API deprecation, and zero-downtime database and service migrations (expand/contract, dual-write).
     - `idea-refine`: Structured divergent/convergent ideation using SCAMPER, HMW, Inversion, and Pre-mortem frameworks.
   - **From Andrej Karpathy Guidelines (Candidate #3):**
     - `karpathy-guidelines`: Epistemological and behavioral coding guardrails enforcing explicit assumption surfacing, the Senior Engineer Simplicity Test, orthogonal edit immunity (100% diff traceability to prompt), and declarative goal-driven execution loops (`[Step] -> verify: [check]`).
   - **From Anthropic Official Skills (Candidate #4):**
     - `docx`: Production Word document processing (.docx, .dotx) with tracked changes, comments, and ISO/IEC 29500 XML schema validation.
     - `xlsx`: Excel spreadsheet engineering (.xlsx, .csv) with formula recalculation error detection (`recalc.py`) and financial styling.
     - `pptx`: PowerPoint presentation deck engineering (.pptx, .potx) with visual hierarchy, layout control, and theme styling.
     - `pdf`: Native PDF field inspection, coordinate mapping, fillable form extraction, and image rasterization.
     - `mcp-builder`: Model Context Protocol server development for FastMCP (Python) and MCP SDK (TypeScript) with evaluation testing harness.
     - `skill-creator`: Skill authoring, automated evaluation benchmark runner (`run_eval.py`), trigger description optimizer, and eval-viewer.
     - `theme-factory`: Visual styling engine with 10 curated color palettes, typography pairings, and multi-artifact theming.
     - `doc-coauthoring`: 3-stage collaborative document creation with the isolated Subagent Reader Testing protocol.
     - `internal-comms`: Standardized corporate communications (3P sprint updates, post-mortems, leadership memos, newsletters).
     - `claude-api`: Lean core reference for Claude API models, adaptive thinking, streaming, tool use, and migration/prompt audits.
     - `discernment-nudge`: Epistemological reflection closer modeling fact-checking and assumption-probing on consequential recommendations.
   - **From Superpowers (Candidate #5):**
     - `brainstorming`: Creative ideation with "Look Before You Ask" grounding and the zero-dependency Visual Companion HTTP/WebSocket server (`server.cjs`) for real-time visual exploration in terminal harnesses.
     - `writing-plans`: Contract-bound, bite-sized implementation plans with task right-sizing, step granularity (Test -> Verify Red -> Implement -> Verify Green -> Commit), Global Constraints, and 5 Review Focus failure modes.
     - `subagent-driven-development`: Autonomous plan execution dispatching fresh subagents per task, on-disk progress ledgering (`progress.md`) surviving compaction, task review packages, fix loops, and "Rulings, not stalls".
     - `executing-plans`: Inline execution counterpart to SDD executing tasks sequentially in the current context with on-disk ledgering and final branch review.
     - `finishing-a-development-branch`: Structured integration closeout verifying green test suites, detecting repo vs worktree vs detached HEAD, and executing safe PR/merge choices.
     - `using-git-worktrees`: Workspace isolation across Antigravity, Claude Code, and Cursor with submodule safety guards, stack configuration, and baseline checks.
     - `dispatching-parallel-agents`: Domain-isolated concurrent subagent partitioning with zero history inheritance and integration verification.
     - `systematic-debugging`: Root-cause first debugging ("no fixes without root cause first"), condition-based waiting for flaky async/E2E tests, defense-in-depth, and test polluter isolation.
     - `receiving-code-review`: Anti-sycophantic review reception eliminating performative praise ("You're totally right!"), enforcing technical verification before edits, YAGNI checks, and evidence-based pushback.
   - **From unslop by Damir Sokolovsky (Candidate #6):**
     - `unslop`: Surgical anti-slop UI remediation and redline review turning vibecoded, AI-looking screens into crafted interfaces with product-grounded character. Enforces the 9-pass sequence (Spacing -> Color -> Icons -> Copy -> Type -> Layout -> Details -> Visuals -> Motion), the "One Bright Element & Quiet Chrome" law, Graphite/Warm/Ink neutral ramps, strict 4px spacing scale, and robust Right-to-Left (RTL) logical property and `<bdi>` isolation. Includes path-traversal secure asset resolution (`story-path.mjs`) and optional morphing story transition scripts.
   - **From taste-skill by Leonxlnx (Candidate #7):**
     - `design-taste-frontend`: Anti-slop frontend engineering and design direction skill building websites and web applications at the craft level of `figma.com` and `x.ai`. Enforces mathematical 1440x900 single-section viewport geometry, equal left and right margins, 6 industry planning archetypes (`software`, `gaming`, `tech`, `product`, `service`, `place`), trade-calibrated effect budgeting (WebGL strictly on tech/gaming; zero shaders on cafes/shops), algorithmic color palette and Google Fonts typography dealing, authentic product UI fragments (rewritten HTML in `app-frame`), zero-dependency headless Chrome verification (`consistency.mjs`), anti-slop copy linting (`copy-lint.mjs`), and a deterministic finish gate (`gate.mjs`) with explicit `.taste-skill/waivers.json` accountability logging.
   - **From AI Design Skills by elayadesign (Candidate #8):**
     - `landing-page-design`: Complete system for building high-converting landing pages, marketing sites, and waitlist funnels. Enforces the 1:1:1 intent law (one offer -> one audience -> one primary action), batched intake sequences, strict above-the-fold hierarchy, layout archetype selection (Classic Hero, Long-Form Story, Minimal Conversion, Comparison), benefit-first conversion copywriting formulas, structured objection handling, section-by-section build order, Tailwind type scale, named text styles (Heading 1-6, Title 1-5, Body 1-6, Button, Caption), strict spacing tokens (0-96px), nested corner radius math (`inner = outer - gap`), flat dark mode neutral surfaces, hero text gradients, and scroll-triggered word-by-word tagline reveals.
     - `figma-designer`: Production-grade design canvas and design system protocol for working inside Figma via the Figma MCP. Establishes a 2-layer token architecture (`Core Colors` raw palettes with 10+ shades -> `Color System` semantic tokens with Light/Dark variable modes), living canvas `Foundations` frames with live bound swatches, auto-layout on all parent frames, `GAP` and `CORNER_RADIUS` scoped variables, and full 25-variant component state matrices (5 types x 5 states for buttons, interactive inputs, and skeleton loading views).
   - **From Frontend Extra Skills (Candidate #9):**
     - `responsive-design-system`: Mandatory responsive layout system enforcing 4-tier breakpoint geometry (Mobile `<= 768px`, Tablet `768px < width <= 1024px`, Laptop `1024px < width <= 1920px`, Desktop `> 1920px`), mobile-first CSS/Tailwind progressive enhancement, container queries (`@container`) for autonomous UI components, mobile ergonomics (44x44px min touch targets, iOS 16px font-zoom guard, safe-area insets), and calibrated fluid `clamp()` scales.
     - `website-seo-system`: Proactive build-time website search discoverability and crawlability standard grounded in Next.js 15+ App Router (`generateMetadata`, `app/sitemap.ts`, `app/robots.ts`, `<Image priority>` on hero/LCP images, server-side Schema.org JSON-LD injection), edge cache headers, Core Web Vitals field targets (LCP $\le$ 2.5s, INP $\le$ 200ms, CLS $\le$ 0.1), and tracking preservation with direct `gtag.js` without GTM.
     - `frontend-architecture`: Core frontend and UI/UX architecture specification governing the Next.js (Websites) vs Vite React (Webapps) split, Critical First Paint & prefetching (Option A / Option A/B), Zero-Value number input interaction cycle (focus empties 0, blur restores 0), input constraints, optimistic UI modal error recovery, the Four Pillars of Frontend Architecture, the 5-state Data Contract matrix (`loading`, `empty`, `error`, `ready`, `partial`), and the Zero-LocalStorage Law for private auth data.
3. **Continuous Modular Ingestion:** Governed by the 5-phase lifecycle documented in [SKILL_INTAKE_SOP.md](./SKILL_INTAKE_SOP.md) and tracked in [SKILL_COLLECTIONS_REFERENCE.md](./SKILL_COLLECTIONS_REFERENCE.md).

---

## 3. Platform Infrastructure Architecture

The Ruygrok Group platform architecture is structured across a decoupled, multi-cloud topology designed for low latency, serverless scalability, high compute flexibility, and strict cost efficiency:

```
[ Public Traffic ]
       │
       ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Cloudflare Edge (DNS, CDN, WAF, Edge Workers)                           │
│ • Static Assets & ISR Caching at Edge                                  │
│ • Next.js Frontend via @opennextjs/cloudflare on Cloudflare Workers    │
│ • WorkOS JWT Edge Token Verification                                   │
└──────────────────┬─────────────────────────────────┬───────────────────┘
                   │                                 │
                   │ (Direct Browser Presigned URL)  │ (API Requests)
                   ▼                                 ▼
┌───────────────────────────────┐ ┌──────────────────────────────────────┐
│ Cloudflare R2 Object Storage  │ │ AWS Lambda (Core Backend API)        │
│ • User uploads & media        │ │ • NestJS on Fastify (TypeScript)     │
│ • Public/private asset storage│ │ • WorkOS Core Token Verification     │
│ • $0 egress fees              │ │ • Presigned R2 URL generation        │
└───────────────▲───────────────┘ └──────────────────┬───────────────────┘
                │                                    │ (Pooled connection, 1-2ms)
                │                                    ▼
                │                 ┌──────────────────────────────────────┐
                │                 │ Neon Postgres (AWS Region)           │
                │                 │ • Drizzle ORM Schema & Queries       │
                │                 │ • Tenant-ID Multi-Tenancy per row    │
                │                 └──────────────────────────────────────┘
                │
                │ (Outputs straight to R2)
┌───────────────┴────────────────────────────────────────────────────────┐
│ Google Cloud (Secondary Dedicated Compute)                             │
│ • Cloud Run / Cloud Run Jobs: Heavy CPU, AI, Image/Video processing    │
│ • Google BigQuery: Serverless SQL Data Warehouse & Audit Analytics     │
└────────────────────────────────────────────────────────────────────────┘
```

---

### Detailed Infrastructure Specification

### 1. Frontend Stack
* **Core Stack:** **React with Next.js** + **TypeScript**.
* **Edge Delivery & Rendering:** Deployed via `@opennextjs/cloudflare` on Cloudflare Workers, backed by Cloudflare KV and R2 caching.
  * **Marketing & Public Websites:** Server-side rendered with Incremental Static Regeneration (ISR), cached at the Cloudflare edge for global sub-50ms TTFB.
  * **Web Applications:** Client-side Single Page Application (SPA) served directly from the edge.

### 2. Backend Stack
* **Core API Service:** **Node.js with NestJS on Fastify** + **TypeScript & Drizzle ORM**.
  * Deployed on **AWS Lambda** with Lambda Function URLs as public API endpoints (via `@vendia/serverless-express` or Fastify AWS adapters).
  * Owns all transactional business domains: accounts, catalog, orders, checkout, administration, and billing.
  * **Stateless by Design:** Zero session caching or file storage inside Lambda containers; state is delegated to client storage, Cloudflare KV, or Neon Postgres.
  * **Cold-Start Optimization:** Tuned memory and timeout profiles per endpoint; measure cold starts before launch. Paths are evaluated for Fargate or Lightsail migration only when sustained traffic or long runtimes justify dedicated instances.
* **Dedicated Service Stacks:**
  * **Low Latency / High-Frequency Services:** **Rust** (memory-safe, near-zero runtime overhead).
  * **High CPU Computation Services:** **Rust** (intensive computational tasks, algorithmic crunching).
  * **Data & Machine Learning Services:** **Python with FastAPI**, Apache Spark, and dbt.
  * **Concurrency & Infrastructure Automation:** **Go** (lightweight goroutines, cloud tooling, infra coordination).

### 3. Authentication & Identity Layer
* **Provider:** **WorkOS** (AuthKit for consumer sign-up and login; Enterprise SSO with SAML/OIDC for business customers).
  * Free for up to 1,000,000 monthly active users (MAU); Enterprise SSO billed per enterprise connection.
  * Handles sign-up, login, Multi-Factor Authentication (MFA), and JWT issuance.
* **Defense-in-Depth Verification:**
  1. **Edge Verification:** Cloudflare Workers verify the WorkOS JWT signature at the global network perimeter.
  2. **Core Verification:** NestJS Fastify guards re-validate the token payload, user claims, and role-based tenant permissions in the core API.

### 4. Primary Compute: AWS (Core Infrastructure)
* **Edge & Delivery (Cloudflare):**
  * Global DNS, Anycast CDN, DDoS protection, and WAF rules for all incoming traffic.
  * Caches static assets and cacheable pages at the edge.
  * Optional Cloudflare Worker for lightweight edge logic only (no business logic, no database access).
* **Frontend Hosting & Rendering (Cloudflare Workers):**
  * Next.js + TypeScript via `@opennextjs/cloudflare` on Cloudflare Workers, backed by KV/R2 cache.
  * Website: server rendering with ISR, cached at the edge.
  * Web app: client-side SPA served from the edge.
* **Core Backend (AWS Lambda):**
  * NestJS on Fastify + TypeScript on AWS Lambda using Lambda Function URL as the public endpoint.
  * Verifies WorkOS tokens and generates presigned upload/download URLs for Cloudflare R2.
  * Stateless architecture; no caching or session data in the function.
* **Primary Database (Neon Postgres via AWS):**
  * Serverless Postgres in the exact same AWS region as Lambda instances to keep per-query latency around 1ms to 2ms.
  * Connects through Neon's pooled connection string to handle concurrent Lambda instances safely.
  * **Multi-Tenant Architecture:** Every row carries a `tenant_id`, so data can later be split or moved without redesigning schemas.
  * Development on free tier; budgeted paid plan for production launch.
* **File & Object Storage (Cloudflare R2):**
  * Handles all user uploads, media, and public/private downloads.
  * Transfers directly between clients and R2 via presigned URLs (files never pass through Lambda compute).
  * **Zero Egress Fees:** $0 egress fees for downloads served through Cloudflare.

### 5. Secondary Compute: Google Cloud (Dedicated Requirements)
* **Heavy Compute & Background Jobs (Google Cloud Run / Cloud Run Jobs):**
  * Scales to zero when idle; triggered asynchronously by Cloudflare Workers only for resource-intensive processing (e.g., video/image processing, heavy Python/AI tasks, or long-running jobs >128 MB RAM).
  * Processed outputs are saved straight back to Cloudflare R2 via presigned URLs to avoid Google Cloud egress charges.
* **Data Warehouse & Analytics (Google BigQuery):**
  * Serverless SQL data warehouse (10 GB storage & 1 TB queries free per month).
  * Used for high-volume event logs, audit trails, usage analytics, and platform reporting.
  * Keeps historical and analytical data out of transactional application databases so the primary DB stays small, lean, and fast.

---

## 4. How WEB-LLM-SKILLS Powers This Infrastructure

The 231 skills and 45 specialized subagents in this repository map directly onto Ruygrok Group's platform stack:

| Infrastructure Pillar | Technology | Primary Mapped Skills & Agents |
| :--- | :--- | :--- |
| **Websites & Webapps Frontend** | React, Next.js, TypeScript | `frontend-patterns`, `landing-page-design`, `figma-designer`, `design-taste-frontend`, `unslop`, `react-reviewer`, `modern-web-guidance`, `e2e-testing`, `a11y-debugging` |
| **Core Transactional Backend** | NestJS, Fastify, Drizzle ORM | `backend-patterns`, `api-design`, `database-reviewer`, `security-review` |
| **High-Perf Microservices** | Rust | `rust-reviewer`, `rust-build-resolver`, `coding-standards` |
| **Data & ML Workflows** | Python, FastAPI, BigQuery | `fastapi-reviewer`, `python-reviewer`, `mle-workflow`, `mle-reviewer` |
| **Concurrency & Tooling** | Go, Cloud Infrastructure | `go-reviewer`, `go-build-resolver`, `security-review` |
| **Storage & Edge Logic** | Cloudflare Workers, R2 | `cloudflare-workers` patterns, presigned URL patterns, edge routing |
| **Behavioral Coding Guardrails** | Defect Prevention & Operating Mindset | `karpathy-guidelines`, `surgical-patch`, `verify-and-stop`, `lean-build` |
| **Execution Discipline** | Cross-Cutting Platform Dev | `surgical-patch`, `investigate-first`, `verify-and-stop`, `safe-refactor`, `lean-build`, `token-compression` |
| **Quality Contracts & Floor Guard** | Automated Quality Gates | `constraint-driven-development`, `quality-gate.mjs`, `floor-guard` |
| **Adversarial Verification** | Architecture & Invariant Review | `doubt-driven-development`, `verification-loop` |
| **Code Simplification & Refactoring** | Complexity & Nesting Reduction | `code-simplification`, `safe-refactor`, `refactor-cleaner` |
| **Grounded Implementation** | Official Documentation Authority | `source-driven-development`, `documentation-lookup` |
| **Requirements & Ideation** | User Intent & Specification | `interview-me`, `spec-driven-development`, `idea-refine`, `product-capability`, `brainstorming` |
| **System Lifecycle & Deprecation** | Zero-Downtime Migration & Sunsetting | `deprecation-and-migration`, `database-migrations` |
| **Autonomous Plan Execution** | Subagent Coordination & Progress Ledgering | `subagent-driven-development`, `executing-plans`, `writing-plans` |
| **Workspace & Branch Isolation** | Git Worktrees & Clean Closeout | `using-git-worktrees`, `finishing-a-development-branch` |
| **Root-Cause Diagnostics** | Multi-Layer Debugging & Flaky Test Fixing | `systematic-debugging`, `investigate-first` |
| **Review Reception Discipline** | Anti-Sycophancy & Technical Pushback | `receiving-code-review`, `code-reviewer` |
| **Parallel Agent Dispatching** | Domain-Isolated Subagent Partitioning | `dispatching-parallel-agents`, `team-agent-orchestration` |

---

## 5. Multi-Harness Architecture & Codemap

Every skill is maintained with 100% parity across our three daily-driver AI environments:

```
WEB-LLM-SKILLS/
├── README.md                          <-- Ruygrok Group architecture & skill ecosystem map
├── SKILL_INTAKE_SOP.md                <-- Operational framework for bolting on skills
├── SKILL_COLLECTIONS_REFERENCE.md      <-- Living registry, intake logs, ideas backlog
├── AGENTS.md                          <-- Agent orchestration rules and workflow gates
├── CLAUDE.md                          <-- Direct harness instructions for Claude Code
├── skills/                            <-- Canonical skill home (Antigravity & Claude Code)
│   ├── brainstorming/SKILL.md
│   ├── receiving-code-review/SKILL.md
│   ├── writing-plans/SKILL.md
│   ├── subagent-driven-development/SKILL.md
│   ├── executing-plans/SKILL.md
│   ├── finishing-a-development-branch/SKILL.md
│   ├── unslop/SKILL.md
│   ├── using-git-worktrees/SKILL.md
│   ├── dispatching-parallel-agents/SKILL.md
│   ├── systematic-debugging/SKILL.md
│   ├── karpathy-guidelines/SKILL.md
│   ├── constraint-driven-development/SKILL.md
│   ├── doubt-driven-development/SKILL.md
│   ├── code-simplification/SKILL.md
│   ├── source-driven-development/SKILL.md
│   ├── interview-me/SKILL.md
│   ├── spec-driven-development/SKILL.md
│   ├── deprecation-and-migration/SKILL.md
│   ├── idea-refine/SKILL.md
│   ├── surgical-patch/SKILL.md
│   ├── investigate-first/SKILL.md
│   ├── verify-and-stop/SKILL.md
│   ├── token-compression/SKILL.md
│   ├── safe-refactor/SKILL.md
│   ├── lean-build/SKILL.md
│   ├── landing-page-design/SKILL.md
│   ├── figma-designer/SKILL.md
│   ├── responsive-design-system/SKILL.md
│   ├── website-seo-system/SKILL.md
│   ├── frontend-architecture/SKILL.md
│   └── ... (34 curated active skills)
├── archive/
│   └── legacy-skills/                 <-- 201 archived legacy & niche skills (isolated from prompt context)
├── .agents/
│   └── skills/                        <-- Google Antigravity native skill discovery (34 skills, 100% parity)
├── .cursor/
│   ├── rules/                         <-- Cursor auto-trigger rule files (.mdc) (86 active rules, zero mobile collisions)
│   ├── skills/                        <-- Cursor native skill discovery (34 skills, 100% parity)
│   └── agents/                        <-- Cursor agent personas
├── agents/                            <-- 45 specialized subagent definitions
└── commands/                          <-- Slash command compatibility shims
```

### Multi-Harness Resolution:
* **Google Antigravity:** Discovers skills in `.agents/skills/<skill-name>/SKILL.md` (34 skills, 100% parity).
* **Claude Code:** Discovers skills in `skills/<skill-name>/SKILL.md` (34 skills) and commands in `commands/`.
* **Cursor IDE:** Uses `.cursor/rules/<skill-name>.mdc` for context rules and `.cursor/skills/<skill-name>/SKILL.md` (34 skills, 100% parity) for native `@skill` invocations.

---

## 6. Engineering Standards & Quality Gates

1. **Test-Driven Development (TDD):** Minimum 80% coverage on core business logic (unit, integration, and contract tests).
2. **Immutability First:** Never mutate objects in place; always return updated copies.
3. **Defense-in-Depth Security:** Parameterized Drizzle queries, strict Zod boundary validation, dual JWT token verification (Edge + Core), and zero hardcoded secrets.
4. **Git Commit Discipline:** All git commits are reviewed and manually executed by the platform engineer.

---

## 7. Lineage & Upstream Attribution

`WEB-LLM-SKILLS` builds upon and adapts the multi-harness architecture and selective installation protocols pioneered by **Everything Claude Code (ECC)** by Affaan Mustafa (`affaan-m/ECC`). All platform patterns, skills, rules, and subagents have been curated, refactored, and domain-isolated specifically for **Ruygrok Group** software engineering.
