# Standard Operating Procedure (SOP): Modular Skill Ingestion & Multi-Harness Integration

> **Document Type:** Operational Framework & Governance SOP  
> **Status:** Active Standard  
> **Repository:** `LLM-SKILLS` (Ruygrok Group Platform Development & Management Skill Collection)  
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

## 2. Universal 5-Phase Modular Ingestion Lifecycle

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

## 3. Detailed Phase Breakdown

### Phase 1: Intake & Reconnaissance Scan
When a new collection folder path is referenced:
1. **Directory Enumeration:** Inspect file structure, manifest files (`package.json`, `plugin.json`, `README.md`, `rules/`, `skills/`).
2. **Capability Extraction:** Identify what makes this collection unique (e.g., prompt minimization, AST refactoring, runtime debugging, specialized API connectors).
3. **Draft Collection Profile:** Record author/source, purpose, and total item count in `SKILL_COLLECTIONS_REFERENCE.md`.

### Phase 2: Cherry-Picking & Delta Evaluation (The 4-Tier Filter)
Each candidate skill or technique must be assigned to one of four tiers:

| Tier | Classification | Definition | Action Required |
| :---: | :--- | :--- | :--- |
| **Tier 1** | **Novel Capability** | Solves a critical problem not covered by any existing skill or agent in `LLM-SKILLS`. | **Extract & Port** into `skills/<skill-name>/` with full multi-harness parity. |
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

## 4. Universal Intake Template (Copy & Paste for New Collections)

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

## 5. Harness Governance & File Placement Map

```
LLM-SKILLS/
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
