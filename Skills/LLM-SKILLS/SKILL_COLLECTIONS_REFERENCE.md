# Skill Collections & Implementation Knowledge Base

> **Master Registry & Integration Playbook**  
> **Workspace:** `LLM-SKILLS` (ECC Unified Multi-Harness Core)  
> **Target Harnesses:** **Cursor**, **Claude Code**, and **Google Antigravity**  
> **Purpose:** Centralized hub to log, evaluate, curate, and implement high-value skills, patterns, and agent capabilities discovered across external skill collections and repositories.

---

## 1. Quick Navigation

- [2. Intake & Evaluation Rubric (The Filter)](#2-intake--evaluation-rubric-the-filter)
- [3. Skill Collections Registry (Sources & Repos)](#3-skill-collections-registry-sources--repos)
- [4. Implementation & Porting Playbook](#4-implementation--porting-playbook)
- [5. Valuable Points & Insights Backlog](#5-valuable-points--insights-backlog)
- [6. Architectural Taxonomy & Target Domains](#6-architectural-taxonomy--target-domains)
- [7. Open Architecture Questions](#7-open-architecture-questions)

---

## 2. Intake & Evaluation Rubric (The Filter)

Before importing or converting any new skill or pattern into `LLM-SKILLS`, score it against this 5-point evaluation checklist to avoid bloat and maintain a lean, high-leverage toolkit:

| Criterion | Evaluation Question | Threshold / Standard |
| :--- | :--- | :--- |
| **1. Stack Relevance** | Does this directly serve your active stack (TypeScript/Node/Next.js, Rust, Go, Python/FastAPI, Cloud, or Agent Orchestration)? | Reject niche or dormant runtimes unless explicitly needed. |
| **2. Delta / Novelty** | Does this solve a problem that the existing 195 skills and 45 agents do **not** already cover? | Check existing skills first (e.g., `tdd-workflow`, `security-review`, `api-design`, `verification-loop`). |
| **3. Token Efficiency** | Does this skill encourage concise, high-signal agent outputs, or does it inject excessive prompt bloat? | Favor token-dense prompts and clear trigger criteria. |
| **4. Multi-Harness Fit** | Can it run cleanly across Claude Code (`skills/`), Cursor (`.cursor/rules` / `.cursor/skills`), and Antigravity (`SKILL.md`)? | Must adhere to standardized YAML frontmatter + Markdown format. |
| **5. Actionability** | Does it contain concrete instructions, scripts, or examples rather than vague philosophical advice? | Must provide deterministic instructions, constraints, and verification steps. |

---

## 3. Skill Collections Registry (Sources & Repos)

Track both local sibling repositories and external community collections being harvested or monitored.

### A. Local Active Collections

| Collection Name | Local Path | Core Focus / Superpowers | Integration Status |
| :--- | :--- | :--- | :--- |
| **LLM-SKILLS (ECC)** | [LLM-SKILLS/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS) | Polyglot development, TDD, architectural review, security gates, multi-agent swarms. (195 skills, 45 agents, 83 commands). | **Primary Core** |
| **Caveman Code** | [caveman-main/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/caveman-main) | Extreme token compression, cost reduction, `cavecrew`, `surgical-patch`, `safe-refactor`, `verify-and-stop`. | **Ready for extraction** |

### B. External & Community Collections Under Watch

| Source / Repository | URL / Reference | Key Concepts to Extract | Priority | Status |
| :--- | :--- | :--- | :---: | :---: |
| **Anthropic Official Skills** | [github.com/anthropics](https://github.com/anthropics) | Official tool use patterns, prompt evals, computer-use patterns | High | Watching |
| **Cursor Directory** | [cursor.directory](https://cursor.directory) | Production `.cursorrules` tailored to bleeding-edge frameworks (e.g., Tailwind v4, React 19) | Medium | Curating |
| **OpenCode / Cline Prompts** | Community agent workflows | Autonomous execution loops, terminal-first workflows | Medium | Backlog |
| **Custom Curated Gems** | X / Hacker News / Research | Novel prompting paradigms, test harness optimizations | Continuous | Ongoing |

---

## 4. Implementation & Porting Playbook

Follow this standard 5-step lifecycle when adopting an external skill or technique into `LLM-SKILLS`:

```
┌─────────────────┐     ┌──────────────────┐     ┌───────────────────┐
│ 1. Discover &   │ ──> │ 2. Extract &     │ ──> │ 3. Format as      │
│    Score Rubric │     │    De-duplicate  │     │    SKILL.md       │
└─────────────────┘     └──────────────────┘     └───────────────────┘
                                                           │
                                                           ▼
┌─────────────────┐     ┌──────────────────┐     ┌───────────────────┐
│ 5. Test & Verify│ <── │ 4. Multi-Harness │ <── │ Standardize YAML  │
│    in Real Task │     │    Distribution  │     │ & Trigger Rules   │
└─────────────────┘     └──────────────────┘     └───────────────────┘
```

### Step 1: Capture the Core Pattern
Identify what actually makes the skill work:
- Is it a system prompt constraint (e.g., "Never mutate state; return new copies")?
- Is it a step-by-step workflow (e.g., "Red -> Green -> Refactor -> Verify coverage")?
- Is it an MCP tool integration or helper script?

### Step 2: Format as Canonical `SKILL.md`
Every skill in `skills/<skill-name>/SKILL.md` must follow the unified specification:

```markdown
---
name: your-skill-name
description: A 1-2 sentence description explaining WHAT it does and WHEN an agent should trigger it.
---

# Your Skill Name

## Overview
Brief explanation of purpose and value.

## When to Use
- Scenario 1
- Scenario 2

## Step-by-Step Instructions
1. First action...
2. Second action...

## Verification & Guardrails
- Verification checklist or tests.
```

### Step 3: Multi-Harness Sync
- **Claude Code / Antigravity:** Stored in `skills/<skill-name>/SKILL.md`.
- **Cursor:** Symlink or add lightweight cursor rule in `.cursor/rules/<skill-name>.mdc` or register in `.cursor/skills/` if using skill discovery.
- **Commands (if needed):** Create command in `commands/<skill-name>.md` only if a direct slash-command trigger is required.

---

## 5. Valuable Points & Insights Backlog

Use this table to log valuable techniques, prompt snippets, and architectural ideas as you find them:

| ID | Title / Technique | Source | Core Value & Implementation Notes | Status | Target Path |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **BP-01** | **Token-Efficient Verb Gating** | `caveman-main` | Reduces verbose chatter by enforcing terse status codes and high-density diffs when solving terminal tasks. | Under Review | `skills/token-compression/` |
| **BP-02** | **Surgical Patching Protocol** | `caveman-main` | Stricter search-replace verification to prevent hallucinated context drifts in large files. | Under Review | `skills/surgical-patch/` |
| **BP-03** | **Pre-Implementation Verification Loop** | Community | Enforces running `verify-and-stop` checks before declaring a feature or bug fix completed. | Under Review | `skills/verification-loop/` |
| **BP-04** | **Schema-First API Contracts** | Industry Best Practice | Automatic generation of Zod/TypeBox schemas directly from OpenAPI specs before endpoint code is touched. | Proposed | `skills/api-design/` |
| **BP-05** | **Memory Vault Handoffs** | ECC Unified Memory | Cross-agent session persistence using structured JSON memory files. | Active | `skills/unified-memory/` |

---

## 6. Architectural Taxonomy & Target Domains

Organize incoming skills into these primary capability buckets:

1. **Context & Token Optimization:** Prompt compression, strategic compaction, conversation caching.
2. **Quality Engineering & Verification:** TDD, test mutation, property-based testing, Playwright E2E runners.
3. **Architecture & Review:** Database migration reviewers (Drizzle/Postgres), security hardening, API contract enforcement.
4. **Agent Orchestration & Autonomy:** Multi-agent swarms, autonomous loop operators, stall detection, subagent delegators.
5. **Domain Workflows:** Full-stack React/Next.js, FastAPI, Rust systems, cloud deployment pipelines.

---

## 7. Open Architecture Questions

Review these questions to align on how new skills should be integrated:

1. **Intake Granularity:** Do you prefer importing full external skill packages as standalone sub-folders (like plugins), or selectively distilling individual high-value skills into the unified `skills/` directory?
2. **Sibling Repositories:** Do you want direct automated bridges (e.g. symlinks or sync scripts) between sibling folders like `caveman-main` and `LLM-SKILLS`?
3. **Cursor vs Claude Code Priority:** Which environment is your primary daily driver, and should new additions always maintain parity across both?
