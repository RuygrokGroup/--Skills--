# Standard Operating Procedure (SOP): Modular Skill Ingestion & Multi-Harness Integration

> **Document Type:** Operational Framework & Governance SOP  
> **Status:** Active Standard  
> **Repository:** `WEB-LLM-SKILLS` (Ruygrok Group Platform Development & Management Skill Collection)  
> **Target Harnesses:** **Google Antigravity**, **Claude Code**, and **Cursor IDE**  
> **Operating Strategy:** Selective Cherry-Picking, Modular Bolt-On Integration, 100% Multi-Harness Parity  
> **Git Commit Policy:** **STRICTLY MANUAL USER COMMITS (NO AUTO-COMMITTING)**  

---

## 1. Executive Intent & Architecture Principles

This Standard Operating Procedure defines the exact, repeatable workflow for analyzing, evaluating, cherry-picking, and bolting on skills from external skill collection folders into this repository.

### Core Mandates:
1. **Selective Cherry-Picking Over Bulk Ingestion:** Never bulk-copy external repositories. We maintain a curated, high-density core. Every bolted-on skill must offer a distinct, non-redundant capability.
2. **Multi-Harness Parity:** Every approved skill must function seamlessly across all three target environments:
   - **Google Antigravity:** Canonical `skills/<skill-name>/SKILL.md` adhering to Antigravity discovery and execution semantics.
   - **Claude Code:** Canonical `skills/<skill-name>/SKILL.md` (and optional slash shims in `commands/` when needed).
   - **Cursor IDE:** Dual-surface support:
     1. Automatic rule triggers in `.cursor/rules/<skill-name>.mdc`
     2. Native skill resolution in `.cursor/skills/<skill-name>/SKILL.md`
3. **Immutability & Safety First:** Strict security protocols—no hardcoded credentials, explicit boundary input sanitization, and immutability principles in all sample code and scripts.
4. **Token Denseness & Unicode Cleanliness:** Maximize reasoning output while minimizing static context bloat. Never include raw Unicode emojis (cross marks, check marks, etc.) in skill files; use standardized ASCII badges (`[PASS]`, `[FAIL]`, `[GOOD]`, `[BAD]`) to avoid terminal corruption.
5. **Strict Commit Governance (Zero Auto-Commits):** The AI assistant prepares, validates, tests, and stages files, but **MUST NEVER run `git commit`**. The commit command is formatted and presented for the user to review and execute manually.

---

## 2. Ruygrok Group Platform Infrastructure & Stack Alignment Gate

Every candidate skill evaluated for ingestion into `WEB-LLM-SKILLS` must strictly align with the **Ruygrok Group Platform Infrastructure**. Skills targeting obsolete or unapproved stacks (e.g., PHP/Laravel, legacy Java/Spring, .NET) are categorized as **Tier 4 (Out-of-Scope)** and excluded. Skills targeting native mobile or device operating systems (iOS/Swift, Android/Kotlin, React Native) are routed to the separate, standalone `NATIVE-LLM-SKILLS` repository. Skills that enhance the following 5 platform infrastructure pillars are prioritized:

### 1. Frontend Stack
- **Core Stack:** **React with Next.js** + **TypeScript**.
- **Edge Delivery & Rendering:** Next.js + TypeScript via `@opennextjs/cloudflare` on **Cloudflare Workers**, backed by KV/R2 cache:
  - **Marketing & Public Websites:** Server-side rendering with Incremental Static Regeneration (ISR), cached at the edge.
  - **Web Applications:** Client-side Single Page Application (SPA) served from the edge.

### 2. Backend Stack
- **Core API Service:** **Node.js with NestJS on Fastify** + **TypeScript & Drizzle ORM**.
  - Hosted on **AWS Lambda** (Lambda Function URL public API endpoint via `@vendia/serverless-express` or Fastify AWS adapters).
  - Owns all business endpoints (accounts, catalog, orders, checkout, admin).
  - Verifies WorkOS tokens and generates presigned upload/download URLs for Cloudflare R2.
  - Stateless: zero caching or session data in function; delegates state to client, KV, or database.
  - Memory and timeout tuned per endpoint; measure cold starts before launch. Move to Fargate or Lightsail only when traffic or runtime limits justify it.
- **Dedicated Service Stacks:**
  - **Low Latency / High-Frequency Services:** **Rust**
  - **High CPU Computation Services:** **Rust**
  - **Data & Machine Learning:** **Python with FastAPI**, Apache Spark, and dbt
  - **Concurrency & Infrastructure Automation:** **Go** (lightweight concurrency, infrastructure pipelines, cloud tooling)

### 3. Authentication & Identity Layer
- **Provider:** **WorkOS Authentication**
  - **AuthKit:** Consumer sign-up and login (free for up to 1,000,000 MAU).
  - **Enterprise SSO:** Business customers with SAML/OIDC (billed per enterprise connection).
  - Handles sign-up, login, Multi-Factor Authentication (MFA), and JWT issuance.
  - **Defense-in-Depth Verification:** Tokens are verified at the Cloudflare edge and re-verified in the NestJS core.

### 4. Primary Compute: AWS (Core Infrastructure)
- **Edge & Delivery (Cloudflare):**
  - DNS, CDN, and WAF for all public traffic.
  - Caches static assets and cacheable pages at the edge.
  - Optional Cloudflare Worker for lightweight edge logic only (no business logic, no database access).
- **Frontend Hosting & Rendering (Cloudflare Workers):** Next.js + TypeScript via `@opennextjs/cloudflare` on Cloudflare Workers.
- **Core Backend (AWS Lambda):** NestJS on Fastify + TypeScript on AWS Lambda.
- **Primary Database:** **Neon Postgres (AWS)**, accessed via **Drizzle ORM**:
  - Same AWS region as Lambda to keep per-query latency around 1ms to 2ms.
  - Connect through Neon's pooled connection string to handle concurrent Lambda instances safely.
  - Row-level tenant ID isolation (`tenant_id`) on every row so data can be split or migrated seamlessly.
  - Free tier for development; budgeted paid plan for production launch.
- **File & Object Storage:** **Cloudflare R2**:
  - Handles all user uploads, media, and public/private downloads.
  - Direct client-to-R2 transfers via presigned URLs (files never pass through Lambda).
  - $0 egress fees for downloads served through Cloudflare.

### 5. Secondary Compute: Google Cloud (Dedicated Requirements)
- **Heavy Compute & Background Jobs:** **Google Cloud Run / Cloud Run Jobs**:
  - Scales to zero when idle; triggered asynchronously by Cloudflare Workers only for resource-intensive processing (video/image processing, heavy Python/AI tasks, or long-running jobs >128 MB RAM).
  - Processed outputs are saved straight back to Cloudflare R2 to avoid Google egress charges.
- **Data Warehouse & Analytics (BigQuery):** **Google BigQuery**:
  - Serverless SQL data warehouse (10 GB storage & 1 TB queries free/month).
  - Dedicated for high-volume event logs, audit trails, usage analytics, and platform reporting.
  - Keeps historical and analytical data out of the transactional database so Neon Postgres remains small and fast.

---

## 3. Universal 5-Phase Modular Ingestion Lifecycle

When adding or bolting on any new skill collection folder (local folder, sibling repo, cloned git repo, or community pack), execute these 5 phases sequentially:

```
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 1: Ingestion & Reconnaissance Scan                               │
│ • Catalog inventory (skills, rules, scripts, prompts, manifests)       │
│ • Profile core domain, capabilities, and dependencies                  │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 2: Cherry-Picking & Delta Evaluation (The 4-Tier Filter)          │
│ • Cross-reference candidate items against existing skills and agents   │
│ • Present 4-Tier Audit & Action Table for user approval                │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 3: Canonical Standardization & Multi-Harness Distribution        │
│ • Format canonical skills/<name>/SKILL.md (YAML frontmatter + Markdown) │
│ • Generate .cursor/rules/<name>.mdc and .cursor/skills/<name>/SKILL.md │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 4: Verification, Quality Assurance & Unicode Safety               │
│ • Validate YAML frontmatter, triggers, and execution steps             │
│ • Run CI linters: validate-skills, validate-rules, unicode-safety      │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 5: Documentation & Manual User Commit Gate                       │
│ • Log intake in SKILL_COLLECTIONS_REFERENCE.md                         │
│ • Format recommended conventional git commit command for user execution │
│ • [NO AUTO-COMMIT]: Leave git commit strictly to the user              │
└────────────────────────────────────────────────────────────────────────┘
```

---

## 4. Detailed Phase Breakdown

### Phase 1: Intake & Reconnaissance Scan
When a new collection folder path is referenced:
1. **Directory Enumeration:** Inspect file structure, manifest files (`package.json`, `plugin.json`, `README.md`, `rules/`, `skills/`).
2. **Capability Extraction:** Identify what makes this collection unique (e.g., prompt minimization, AST refactoring, runtime debugging, specialized API connectors).
3. **Draft Collection Profile:** Record author/source, purpose, and total item count in `SKILL_COLLECTIONS_REFERENCE.md`.

### Phase 2: Cherry-Picking & Delta Evaluation (The 4-Tier Filter)
Each candidate skill or technique must be assigned to one of four tiers:

| Tier | Classification | Definition | Action Required |
| :---: | :--- | :--- | :--- |
| **Tier 1** | **Novel Capability** | Solves a critical problem not covered by any existing skill or agent in `WEB-LLM-SKILLS`. | **Extract & Port** into `skills/<skill-name>/` with full multi-harness parity. |
| **Tier 2** | **Upgrade / Refinement** | Improves an existing skill with superior prompts, tighter constraints, or better edge-case handling. | **Merge Delta** into existing `skills/<skill-name>/SKILL.md` without duplicating. |
| **Tier 3** | **Redundant Duplicate** | Equivalent functionality already exists in our active skills or agents. | **Log & Dismiss**; note why it was omitted in the intake review. |
| **Tier 4** | **Out-of-Scope / Overhead** | Tied to unsupported tech stacks, bloated marketing prompts, or proprietary SaaS tools. | **Exclude** from extraction. |

### Phase 3: Standardization & Multi-Harness Format Specification

Every extracted skill must conform to the **Unified Skill Specification**:

#### 1. Canonical Skill File: `skills/<skill-name>/SKILL.md`
```markdown
---
name: <kebab-case-name>
description: <Concise 1-2 sentence description explaining WHAT the skill accomplishes and WHEN the agent must trigger it.>
metadata:
  origin: <Source Collection Name>
---

# <Skill Title>

## Overview
A brief summary explaining the high-leverage objective of this skill.

## Triggering Guidelines & Context
- Explicit triggers (keywords, tasks, situations).
- Negative triggers (when NOT to use this skill).

## Step-by-Step Execution Protocol
1. **Phase 1: Input Analysis & Verification**
   - Actionable step with exact commands or checks.
2. **Phase 2: Core Execution**
   - Deterministic execution steps.
3. **Phase 3: Validation & Output Delivery**
   - Verification criteria before handoff.

## Constraints & Guardrails
- Immutability requirements.
- Security and error handling invariants.
- Use ASCII markers like [GOOD] / [BAD], never Unicode emojis.

## Reference Examples
```language
// Concrete, minimal, high-signal example
```
```

#### 2. Multi-Harness Sync Distribution:
- **Google Antigravity & Claude Code:** Reads `skills/<skill-name>/SKILL.md` directly. Frontmatter must contain clean `name` and `description`.
- **Cursor IDE (Rule Layer):** Generated under `.cursor/rules/<skill-name>.mdc` with frontmatter:
  ```markdown
  ---
  description: <Skill description>
  alwaysApply: false
  ---
  ```
- **Cursor IDE (Native Skill Layer):** Mirrored under `.cursor/skills/<skill-name>/SKILL.md` so Cursor discovers it directly during `@skill` completions.

### Phase 4: Verification, Quality Assurance & Security
Prior to declaring any port complete:
1. **YAML Frontmatter Verification:** Parse frontmatter for valid syntax, no dangling delimiters, proper escaping.
2. **Trigger Disambiguation:** Verify the description does not conflict with existing skills.
3. **Unicode Safety:** Run `node scripts/ci/check-unicode-safety.js` to ensure zero raw emojis in skills.
4. **Security Check:** Zero hardcoded credentials, zero unsanitized shell inputs, and strict adherence to immutable updates.

### Phase 5: Documentation & Manual Commit Gate (Strict Policy)
1. Update `SKILL_COLLECTIONS_REFERENCE.md` with:
   - Collection name and source directory.
   - List of items audited.
   - List of cherry-picked skills and their target destinations.
   - List of discarded/merged items with justifications.
2. **Manual Commit Presentation:**
   The AI assistant presents the changes and outputs the exact command for the user to run:
   ```bash
   git add skills/<skill-name> .cursor/rules/<skill-name>.mdc .cursor/skills/<skill-name> SKILL_COLLECTIONS_REFERENCE.md
   git commit -m "feat(skills): cherry-pick <skill-name> from <collection-name>"
   ```
   **The AI assistant does NOT run `git commit`.**

---

## 5. Universal Intake Template (Copy & Paste for New Collections)

When evaluating a new collection folder, use this standard template in `SKILL_COLLECTIONS_REFERENCE.md`:

```markdown
### Collection Intake: [<Collection Name>]
- **Source Path / URL:** `<path-or-url>`
- **Evaluation Date:** `<YYYY-MM-DD>`
- **Primary Domain:** `<e.g. Prompt Compression / Testing / Mobile / DevOps>`
- **Total Candidates Audited:** `<N>`

#### Audit & Action Matrix
| Candidate Item | Source Type | Classification | Target Action | Destination |
| :--- | :--- | :---: | :--- | :--- |
| `item-one` | Skill / Script | Tier 1 | Extract as new canonical skill | `skills/item-one/SKILL.md` |
| `item-two` | Prompt Pattern | Tier 2 | Merge into existing skill | `skills/existing-skill/SKILL.md` |
| `item-three`| Rule | Tier 3 | Discard (Redundant with `xxx`) | None |
| `item-four` | Config | Tier 4 | Discard (Out of scope) | None |

#### Key Insights & Architectural Takeaways
- Insight 1: ...
- Insight 2: ...
```

---

## 6. Harness Governance & File Placement Map

```
WEB-LLM-SKILLS/
├── SKILL_INTAKE_SOP.md                <-- Ingestion SOP & governance rules
├── SKILL_COLLECTIONS_REFERENCE.md      <-- Living registry, intake logs, ideas backlog
├── README.md                          <-- Ruygrok Group Platform Architecture & Skill Map
├── skills/                            <-- Canonical skill home (Antigravity & Claude Code)
│   └── <skill-name>/
│       ├── SKILL.md                   <-- Primary specification & instructions
│       └── scripts/ (optional)        <-- Helper utilities if tool-backed
├── .cursor/
│   ├── rules/                         <-- Cursor auto-trigger rules (.mdc)
│   ├── skills/                        <-- Cursor native skill discovery (SKILL.md)
│   └── agents/                        <-- Cursor agent specifications
├── agents/                            <-- 45 specialized subagent definitions
└── commands/                          <-- Slash command compatibility shims
```
