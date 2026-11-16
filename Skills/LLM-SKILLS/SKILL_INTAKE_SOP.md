# Standard Operating Procedure (SOP): Skill Intake, Distillation & Multi-Harness Integration

> **Document Type:** Operational Framework & Governance SOP  
> **Status:** Active Standard  
> **Scope:** Multi-Harness Skill Architecture (Cursor, Claude Code, Google Antigravity)  
> **Repository:** `LLM-SKILLS`  
> **Target Execution Profile:** Lean, Selective Cherry-Picking, 100% Multi-Harness Parity  

---

## 1. Executive Intent & Architecture Principles

This Standard Operating Procedure defines the exact, repeatable workflow for analyzing, evaluating, cherry-picking, and standardizing skills from external skill collection folders into `LLM-SKILLS`.

### Core Mandates:
1. **Selective Cherry-Picking Over Bulk Ingestion:** Never bulk-copy external repositories. We maintain a curated, high-density core. Every ingested skill must offer a distinct, non-redundant capability.
2. **Multi-Harness Parity:** Every approved skill must function seamlessly across all three target environments:
   - **Claude Code:** Canonical `skills/<skill-name>/SKILL.md` (and legacy slash shim in `commands/` only if explicitly required).
   - **Cursor:** Structured rule in `.cursor/rules/<skill-name>.mdc` or registered in `.cursor/skills/`.
   - **Google Antigravity:** Fully compatible `SKILL.md` adhering to Antigravity discovery and execution semantics.
3. **Immutability & Safety First:** Follow strict security protocols—no hardcoded tokens, explicit input sanitization, and immutability principles in all sample code and scripts.
4. **Token Denseness:** Optimize instructions to maximize reasoning output while minimizing static prompt context bloat.

---

## 2. Universal 5-Phase Intake Lifecycle

For every external skill collection folder referenced by the user (e.g. `caveman-main`, community repos, custom packs), execute these 5 phases sequentially:

```
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 1: Intake & Reconnaissance                                       │
│ • Catalog inventory (skills, rules, scripts, prompts)                  │
│ • Profile core domain & capabilities                                   │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 2: Cherry-Picking & Delta Evaluation                             │
│ • Map against existing 195 skills & 45 agents                          │
│ • Assign items to 4-Tier Value Classification                          │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 3: Canonical Standardization & Harness Adaptation                │
│ • Convert to standardized SKILL.md format                              │
│ • Generate Cursor .mdc and Claude/Antigravity bindings                 │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 4: Verification, Quality Assurance & Security                    │
│ • Validate YAML frontmatter, triggers, and execution steps             │
│ • Verify zero breakage across harnesses                                │
└───────────────────────────────────┬────────────────────────────────────┘
                                    │
                                    ▼
┌────────────────────────────────────────────────────────────────────────┐
│ Phase 5: Documentation & Provenance Logging                            │
│ • Log intake in SKILL_COLLECTIONS_REFERENCE.md                         │
│ • Atomic commit using Conventional Commits                             │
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
| **Tier 3** | **Redundant Duplicate** | Equivalent functionality already exists in our 195 skills (e.g. standard TDD, basic git commits). | **Log & Dismiss**; note why it was omitted in the intake review. |
| **Tier 4** | **Out-of-Scope / Overhead** | Tied to unsupported tech stacks, bloated marketing prompts, or brittle external dependencies. | **Exclude** from extraction. |

### Phase 3: Standardization & Multi-Harness Format Specification

Every extracted skill must conform to the **Unified Skill Specification**:

#### 1. Canonical Skill File: `skills/<skill-name>/SKILL.md`
```markdown
---
name: <kebab-case-name>
description: <Concise 1-2 sentence description explaining WHAT the skill accomplishes and WHEN the agent must trigger it.>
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

## Reference Examples
```language
// Concrete, minimal, high-signal example
```
```

#### 2. Multi-Harness Sync Rules:
- **Google Antigravity:** Reads `skills/<skill-name>/SKILL.md` directly. Frontmatter must contain clean `name` and `description`.
- **Claude Code:** Reads `skills/<skill-name>/SKILL.md` directly.
- **Cursor IDE:** When a skill should be automatically triggered by file types or specific editing workflows, generate `.cursor/rules/<skill-name>.mdc` with frontmatter:
  ```markdown
  ---
  description: <Skill description>
  globs: ["<relevant-file-patterns>"]
  alwaysApply: false
  ---
  ```

### Phase 4: Verification, Quality Assurance & Security
Prior to declaring any port complete:
1. **YAML Frontmatter Verification:** Parse frontmatter for valid syntax, no dangling delimiters, proper escaping.
2. **Trigger Disambiguation:** Verify the description does not conflict with existing skills (e.g. ensure `surgical-patch` doesn't collide with `code-reviewer` or `refactor-cleaner`).
3. **Security Check:** Zero hardcoded credentials, zero unsanitized shell inputs, and strict adherence to immutable updates.

### Phase 5: Documentation & Provenance Logging
1. Update `SKILL_COLLECTIONS_REFERENCE.md` with:
   - Collection name and source directory.
   - List of items audited.
   - List of cherry-picked skills and their target destinations.
   - List of discarded/merged items with justifications.
2. Stage and commit changes:
   ```bash
   git add skills/<skill-name> ...
   git commit -m "feat(skills): cherry-pick <skill-name> from <collection-name>"
   ```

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
├── SKILL_INTAKE_SOP.md                <-- This standard operational procedure
├── SKILL_COLLECTIONS_REFERENCE.md      <-- Living registry, intake logs, ideas backlog
├── skills/                            <-- Canonical skill home (Antigravity & Claude Code)
│   └── <skill-name>/
│       ├── SKILL.md                   <-- Primary specification & instructions
│       └── scripts/ (optional)        <-- Helper utilities if tool-backed
├── .cursor/
│   ├── rules/                         <-- Cursor-native rule triggers (.mdc)
│   └── agents/                        <-- Cursor agent specifications
├── agents/                            <-- 45 specialized subagent definitions
└── commands/                          <-- Slash command compatibility shims
```
