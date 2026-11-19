# Skill Collections Reference & Intake Hub

> **Central Knowledge Base & Living Registry**  
> **Workspace:** `WEB-LLM-SKILLS` (Ruygrok Group Platform Development & Management Skill Collection)  
> **Target Harnesses:** **Google Antigravity**, **Claude Code**, and **Cursor IDE**  
> **Governing Framework:** [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/SKILL_INTAKE_SOP.md)  
> **Operating Strategy:** Selective Cherry-Picking (Lean, High-Signal Core) + 100% Multi-Harness Parity  
> **Git Commit Policy:** Manual User Commits Only (No Auto-Committing)  

---

## 1. Quick Links & Architecture

- **Standard Operating Procedure (SOP):** [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/SKILL_INTAKE_SOP.md)
- **Active Skills Directory:** [skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/skills) (34 curated elite skills)
- **Archived Skills Directory:** [archive/legacy-skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/archive/legacy-skills) (157 preserved legacy skills)
- **Google Antigravity Skills Directory:** [.agents/skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/.agents/skills) (34 skills, 100% parity)
- **Cursor Skills Directory:** [.cursor/skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/.cursor/skills) (34 skills, 100% parity)
- **Cursor Rules Directory:** [.cursor/rules/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/.cursor/rules) (86 active .mdc rules, zero mobile collisions)
- **Active Subagents Directory:** [agents/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/agents) (45 specialized agents)

---

## 2. Master Policy & Operating Principles

All skill harvesting, distillation, and integration follows five foundational rules:

1. **Selective Cherry-Picking (Zero Bloat):** We do not dump entire external repos into `WEB-LLM-SKILLS`. We rigorously inspect incoming collections, discard redundant duplicates or low-value boilerplate, and extract only distinct, high-leverage capabilities.
2. **Platform Stack Alignment:** Every skill must serve or enhance the Ruygrok Group platform infrastructure (React/Next.js, NestJS on Fastify, Rust, Python, Go, WorkOS, AWS Lambda, Neon Postgres, Cloudflare R2, Google Cloud Run, BigQuery). Unsupported legacy stacks are excluded, and native mobile/device skills are routed to `NATIVE-LLM-SKILLS`.
3. **Multi-Harness Parity:** Every distilled skill is authored to run identically across **Google Antigravity**, **Claude Code**, and **Cursor IDE** without dialect drift.
4. **SOP First:** Every new collection folder provided goes through the 5-phase intake process outlined in [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/SKILL_INTAKE_SOP.md).
5. **Manual Commit Gate:** The assistant prepares, verifies, and stages changes, then formats the commit command for the user to review and execute. No automated git commits.

---

## 3. Platform Infrastructure Architecture & Target Technology Stack

The entire skill collection directly anchors the engineering execution of the **Ruygrok Group Platform**:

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

### Stack Breakdown & Mapped Execution:
1. **Frontend Stack:**
   - **Core:** **React with Next.js** + **TypeScript**.
   - **Edge Hosting:** `@opennextjs/cloudflare` on Cloudflare Workers, backed by KV/R2 cache (SSR/ISR for website, client-side SPA for webapp).
2. **Backend Stack:**
   - **Core Transactional API:** **Node.js with NestJS on Fastify** + **TypeScript & Drizzle ORM** on **AWS Lambda** (Function URL endpoints).
   - **Low Latency / High-Frequency Services:** **Rust**
   - **High CPU Computation Services:** **Rust**
   - **Data & Machine Learning:** **Python with FastAPI**, Apache Spark, and dbt
   - **Concurrency & Infrastructure Automation:** **Go** (lightweight goroutines, infrastructure orchestration, cloud pipelines)
3. **Authentication Layer:** **WorkOS Authentication**
   - AuthKit for consumer sign-up/login; Enterprise SSO for business customers.
   - Dual-token verification: edge verification at Cloudflare Workers + core verification in NestJS Fastify guards.
4. **Primary Compute (AWS):**
   - Cloudflare (Edge/WAF/CDN/R2), AWS Lambda (stateless core API), Neon Postgres (Drizzle ORM, pooled, same region 1-2ms latency, row-level `tenant_id` isolation), Cloudflare R2 ($0 egress downloads via presigned URLs).
5. **Secondary Compute (Google Cloud):**
   - Google Cloud Run / Cloud Run Jobs (heavy asynchronous compute, video/image/AI tasks >128 MB RAM, outputting directly to R2).
   - Google BigQuery (serverless SQL data warehouse for high-volume logs, audit trails, usage analytics, keeping Neon Postgres small and fast).

---

## 4. Skill Collections Registry

### A. Core Active Repositories

| Collection Name | Location / URI | Focus Area | Status |
| :--- | :--- | :--- | :---: |
| **WEB-LLM-SKILLS Core** | [WEB-LLM-SKILLS/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS) | Polyglot engineering, TDD, security review, multi-agent swarms, DB migration. | **Active Core** |
| **Caveman Code** | [caveman-main/](file:///Users/alexanderruygrok/Desktop/caveman-main) | Extreme token compression, prompt efficiency, surgical patching, lean build. | **Completed (6 Tier-1 Skills Ingested)** |
| **Agent Skills** (Addy Osmani) | [agent-skills-main/](file:///Users/alexanderruygrok/Desktop/agent-skills-main) | Full lifecycle engineering from spec to ship: constraints, doubt, SDD, code simplification, source-driven. | **Completed (8 Tier-1 Skills Ingested)** |
| **Andrej Karpathy Guidelines** | [andrej-karpathy-skills-main/](file:///Users/alexanderruygrok/Desktop/andrej-karpathy-skills-main) | Behavioral coding guardrails, defect prevention, simplicity first, surgical changes, goal-driven execution. | **Completed (1 Tier-1 Skill + Ref Distilled)** |
| **Anthropic Official Skills** | [skills-main/](file:///Users/alexanderruygrok/Desktop/skills-main) | Production Office Document processing (Word, Excel, PowerPoint, PDF), MCP server engineering & evals, skill authoring, visual theming, collaborative spec coauthoring, internal comms, Claude API (Go, TS, Python). | **Completed (11 Tier-1 + 2 Tier-2 Skills Ingested)** |
| **Superpowers** (Jesse Vincent) | [superpowers-main/](file:///Users/alexanderruygrok/Desktop/superpowers-main) | Autonomous agent execution lifecycle, subagent-driven development, on-disk progress ledgering, git worktrees, systematic debugging, review reception, visual companion. | **Completed (9 Tier-1 + 3 Tier-2 Skills Ingested)** |
| **unslop** (Damir Sokolovsky) | [unslop-main/](file:///Users/alexanderruygrok/Desktop/unslop-main) | Surgical anti-slop UI remediation, 9-pass redline protocol, 4px spacing scale, neutral ramps, RTL isolation, and path traversal security. | **Completed (1 Tier-1 Skill + Suite Ingested)** |
| **taste-skill** (Leonxlnx) | [taste-skill-main/](file:///Users/alexanderruygrok/Desktop/taste-skill-main) | High-end frontend website engineering, 1440x900 viewport math, trade palettes, copy-lint, headless Chrome gate. | **Completed (1 Tier-1 Skill + Suite Ingested)** |
| **AI Design Skills** (elayadesign) | [ai-design-skills-main/](file:///Users/alexanderruygrok/Desktop/ai-design-skills-main) | High-converting landing page architecture, conversion copywriting, token snapping, Figma MCP canvas design. | **Completed (2 Tier-1 Skills Ingested)** |
| **Frontend Extra Skills** | [Frontend-Extra-Skills/](file:///Users/alexanderruygrok/Desktop/Frontend-Extra-Skills) | 4-tier responsive breakpoints, proactive build-time website SEO & Next.js metadata, frontend architecture & 5 Data Contract states. | **Completed (3 Tier-1 Skills Ingested)** |

### B. External Watchlist & Future Candidates

| Collection / Source | Focus / Value Proposition | Priority | Intake Status |
| :--- | :--- | :---: | :---: |
| **Cursor Community Directory** | Framework-specific prompt engineering (React 19, Tailwind v4, Bun, Next.js). | Medium | In Watchlist |
| **Agentic Coding Harnesses (OpenCode/Cline)** | Terminal self-correction, git workflow automation, error interception. | Medium | In Watchlist |
| **Bespoke Hacker News / X Gems** | Cutting-edge LLM prompting techniques and reasoning patterns. | Continuous | Ongoing Intake |

---

## 5. Collection Intake Audits & Implementation Logs

### Collection Intake: `caveman-main` (Candidate #1)
- **Source Path:** [caveman-main/](file:///Users/alexanderruygrok/Desktop/caveman-main)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Token & Cost Compression, High-Efficiency Coding Agent Workflow
- **Total Audited Items:** 22 skills, 3 subagents, 10 commands

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`surgical-patch`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule | `skills/surgical-patch/SKILL.md`<br>`.cursor/rules/surgical-patch.mdc` |
| **`investigate-first`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule | `skills/investigate-first/SKILL.md`<br>`.cursor/rules/investigate-first.mdc` |
| **`verify-and-stop`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule | `skills/verify-and-stop/SKILL.md`<br>`.cursor/rules/verify-and-stop.mdc` |
| **`token-compression`** (`caveman`) | Skill | **Tier 1** | Ported as canonical skill + Cursor rule | `skills/token-compression/SKILL.md`<br>`.cursor/rules/token-compression.mdc` |
| **`safe-refactor`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule | `skills/safe-refactor/SKILL.md`<br>`.cursor/rules/safe-refactor.mdc` |
| **`lean-build`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule | `skills/lean-build/SKILL.md`<br>`.cursor/rules/lean-build.mdc` |
| `caveman-commit` | Skill | **Tier 2** | Terse Conventional Commits guidance | Referenced in `rules/common/git-workflow.md` |
| `cavecrew` (`builder`, `investigator`, `reviewer`) | Agents | **Tier 3** | Discarded as redundant with ECC agents | None (covered by 45 core agents) |
| `caveman-discover`, `manage`, `optimize`, `setup`, `evidence-review` | Skills | **Tier 4** | Discarded (Proprietary Caveman SaaS/proxy tools) | None (Out of scope) |
| `ultracave` & `megacave` | Skills | **Tier 4** | Folded into `token-compression` documentation | Documented in `skills/token-compression/SKILL.md` |

### Collection Intake: `agent-skills-main` (Candidate #2)
- **Source Path:** [agent-skills-main/](file:///Users/alexanderruygrok/Desktop/agent-skills-main)
- **Author:** Addy Osmani (`addyosmani/agent-skills`, v0.6.16)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Production-Grade Engineering Lifecycle (Spec to Ship, Quality Contracts, Adversarial Verification)
- **Total Audited Items:** 25 skills, 4 subagents, 9 commands, 11 hooks & scripts

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`constraint-driven-development`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + floor guard & quality gate | `skills/constraint-driven-development/SKILL.md`<br>`.cursor/rules/constraint-driven-development.mdc`<br>`.cursor/skills/constraint-driven-development/SKILL.md` |
| **`doubt-driven-development`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill | `skills/doubt-driven-development/SKILL.md`<br>`.cursor/rules/doubt-driven-development.mdc`<br>`.cursor/skills/doubt-driven-development/SKILL.md` |
| **`code-simplification`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill | `skills/code-simplification/SKILL.md`<br>`.cursor/rules/code-simplification.mdc`<br>`.cursor/skills/code-simplification/SKILL.md` |
| **`source-driven-development`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill | `skills/source-driven-development/SKILL.md`<br>`.cursor/rules/source-driven-development.mdc`<br>`.cursor/skills/source-driven-development/SKILL.md` |
| **`interview-me`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill | `skills/interview-me/SKILL.md`<br>`.cursor/rules/interview-me.mdc`<br>`.cursor/skills/interview-me/SKILL.md` |
| **`spec-driven-development`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill | `skills/spec-driven-development/SKILL.md`<br>`.cursor/rules/spec-driven-development.mdc`<br>`.cursor/skills/spec-driven-development/SKILL.md` |
| **`deprecation-and-migration`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill | `skills/deprecation-and-migration/SKILL.md`<br>`.cursor/rules/deprecation-and-migration.mdc`<br>`.cursor/skills/deprecation-and-migration/SKILL.md` |
| **`idea-refine`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + ideation frameworks | `skills/idea-refine/SKILL.md`<br>`.cursor/rules/idea-refine.mdc`<br>`.cursor/skills/idea-refine/SKILL.md` |
| `api-and-interface-design` | Skill | **Tier 3** | Discarded as redundant with existing `api-design` and `contract-first` | None |
| `browser-testing-with-devtools` | Skill | **Tier 3** | Discarded as redundant with existing `browser-qa` and DevTools plugin | None |
| `ci-cd-and-automation` | Skill | **Tier 3** | Discarded as redundant with existing `deployment-patterns` and `delivery-gate` | None |
| `code-review-and-quality` | Skill | **Tier 3** | Discarded as redundant with `code-reviewer` agent and `coding-standards` | None |
| `context-engineering` | Skill | **Tier 3** | Discarded as redundant with `strategic-compact` and `context-budget` | None |
| `debugging-and-error-recovery` | Skill | **Tier 3** | Discarded as redundant with `investigate-first` and `agent-introspection-debugging` | None |
| `documentation-and-adrs` | Skill | **Tier 3** | Discarded as redundant with `architecture-decision-records` | None |
| `frontend-ui-engineering` | Skill | **Tier 3** | Discarded as redundant with `frontend-patterns` and `frontend-design-direction` | None |
| `git-workflow-and-versioning` | Skill | **Tier 3** | Discarded as redundant with `git-workflow` and `github-ops` | None |
| `incremental-implementation` | Skill | **Tier 3** | Discarded as redundant with `lean-build` and `surgical-patch` | None |
| `observability-and-instrumentation` | Skill | **Tier 3** | Discarded as redundant with `observability-readiness.js` and `canary-watch` | None |
| `performance-optimization` | Skill | **Tier 3** | Discarded as redundant with `react-performance` and `latency-critical-systems` | None |
| `planning-and-task-breakdown` | Skill | **Tier 3** | Discarded as redundant with `planner` agent and `plan-orchestrate` | None |
| `security-and-hardening` | Skill | **Tier 3** | Discarded as redundant with `security-reviewer` agent and `security-review` | None |
| `shipping-and-launch` | Skill | **Tier 3** | Discarded as redundant with `delivery-gate` and `production-audit` | None |
| `test-driven-development` | Skill | **Tier 3** | Discarded as redundant with `tdd-guide` agent and `tdd-workflow` | None |
| `using-agent-skills` | Skill | **Tier 4** | Discarded (Proprietary meta-skill superseded by `agent-sort` and `skill-scout`) | None |
| `code-reviewer`, `security-auditor`, `test-engineer`, `web-performance-auditor` | Agents | **Tier 3** | Discarded (100% covered by 45 core agents) | None |
| `build`, `code-simplify`, `constraints`, `planning`, `review`, `ship`, `spec`, `test`, `webperf` | Commands | **Tier 4** | Discarded (External Claude plugin TOML commands; canonical surface is `skills/`) | None |
| `simplify-ignore.sh` / `SIMPLIFY-IGNORE.md` | Hooks | **Tier 2** | Integrated as documented block protection pattern in `skills/code-simplification/` | Documented in `skills/code-simplification/SKILL.md` |
| `sdd-cache-pre.sh`, `sdd-cache-post.sh` | Hooks | **Tier 2** | Integrated as documented HTTP revalidation pattern in `skills/source-driven-development/` | Documented in `skills/source-driven-development/SKILL.md` |

### Collection Intake: `andrej-karpathy-skills-main` (Candidate #3)
- **Source Path:** [andrej-karpathy-skills-main/](file:///Users/alexanderruygrok/Desktop/andrej-karpathy-skills-main)
- **Author:** Forrest Chang (`forrestchang/andrej-karpathy-skills`, v1.0.0, derived from Andrej Karpathy's observations)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Behavioral Coding Guidelines, Defect Prevention, Epistemological Guardrails, Simplicity First
- **Total Audited Items:** 1 skill, 1 Cursor rule, 1 Claude instruction, 1 Cursor guide, 1 comprehensive Examples walkthrough (9 case studies), 2 plugin manifests, 2 Readme files

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`karpathy-guidelines`** | Skill | **Tier 1** | Standardized into canonical skill + Cursor rule + Cursor native skill with 100% multi-harness parity | `skills/karpathy-guidelines/SKILL.md`<br>`.cursor/rules/karpathy-guidelines.mdc`<br>`.cursor/skills/karpathy-guidelines/SKILL.md` |
| **`EXAMPLES.md`** | Reference Guide | **Tier 2** | Sanitized raw emojis to ASCII markers (`[PASS]`, `[FAIL]`) and ported as deep 9-case reference asset | `skills/karpathy-guidelines/references/examples.md` |
| **`rules/common/coding-style.md`** | Core Rule | **Tier 2** | Ingested "Senior Engineer Simplicity Test" and "Orthogonal Edit Immunity" (diff traceability) | `rules/common/coding-style.md` |
| **`rules/common/development-workflow.md`** | Core Rule | **Tier 2** | Ingested "Goal-Driven Execution Protocols" (`[Step] -> verify: [check]`) and test-first defect reproduction | `rules/common/development-workflow.md` |
| **`AGENTS.md`** | Master Spec | **Tier 2** | Added proactive routing entry for `karpathy-guidelines` under Agent Orchestration | `AGENTS.md` |
| **VIP-11, VIP-12, VIP-13** | Technique Backlog | **Tier 1** | Extracted and added to Section 5 VIP Backlog | `SKILL_COLLECTIONS_REFERENCE.md` |
| `.claude-plugin/plugin.json`, `marketplace.json` | Manifests | **Tier 4** | Discarded (Upstream standalone marketplace wrapper; superseded by repo core) | None |
| `README.zh.md`, `CURSOR.md`, `CLAUDE.md` | Standalone Docs | **Tier 4** | Discarded (Redundant with repository root docs and multi-harness sync layers) | None |

### Collection Intake: `skills-main` (Candidate #4)
- **Source Path:** [skills-main/](file:///Users/alexanderruygrok/Desktop/skills-main)
- **Author:** Anthropic (`anthropics/skills`, Keith Lazuka et al.)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Production Office Document Processing (Word, Excel, PowerPoint, PDF), MCP Server Engineering & Evals, Skill Authoring & Trigger Optimization, Visual Theming, Collaborative Spec Coauthoring, Internal Communications
- **Total Audited Items:** 19 skills, 1 plugin manifest, 1 template, 1 spec

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`docx`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + OOXML schema validation suite | `skills/docx/SKILL.md`<br>`.cursor/rules/docx.mdc`<br>`.cursor/skills/docx/SKILL.md` |
| **`xlsx`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + formula recalculation suite (`recalc.py`) | `skills/xlsx/SKILL.md`<br>`.cursor/rules/xlsx.mdc`<br>`.cursor/skills/xlsx/SKILL.md` |
| **`pptx`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + slide manipulation & layout suite | `skills/pptx/SKILL.md`<br>`.cursor/rules/pptx.mdc`<br>`.cursor/skills/pptx/SKILL.md` |
| **`pdf`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + field coordinate extraction & form filling | `skills/pdf/SKILL.md`<br>`.cursor/rules/pdf.mdc`<br>`.cursor/skills/pdf/SKILL.md` |
| **`mcp-builder`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + FastMCP & TS SDK patterns + evaluation harness | `skills/mcp-builder/SKILL.md`<br>`.cursor/rules/mcp-builder.mdc`<br>`.cursor/skills/mcp-builder/SKILL.md` |
| **`skill-creator`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + eval runner (`run_eval.py`) + trigger description optimizer | `skills/skill-creator/SKILL.md`<br>`.cursor/rules/skill-creator.mdc`<br>`.cursor/skills/skill-creator/SKILL.md` |
| **`theme-factory`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + 10 visual identities & color palettes | `skills/theme-factory/SKILL.md`<br>`.cursor/rules/theme-factory.mdc`<br>`.cursor/skills/theme-factory/SKILL.md` |
| **`doc-coauthoring`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + Subagent Reader Testing protocol | `skills/doc-coauthoring/SKILL.md`<br>`.cursor/rules/doc-coauthoring.mdc`<br>`.cursor/skills/doc-coauthoring/SKILL.md` |
| **`internal-comms`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + 3P reports, incident updates & newsletters | `skills/internal-comms/SKILL.md`<br>`.cursor/rules/internal-comms.mdc`<br>`.cursor/skills/internal-comms/SKILL.md` |
| **`claude-api`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (Go, TypeScript, Python, cURL, Java, C#, PHP, Ruby, migration & prompt-audit guides) | `skills/claude-api/SKILL.md`<br>`.cursor/rules/claude-api.mdc`<br>`.cursor/skills/claude-api/SKILL.md` |
| **`frontend-design`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill; anti-AI-slop guidance also synthesized into `frontend-design-direction` | `skills/frontend-design/SKILL.md`<br>`.cursor/rules/frontend-design.mdc`<br>`.cursor/skills/frontend-design/SKILL.md` |
| **`discernment-nudge`** | Skill | **Tier 2** | Ported as lightweight cognitive skill + Cursor rule & native skill + VIP-17 reflection closer | `skills/discernment-nudge/SKILL.md`<br>`.cursor/rules/discernment-nudge.mdc`<br>`.cursor/skills/discernment-nudge/SKILL.md` |
| **`webapp-testing`** | Skill | **Tier 2** | Extracted `with_server.py` multi-server process supervisor into `browser-qa`; discarded redundant Playwright basics | `skills/browser-qa/scripts/with_server.py`<br>`skills/browser-qa/SKILL.md` |
| `canvas-design` | Skill | **Tier 4** | Excluded (5.5MB of 81 TTF font files; asset bloat) | None |
| `web-artifacts-builder` | Skill | **Tier 4** | Discarded (Claude.ai-specific Parcel bundler with binary tarball; superseded by Vite / Generative UI) | None |
| `algorithmic-art` | Skill | **Tier 4** | Discarded (p5.js generative art; non-vital to platform development) | None |
| `slack-gif-creator` | Skill | **Tier 4** | Discarded (Niche Slack GIF animator) | None |
| `academy-guide` | Skill | **Tier 4** | Discarded (Anthropic Claude Academy promotional guide) | None |
| `brand-guidelines` | Skill | **Tier 4** | Discarded (Anthropic corporate branding; conflicts with platform design system) | None |
| `.claude-plugin/marketplace.json` | Manifest | **Tier 4** | Discarded (External marketplace wrapper; canonical surface is `skills/`) | None |

### Collection Intake: `superpowers-main` (Candidate #5)
- **Source Path:** [superpowers-main/](file:///Users/alexanderruygrok/Desktop/superpowers-main)
- **Author:** Jesse Vincent (`obra/superpowers`, v3.x, Prime Radiant)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Autonomous Agent Execution Lifecycle, Subagent-Driven Development, Context Compaction Resilience, Review Reception & Calibration, Git Worktree Workspace Isolation, Plan Right-Sizing, Visual Companion
- **Total Audited Items:** 15 skills, 3 subagent prompt templates, 6 helper scripts, 16 reference guides, 11 test suites

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`brainstorming`** | Skill + Server | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + Visual Companion HTTP/WebSocket server (`server.cjs`, `start-server.sh`, `helper.js`) for terminal-based visual exploration | `skills/brainstorming/SKILL.md`<br>`.cursor/rules/brainstorming.mdc`<br>`.cursor/skills/brainstorming/SKILL.md`<br>`skills/brainstorming/scripts/*` |
| **`receiving-code-review`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill. Eliminates performative praise ("You're totally right!"), enforces technical verification before edits, YAGNI check on reviewer comments, and pushback protocols | `skills/receiving-code-review/SKILL.md`<br>`.cursor/rules/receiving-code-review.mdc`<br>`.cursor/skills/receiving-code-review/SKILL.md` |
| **`writing-plans`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill. Standardizes contract-bound, bite-sized implementation plans with task right-sizing, step granularity (Test -> Verify Red -> Code -> Verify Green -> Commit), Global Constraints, and 5 Review Focus failure modes | `skills/writing-plans/SKILL.md`<br>`.cursor/rules/writing-plans.mdc`<br>`.cursor/skills/writing-plans/SKILL.md` |
| **`subagent-driven-development`** | Skill + Prompts | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + prompt templates (`implementer-prompt.md`, `task-reviewer-prompt.md`, `re-review-prompt.md`) + references. Features on-disk progress ledgering (`progress.md`), fresh subagents per task, task review packages, fix loops, and "Rulings, not stalls" | `skills/subagent-driven-development/SKILL.md`<br>`.cursor/rules/subagent-driven-development.mdc`<br>`.cursor/skills/subagent-driven-development/SKILL.md`<br>`skills/subagent-driven-development/*` |
| **`executing-plans`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill. Inline/single-agent execution counterpart to SDD: executes tasks sequentially in current session with on-disk progress tracking, TDD verification per step, and final branch review | `skills/executing-plans/SKILL.md`<br>`.cursor/rules/executing-plans.mdc`<br>`.cursor/skills/executing-plans/SKILL.md` |
| **`finishing-a-development-branch`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill. Interactive integration gate: verifies green test suite, detects repo vs worktree vs detached HEAD, determines base branch, presents concise options (merge locally, push & PR, keep as-is), and cleans up workspace | `skills/finishing-a-development-branch/SKILL.md`<br>`.cursor/rules/finishing-a-development-branch.mdc`<br>`.cursor/skills/finishing-a-development-branch/SKILL.md` |
| **`using-git-worktrees`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill. Standardizes workspace isolation across harnesses: submodule detection guard, native tool preference, project-local directory safety, stack setup (Node, Rust, Python, Go), and baseline checks | `skills/using-git-worktrees/SKILL.md`<br>`.cursor/rules/using-git-worktrees.mdc`<br>`.cursor/skills/using-git-worktrees/SKILL.md` |
| **`dispatching-parallel-agents`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill. Decomposes 2+ independent failures or subsystems into concurrent subagent dispatches with isolated context, zero session-history inheritance, and integration conflict verification | `skills/dispatching-parallel-agents/SKILL.md`<br>`.cursor/rules/dispatching-parallel-agents.mdc`<br>`.cursor/skills/dispatching-parallel-agents/SKILL.md` |
| **`systematic-debugging`** | Skill + Tools | **Tier 1** | Ported as canonical skill + Cursor rule & native skill + supporting assets: `condition-based-waiting.md` & example (flaky async test elimination), `defense-in-depth.md` (multi-boundary remediation), `root-cause-tracing.md`, and `find-polluter.sh` | `skills/systematic-debugging/SKILL.md`<br>`.cursor/rules/systematic-debugging.mdc`<br>`.cursor/skills/systematic-debugging/SKILL.md`<br>`skills/systematic-debugging/*` |
| **`writing-skills`** | Skill + Refs | **Tier 2** | Ingested "TDD for Process Documentation" (Red: baseline failure, Green: minimal rule, Refactor: close loopholes) and behavioral loophole bulletproofing into Anthropic `skill-creator` | `skills/skill-creator/references/bulletproofing.md`<br>`skills/skill-creator/references/persuasion-principles.md`<br>`skills/skill-creator/SKILL.md` |
| **`verification-before-completion`** | Skill | **Tier 2** | Ingested the "Common Failures" matrix and "Rationalization Prevention" table into existing `verify-and-stop` | `skills/verify-and-stop/SKILL.md` |
| **`requesting-code-review`** | Skill + Prompt | **Tier 2** | Ingested "The spec is a vision document" (silence is not permission to break) and "Declined to judge" accountability into `agents/code-reviewer.md` and `rules/common/development-workflow.md` | `agents/code-reviewer.md`<br>`rules/common/development-workflow.md` |
| `test-driven-development` | Skill + Guide | **Tier 3** | Redundant with `tdd-workflow` & `tdd-guide`. Ingested `writing-good-tests.md` into `skills/tdd-workflow/references/` and dismissed duplicate core | `skills/tdd-workflow/references/writing-good-tests.md` |
| `using-superpowers` | Skill | **Tier 4** | Excluded. Harness meta-bootstrap wrapper superseded by `AGENTS.md` and native configs | None |
| `diagnosing-superpowers` | Skill | **Tier 4** | Excluded. Proprietary bug reporting tool for upstream Superpowers repository; superseded by `agent-introspection-debugging` | None |

### Collection Intake: `unslop-main` (Candidate #6)
- **Source Path:** [unslop-main/](file:///Users/alexanderruygrok/Desktop/unslop-main)
- **Author:** Damir Sokolovsky (`@heydamir`, CC BY 4.0, [heydamir.design/unslop](https://heydamir.design/unslop))
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Surgical Anti-Slop UI Remediation, 9-Pass Redline Sequence, Spacing Scales, Neutral Ramps, RTL BDI Isolation, Path Traversal Security
- **Total Audited Items:** 1 skill, 6 reference guides, 3 utility scripts, 3 test suites, 3 demo HTML pages, 5 WebP reference assets, 2 marketplace manifests

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`unslop`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (Unicode sanitized, CC BY 4.0 credited, aligned to Ruygrok Group React/Next.js/Cloudflare stack) | `skills/unslop/SKILL.md`<br>`.cursor/rules/unslop.mdc`<br>`.cursor/skills/unslop/SKILL.md` |
| **`references/`** (`signs.md`, `tokens.md`, `visuals.md`, `rtl.md`, `effects.md`, `refs.md`) | Reference Suite | **Tier 1** | Ported complete reference library (AI-slop tells catalog, 4px spacing, Graphite/Warm/Ink neutral ramps, product hero visuals, Arabic/Hebrew RTL `<bdi>` isolation, canvas glyph matrix algorithms, case study analyses) | `skills/unslop/references/*`<br>`.cursor/skills/unslop/references/*` |
| **`scripts/`** (`story-path.mjs`, `snapshot.mjs`, `story.mjs`) | Utility Scripts | **Tier 1** | Ported script automation suite (directory traversal boundary defense, live page/DOM snapshotting, and story video/preview generator) | `skills/unslop/scripts/*` |
| **`test/story-path.test.mjs`** | Test Suite | **Tier 1** | Ported standalone unit test suite verifying symlink and path traversal protection with native `node:test` (100% pass) | `tests/skills/unslop-story-path.test.mjs` |
| **`rules/common/coding-style.md`** | Core Rule | **Tier 2** | Ingested Anti-Slop Frontend & Interface Design Standards (4px scale, quiet chrome, one bright element law, line icon discipline, RTL logical properties, tabular figures) | `rules/common/coding-style.md` |
| **`AGENTS.md`** | Master Spec | **Tier 2** | Added proactive routing entry for `unslop` under Agent Orchestration | `AGENTS.md` |
| **`README.md`** | Architecture Spec | **Tier 2** | Documented `unslop` under Provenance and Platform Frontend Engineering capabilities | `README.md` |
| **VIP-25 to VIP-28** | Technique Backlog | **Tier 1** | Extracted and added to Section 6 VIP Backlog | `SKILL_COLLECTIONS_REFERENCE.md` |
| `examples/` (`hero.html`, `dashboard.html`, `store.html`) | Demo HTML | **Tier 3** | Excluded (standalone demo mockups; core principles captured in reference markdown) | None |
| `examples/assets/blob.webp` & `refs/*.webp` | Binary Images | **Tier 3** | Excluded (binary asset bloat; visual principles fully documented in text) | None |
| `.claude-plugin/` (`plugin.json`, `marketplace.json`) | Manifests | **Tier 4** | Discarded (standalone marketplace wrapper; canonical surface is `skills/`) | None |
| `agents/openai.yaml` | Agent Config | **Tier 4** | Discarded (ChatGPT web UI schema; superseded by native harness configs) | None |
| `CITATION.cff`, `LICENSE` | Repo Meta | **Tier 4** | Discarded file; CC BY 4.0 attribution preserved in `SKILL.md` frontmatter and docs | `skills/unslop/SKILL.md` |

### Collection Intake: `taste-skill-main` (Candidate #7)
- **Source Path:** [taste-skill-main/](file:///Users/alexanderruygrok/Desktop/taste-skill-main)
- **Author:** Leonxlnx (`Leonxlnx/taste-skill`, v2.5.1)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** High-End Frontend Web Architecture, 1440x900 Viewport Geometry, Trade Planning Archetypes, Headless Chrome CDP Verification Loop, Anti-Slop Copy Linting, Build Finish Gate
- **Total Audited Items:** 1 skill, 22 reference specifications, 2 token databases, 10 scripts, 11 layout templates, complete UI/diagram/motion/shader asset suites, 3 test suites, 3 manifests

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`design-taste-frontend`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (Unicode sanitized, ASCII badges, collision immunity from `skills/taste/`, mapped to Ruygrok Group Next.js / React 19 / Cloudflare stack) | `skills/design-taste-frontend/SKILL.md`<br>`.cursor/rules/design-taste-frontend.mdc`<br>`.cursor/skills/design-taste-frontend/SKILL.md` |
| **`references/`** (22 Markdown Guides) | Reference Suite | **Tier 1** | Ported complete 22-guide specification suite (viewport geometry, trade planning, copy registers/tells/moves, cards, diagrams, photography, brand icons, effects budget, scenes, finish gate, performance) | `skills/design-taste-frontend/references/*`<br>`.cursor/skills/design-taste-frontend/references/*` |
| **`library/`** (`palettes.json`, `type.json`) | Token Data | **Tier 1** | Ported static trade color palettes and Google Fonts pairing databases (68KB JSON) | `skills/design-taste-frontend/library/*` |
| **`scripts/`** (10 Node 22+ Utilities) | Tool Engine | **Tier 1** | Ported zero-dependency script engine (`start.mjs`, `consistency.mjs`, `gate.mjs`, `copy-lint.mjs`, `perf.mjs`, `shoot.mjs`, `photos.mjs`, `icons.mjs`, `effects.mjs`, `moments.mjs`) | `skills/design-taste-frontend/scripts/*` |
| **`assets/` Runtime Core** | Component Kit | **Tier 1** | Ported pure code templates (`starter.html`, `system.css`, `system.js`), layout engine (`deal.mjs`, `check.mjs`, 11 `hero-*.html`), UI fragments, diagrams, motion, effects, photos/icons metadata indexes; pruned all 30MB+ binary media bloat (`photos/img`, `layout/img`, `objects`, `icons/demo`, `scenes`, `moments`) | `skills/design-taste-frontend/assets/*` |
| **`tests/text-encoding.mjs`** | Test Suite | **Tier 1** | Ported UTF-8 encoding and mojibake integrity test | `tests/skills/design-taste-frontend-encoding.test.js` |
| **`rules/common/coding-style.md`** | Core Rule | **Tier 2** | Ingested Production Website Layout & Viewport Geometry Standards (1440x900 screen math, equal edges, trade effect budget, quiet micro-interactions, no photo captions) | `rules/common/coding-style.md` |
| **`AGENTS.md`** | Master Spec | **Tier 2** | Added proactive routing entry for `design-taste-frontend` under Agent Orchestration | `AGENTS.md` |
| **`README.md`** | Architecture Spec | **Tier 2** | Documented `design-taste-frontend` under Provenance and Platform Frontend Engineering capabilities | `README.md` |
| **VIP-29 to VIP-32** | Technique Backlog | **Tier 1** | Extracted and added to Section 6 VIP Backlog | `SKILL_COLLECTIONS_REFERENCE.md` |
| Upstream Media Bloat (`photos/img`, `layout/img`, `objects`, `icons/demo`, `scenes`, `moments`) | Binary Media | **Tier 4** | Excluded / Pruned (~33MB binary media bloat stripped from assets) | None |
| Root `assets/` (Sponsor logos, wordmarks, app screenshots) | Binary Assets | **Tier 4** | Excluded (sponsor logos, desktop app screenshots, wordmarks) | None |
| Root `.claude-plugin/`, `.agents/plugins/`, `.codex-plugin/` | Manifests | **Tier 4** | Discarded (standalone marketplace wrappers; canonical surface is `skills/`) | None |
| Root `install.sh` | Shell Script | **Tier 4** | Discarded (standalone symlink installer for local directories) | None |
| Root `.github/` (`FUNDING.yml`, `check-skills.yml`) | CI Config | **Tier 4** | Discarded (upstream repo CI) | None |
| Root `examples/` (`night-dates.webp`, etc.) | Binary Images | **Tier 4** | Excluded (sample screenshots; patterns captured in references) | None |
| `tests/frontmatter.mjs` & `tests/kit-clean.mjs` | External CI Tests | **Tier 4** | Discarded (uninstalled npm dependencies & 20-min CI run; covered by repo CI) | None |

### Collection Intake: `ai-design-skills-main` (Candidate #8)
- **Source Path:** [ai-design-skills-main/](file:///Users/alexanderruygrok/Desktop/ai-design-skills-main)
- **Author:** elayadesign ([github.com/elayadesign/ai-design-skills](https://github.com/elayadesign/ai-design-skills), MIT License)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** High-Converting Marketing Landing Page Architecture, Conversion Copywriting, Token Snapping, Figma MCP Canvas & Design System Protocol
- **Total Audited Items:** 2 skills, 1 script, 1 test suite, 1 promotional asset, 1 workflow, 1 license, 1 readme

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`landing-page-design`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (Unicode sanitized, `[BAD]`/`[GOOD]` badges, negative triggers for backend/database/auth, aligned to Next.js/React Cloudflare edge stack) | `skills/landing-page-design/SKILL.md`<br>`.cursor/rules/landing-page-design.mdc`<br>`.cursor/skills/landing-page-design/SKILL.md` |
| **`figma-designer`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (Figma MCP design system protocol: 2-layer token architecture, living Foundations frame, auto-layout, 25-state button matrices) | `skills/figma-designer/SKILL.md`<br>`.cursor/rules/figma-designer.mdc`<br>`.cursor/skills/figma-designer/SKILL.md` |
| **`VIP-33 & VIP-34`** | Techniques | **Tier 1** | Extracted and added to Section 6 VIP Backlog | `SKILL_COLLECTIONS_REFERENCE.md` |
| **`rules/common/coding-style.md`** | Core Rule | **Tier 2** | Ingested Landing Page Conversion & Copywriting Discipline + Figma Design System Hygiene into repo frontend rules | `rules/common/coding-style.md` |
| **`AGENTS.md`** | Master Spec | **Tier 2** | Added proactive routing entries for `landing-page-design` and `figma-designer` under Agent Orchestration | `AGENTS.md` |
| **`README.md`** | Architecture Spec | **Tier 2** | Documented `landing-page-design` and `figma-designer` under Provenance and Platform Frontend Engineering capabilities | `README.md` |
| `scripts/validate_skills.py` | Python Script | **Tier 4** | Discarded (requires uninstalled `PyYAML`; superseded by zero-dependency `scripts/ci/validate-skills.js`) | None |
| `tests/test_validate_skills.py` | Python Test | **Tier 4** | Discarded (unit test for discarded Python script) | None |
| `assets/slopscan-banner.png` | Binary Image | **Tier 4** | Discarded (promotional 3rd-party commercial advertising banner) | None |
| `.github/workflows/validate-skills.yml` | CI Config | **Tier 4** | Discarded (upstream repo CI) | None |
| `README.md`, `LICENSE` | Repo Meta | **Tier 4** | Discarded file; MIT attribution preserved in `SKILL.md` frontmatter and docs | `skills/landing-page-design/SKILL.md` |

### Collection Intake: `Frontend-Extra-Skills` (Candidate #9)
- **Source Path:** [Frontend-Extra-Skills/](file:///Users/alexanderruygrok/Desktop/Frontend-Extra-Skills)
- **Evaluation Status:** **Completed & Implemented** (2026-11-16)
- **Primary Domain:** Responsive Breakpoint Geometry, Proactive Build-Time Website SEO & Next.js Metadata, Core Frontend Architecture & UI/UX Presentation Standards
- **Total Audited Items:** 3 skills, 4-tier breakpoint geometry, Next.js App Router metadata patterns, 5 Data Contract states, zero-localStorage private auth caching
- **Excluded Items:** Film-grain SVG gradient noise excluded per user instruction

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Implemented Path |
| :--- | :---: | :---: | :--- | :--- |
| **`responsivedesignsystem`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (`responsive-design-system`). Enforces 4-tier breakpoint geometry (Mobile `<=768px`, Tablet `768-1024px`, Laptop `1024-1920px`, Desktop `>1920px`), mobile-first CSS/Tailwind, container queries, mobile touch ergonomics (44x44px min touch targets, iOS 16px input zoom prevention), and fluid clamp scaling. | `skills/responsive-design-system/SKILL.md`<br>`.cursor/rules/responsive-design-system.mdc`<br>`.cursor/skills/responsive-design-system/SKILL.md` |
| **`websiteseosystem`** | Skill | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (`website-seo-system`). Proactive build-time SEO standard grounded in Next.js 15+ App Router (`generateMetadata`, `app/sitemap.ts`, `app/robots.ts`, `<Image priority>` on hero/LCP, server JSON-LD injection), edge cache headers, and tracking preservation with direct `gtag.js` without GTM. | `skills/website-seo-system/SKILL.md`<br>`.cursor/rules/website-seo-system.mdc`<br>`.cursor/skills/website-seo-system/SKILL.md` |
| **Root `SKILL.md`** | Architecture Spec | **Tier 1** | Ported as canonical skill + Cursor rule & native skill (`frontend-architecture`). Governs the Next.js (Websites) vs Vite React (Webapps) split, Critical First Paint & prefetching (Option A/B), Zero-Value number input interaction cycle, optimistic UI modal retry loop, 4 Pillars of Frontend Architecture, 5 Data Contract states, and the Zero-LocalStorage Law for private auth data. | `skills/frontend-architecture/SKILL.md`<br>`.cursor/rules/frontend-architecture.mdc`<br>`.cursor/skills/frontend-architecture/SKILL.md` |
| **`VIP-35 to VIP-38`** | Techniques | **Tier 1** | Extracted and added to Section 6 VIP Backlog | `SKILL_COLLECTIONS_REFERENCE.md` |
| **`rules/common/coding-style.md`** | Core Rule | **Tier 2** | Ingested 4-tier responsive breakpoints, mobile ergonomics, Zero-Value input cycle, 5 Data Contract states, and Zero-LocalStorage law | `rules/common/coding-style.md` |
| **`rules/common/development-workflow.md`** | Core Rule | **Tier 2** | Ingested Build-Time Website SEO Invariants (crawlable links, LCP priority, no soft-404, direct gtag.js preservation) | `rules/common/development-workflow.md` |
| **`AGENTS.md`** | Master Spec | **Tier 2** | Added proactive routing entries for `responsive-design-system`, `website-seo-system`, and `frontend-architecture` under Agent Orchestration | `AGENTS.md` |
| **`README.md`** | Architecture Spec | **Tier 2** | Documented `Frontend-Extra-Skills` intake under Provenance and Platform Frontend Engineering capabilities | `README.md` |
| Film-grain SVG gradient noise | Visual Effect | **Tier 4** | Excluded per user design instruction | None |

---

## 6. Valuable Implementation Points & Insights Backlog

Use this table as your scratchpad and backlog for high-value techniques, prompt rules, or tool patterns to integrate:

| ID | Technique / Point | Source / Inspiration | Architectural Value | Target Action | Status |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **VIP-01** | **Verb Gating & Diff Density** | `caveman-main` | Cuts conversational filler; returns direct, actionable diffs and exact terminal commands. | Adapt into `skills/token-optimization/` | Backlog |
| **VIP-02** | **Surgical Patch Verification** | `caveman-main` | Enforces exact character and whitespace matching with pre-flight check before applying diffs. | Adapt into `skills/surgical-patch/` | Backlog |
| **VIP-03** | **Stop-and-Verify Safety Gate** | Community Agent Patterns | Blocks agent from concluding a task until test suites and build checks execute successfully. | Adapt into `skills/verification-loop/` | Backlog |
| **VIP-04** | **Schema-First API Validation** | Industry Practice | Strict Zod/TypeBox schema validation at boundaries with runtime type checking. | Enhance `skills/api-design/` | Backlog |
| **VIP-05** | **Agent Memory Vault Sync** | ECC Memory Framework | Shared context handoffs across separate agent turns and sessions using structured JSON. | Active in `skills/unified-memory/` | Complete |
| **VIP-06** | **Diff-Scoped Floor Guard** | `agent-skills-main` | Catches silent bar-lowering: `.skip` tests, stripped assertions, suppressed checks (`@ts-ignore`), and deleted rules. | Ported in `skills/constraint-driven-development/` | Complete |
| **VIP-07** | **Adversarial Doubt Protocol** | `agent-skills-main` | Cross-examines non-trivial branching and boundary decisions with a fresh-context persona biased to disprove. | Ported in `skills/doubt-driven-development/` | Complete |
| **VIP-08** | **Phase 0 Capability Mapping** | `agent-skills-main` | Mandatory decomposition of multi-capability initiatives into modular tables with stable IDs before specifying. | Ported in `skills/spec-driven-development/` | Complete |
| **VIP-09** | **HTTP Revalidation Citation Cache** | `agent-skills-main` | Transparent HTTP caching for doc fetches using `ETag` and `304 Not Modified` conditional revalidation. | Documented in `skills/source-driven-development/` | Complete |
| **VIP-10** | **Block-Level Simplify Protection** | `agent-skills-main` | `/* simplify-ignore-start */` masking preventing refactoring models from mutating manually unrolled/perf code. | Documented in `skills/code-simplification/` | Complete |
| **VIP-11** | **Goal-Driven Step Plans (`[Step] -> verify: [check]`)** | `andrej-karpathy-skills-main` | Transforms imperative coding requests into declarative, verifiable loops before implementation. | Ported in `skills/karpathy-guidelines/` & `rules/common/` | Complete |
| **VIP-12** | **Orthogonal Edit Immunity & Diff Traceability** | `andrej-karpathy-skills-main` | Mandates that 100% of diff lines trace directly to prompt; forbids touching adjacent comments, code, or formatting. | Ported in `skills/karpathy-guidelines/` & `rules/common/` | Complete |
| **VIP-13** | **Explicit Confusion & Ambiguity Surfacing** | `andrej-karpathy-skills-main` | Prohibits silent guesswork on unverified assumptions; requires exposing trade-offs and pushing back on bloat. | Ported in `skills/karpathy-guidelines/` | Complete |
| **VIP-14** | **Subagent Reader Testing Protocol** | `skills-main` (`doc-coauthoring`) | Tests drafted specs and PRDs with an isolated, context-free subagent to eliminate blind spots and verify comprehension. | Ported in `skills/doc-coauthoring/` | Complete |
| **VIP-15** | **Automated Trigger Description Optimization** | `skills-main` (`skill-creator`) | Generates multi-iteration train/eval/test prompt datasets to benchmark trigger boundaries and optimize recall. | Ported in `skills/skill-creator/` | Complete |
| **VIP-16** | **Multi-Server Process Lifecycle Supervisor** | `skills-main` (`webapp-testing`) | Background daemon that polls port bindings, executes test runners, and guarantees clean teardown across multiple services. | Ported in `skills/browser-qa/scripts/with_server.py` | Complete |
| **VIP-17** | **Cognitive Discernment Reflection Closer** | `skills-main` (`discernment-nudge`) | Appends 2-3 specific reflection prompts after consequential advice or estimates to model fact-checking and assumption-probing. | Ported in `skills/discernment-nudge/` | Complete |
| **VIP-18** | **Behavioral Loophole Bulletproofing** | `superpowers-main` (`writing-skills`) | Adapts TDD to process documentation (Red: baseline pressure scenario, Green: minimal skill, Refactor: close loopholes). Incorporates explicit rationalization tables. | Ported in `skills/skill-creator/` | Complete |
| **VIP-19** | **The Spec is a Vision Document** | `superpowers-main` (`requesting-code-review`) | The spec defines what software must do, not everything it meets. Silence on an input or condition is never permission to fail. Evaluates against reasonable user expectations. | Ported in `agents/code-reviewer.md` & `rules/common/` | Complete |
| **VIP-20** | **Declined-to-Judge Accountability Ledger** | `superpowers-main` (`requesting-code-review`) | Reviewers explicitly enumerate every behavior considered and set aside as out-of-scope, ensuring nothing is silently dropped. | Ported in `agents/code-reviewer.md` | Complete |
| **VIP-21** | **On-Disk Progress Ledgering (`progress.md`)** | `superpowers-main` (`subagent-driven-development` / `executing-plans`) | Writes execution state to an on-disk progress ledger at each task boundary so context compactions or session restarts resume deterministically. | Ported in `skills/subagent-driven-development/` & `skills/executing-plans/` | Complete |
| **VIP-22** | **Rulings, Not Stalls** | `superpowers-main` (`subagent-driven-development`) | Forbids parking autonomous sessions on trivial ambiguities; requires logging a structured ruling (`Ruling: <decision> - <why> - <cost if wrong>`) and proceeding. | Ported in `skills/subagent-driven-development/` | Complete |
| **VIP-23** | **Anti-Sycophancy Review Reception** | `superpowers-main` (`receiving-code-review`) | Eliminates performative praise ("You're totally right!", "Great point!") and requires technical verification before implementation, YAGNI checks, and evidence-based pushback. | Ported in `skills/receiving-code-review/` | Complete |
| **VIP-24** | **Terminal-Driven Visual Companion** | `superpowers-main` (`brainstorming`) | Zero-dependency Node.js HTTP/WebSocket server pushing live HTML fragments to a browser tab for real-time visual UI exploration in terminal harnesses (Claude Code & Cursor). | Ported in `skills/brainstorming/scripts/` | Complete |
| **VIP-25** | **9-Layer Redline Pass Protocol** | `unslop-main` (`unslop`) | Systematic layer-by-layer audit & redesign (Spacing -> Color -> Icons -> Copy -> Type -> Layout -> Details -> Visuals -> Motion) eliminating arbitrary, chaotic UI drift. | Ported in `skills/unslop/` | Complete |
| **VIP-26** | **The "One Bright Element & Quiet Chrome" Law** | `unslop-main` (`unslop`) | Confines high saturation, rendering richness, and visual craft strictly to 1–2 content moments; keeps navigation, controls, and surfaces strictly neutral. | Ported in `skills/unslop/` & `rules/common/` | Complete |
| **VIP-27** | **RTL Logical Property & BDI Isolation Guardrail** | `unslop-main` (`unslop`) | Enforces `dir="rtl"` with logical inline properties (`ms-*`, `me-*`) and `<bdi>` wrappers on mixed Latin/number text to prevent bidirectional layout corruption. | Ported in `skills/unslop/references/rtl.md` | Complete |
| **VIP-28** | **Canonical Story-Path Symlink & Traversal Protection** | `unslop-main` (`unslop`) | Enforces realpath resolution and relative boundary checks to safely serve local UI assets without path traversal vulnerability. | Ported in `skills/unslop/scripts/story-path.mjs` | Complete |
| **VIP-29** | **Viewport-Locked 1440x900 Section Geometry** | `taste-skill-main` (`design-taste-frontend`) | Eliminates ambiguous section heights; enforces exactly 1 or 2 desktop screens per section (`--h: 1` or `2`) and equal left/right margins. | Ported in `skills/design-taste-frontend/references/layout-v4.md` | Complete |
| **VIP-30** | **Vertical-Specific Effect Budgeting** | `taste-skill-main` (`design-taste-frontend`) | WebGL and shaders strictly capped at 4 contexts on Software/Gaming/Tech; places, shops, and services receive typography and photography with zero WebGL. | Ported in `skills/design-taste-frontend/references/effects-usage.md` | Complete |
| **VIP-31** | **Zero-Dependency Headless Chrome CDP Verification Loop** | `taste-skill-main` (`design-taste-frontend`) | Automated verification engine using Node 22+ and Chrome DevTools Protocol across 1440, 1024, 820, 768, 390 viewports with element visual crops. | Ported in `skills/design-taste-frontend/scripts/consistency.mjs` | Complete |
| **VIP-32** | **Anti-Slop Copy Linter & Accountable Build Gate** | `taste-skill-main` (`design-taste-frontend`) | Detects LLM buzzwords, passive cliches, and marketing residue; enforces build gate that blocks completion until all defects are fixed or waived in `waivers.json`. | Ported in `skills/design-taste-frontend/scripts/gate.mjs` | Complete |
| **VIP-33** | **The 1:1:1 Landing Page Intent Law & Conversion Architecture** | `ai-design-skills-main` (`landing-page-design`) | One offer -> one audience -> one primary action above the fold. Batched intake questions, benefit-first copy ("Cut reporting from 4h to 15m"), objection handling as a primary section, nested radius formula (`inner = outer - gap`), and scroll-triggered tagline reveals. | Ported in `skills/landing-page-design/` & `rules/common/` | Complete |
| **VIP-34** | **Living Foundations Frame & Two-Layer Variable Architecture** | `ai-design-skills-main` (`figma-designer`) | Two-layer token architecture (`Core Colors` with 10+ shade palettes -> `Color System` semantic tokens with Light/Dark modes), auto-layout and bound variables everywhere (`GAP` and `CORNER_RADIUS` scopes), live canvas `Foundations` frame where swatches auto-update, and full 25-variant button matrices. | Ported in `skills/figma-designer/` & `rules/common/` | Complete |
| **VIP-35** | **The Zero-Value Number Input Interaction Cycle** | `Frontend-Extra-Skills` (`frontend-architecture`) | Numeric inputs defaulting to `0` clear on focus so user types immediately without backspacing `0`; defocusing an empty field reverts it back to `0`. | Ported in `skills/frontend-architecture/` & `rules/common/` | Complete |
| **VIP-36** | **The 5-State UI Data Contract Matrix** | `Frontend-Extra-Skills` (`frontend-architecture`) | Explicit TypeScript discriminated union (`loading`, `empty`, `error`, `ready`, `partial`) eliminating runtime property crashes and layout shift across all asynchronous components. | Ported in `skills/frontend-architecture/` & `rules/common/` | Complete |
| **VIP-37** | **The Zero-LocalStorage Law for Auth & Private Session Data** | `Frontend-Extra-Skills` (`frontend-architecture`) | WorkOS JWTs and private user data strictly held in memory or `sessionStorage`; storing private auth tokens in persistent `localStorage` is forbidden to guarantee fresh auth checks on browser restart. | Ported in `skills/frontend-architecture/` & `rules/common/` | Complete |
| **VIP-38** | **4-Tier Breakpoint Geometry & Container Query Autonomy** | `Frontend-Extra-Skills` (`responsive-design-system`) | Mobile (`<=768px`), Tablet (`768-1024px`), Laptop (`1024-1920px`), Desktop (`>1920px`) combined with container queries (`@container`) for autonomous component reflow. | Ported in `skills/responsive-design-system/` & `rules/common/` | Complete |

---

## 7. How to Add a New Collection Folder (Quick Guide)

Whenever you have a new skill collection folder to evaluate:
1. Reference the folder path or repository in chat.
2. We run the Phase 1 Reconnaissance scan per [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/WEB-LLM-SKILLS/SKILL_INTAKE_SOP.md).
3. We present the 4-Tier Audit Matrix for your approval before writing or porting any code.
4. Approved Tier 1 & Tier 2 items are standardized into canonical `skills/<skill-name>/SKILL.md` with corresponding Cursor `.cursor/rules/` and `.cursor/skills/` entries for multi-harness parity.
5. The entry is permanently tracked in this document under Section 4, linters/tests verify the files, and the conventional git commit command is provided for you to run manually (no automatic commits).
