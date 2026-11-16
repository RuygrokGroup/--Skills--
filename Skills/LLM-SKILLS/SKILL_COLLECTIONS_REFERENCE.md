# Skill Collections Reference & Intake Hub

> **Central Knowledge Base & Living Registry**  
> **Workspace:** `LLM-SKILLS` (Ruygrok Group Platform Development & Management Skill Collection)  
> **Target Harnesses:** **Google Antigravity**, **Claude Code**, and **Cursor IDE**  
> **Governing Framework:** [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/SKILL_INTAKE_SOP.md)  
> **Operating Strategy:** Selective Cherry-Picking (Lean, High-Signal Core) + 100% Multi-Harness Parity  
> **Git Commit Policy:** Manual User Commits Only (No Auto-Committing)  

---

## 1. Quick Links & Architecture

- **Standard Operating Procedure (SOP):** [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/SKILL_INTAKE_SOP.md)
- **Active Skills Directory:** [skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/skills) (201 verified skills)
- **Active Subagents Directory:** [agents/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/agents) (45 specialized agents)
- **Cursor Rules Directory:** [.cursor/rules/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/.cursor/rules) (81 active rules)
- **Cursor Skills Directory:** [.cursor/skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/.cursor/skills) (89 native skills)

---

## 2. Master Policy & Operating Principles

All skill harvesting, distillation, and integration follows four foundational rules:

1. **Selective Cherry-Picking (Zero Bloat):** We do not dump entire external repos into `LLM-SKILLS`. We rigorously inspect incoming collections, discard redundant duplicates or low-value boilerplate, and extract only distinct, high-leverage capabilities.
2. **Multi-Harness Parity:** Every distilled skill is authored to run identically across **Google Antigravity**, **Claude Code**, and **Cursor IDE** without dialect drift.
3. **SOP First:** Every new collection folder provided goes through the 5-phase intake process outlined in [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/SKILL_INTAKE_SOP.md).
4. **Manual Commit Gate:** The assistant prepares, verifies, and stages changes, then formats the commit command for the user to review and execute. No automated git commits.

---

## 3. Skill Collections Registry

### A. Core Active Repositories

| Collection Name | Location / URI | Focus Area | Status |
| :--- | :--- | :--- | :---: |
| **LLM-SKILLS Core** | [LLM-SKILLS/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS) | Polyglot engineering, TDD, security review, multi-agent swarms, DB migration. | **Active Core** |
| **Caveman Code** | [caveman-main/](file:///Users/alexanderruygrok/Desktop/caveman-main) | Extreme token compression, prompt efficiency, surgical patching, lean build. | **Completed (6 Tier-1 Skills Ingested)** |

### B. External Watchlist & Future Candidates

| Collection / Source | Focus / Value Proposition | Priority | Intake Status |
| :--- | :--- | :---: | :---: |
| **Anthropic Official Prompts & Plugins** | Production tool-use patterns, agent evals, bash safety gates. | High | In Watchlist |
| **Cursor Community Directory** | Framework-specific prompt engineering (React 19, Tailwind v4, Bun, Next.js). | Medium | In Watchlist |
| **Agentic Coding Harnesses (OpenCode/Cline)** | Terminal self-correction, git workflow automation, error interception. | Medium | In Watchlist |
| **Bespoke Hacker News / X Gems** | Cutting-edge LLM prompting techniques and reasoning patterns. | Continuous | Ongoing Intake |

---

## 4. Collection Intake Audits & Implementation Logs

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

---

## 5. Valuable Implementation Points & Insights Backlog

Use this table as your scratchpad and backlog for high-value techniques, prompt rules, or tool patterns to integrate:

| ID | Technique / Point | Source / Inspiration | Architectural Value | Target Action | Status |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **VIP-01** | **Verb Gating & Diff Density** | `caveman-main` | Cuts conversational filler; returns direct, actionable diffs and exact terminal commands. | Adapt into `skills/token-optimization/` | Backlog |
| **VIP-02** | **Surgical Patch Verification** | `caveman-main` | Enforces exact character and whitespace matching with pre-flight check before applying diffs. | Adapt into `skills/surgical-patch/` | Backlog |
| **VIP-03** | **Stop-and-Verify Safety Gate** | Community Agent Patterns | Blocks agent from concluding a task until test suites and build checks execute successfully. | Adapt into `skills/verification-loop/` | Backlog |
| **VIP-04** | **Schema-First API Validation** | Industry Practice | Strict Zod/TypeBox schema validation at boundaries with runtime type checking. | Enhance `skills/api-design/` | Backlog |
| **VIP-05** | **Agent Memory Vault Sync** | ECC Memory Framework | Shared context handoffs across separate agent turns and sessions using structured JSON. | Active in `skills/unified-memory/` | Complete |

---

## 6. How to Add a New Collection Folder (Quick Guide)

Whenever you have a new skill collection folder to evaluate:
1. Reference the folder path or repository in chat.
2. We run the Phase 1 Reconnaissance scan per [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/SKILL_INTAKE_SOP.md).
3. We present the 4-Tier Audit Matrix for your approval before writing or porting any code.
4. Approved Tier 1 & Tier 2 items are standardized into canonical `skills/<skill-name>/SKILL.md` with corresponding Cursor `.cursor/rules/` and `.cursor/skills/` entries for multi-harness parity.
5. The entry is permanently tracked in this document under Section 4, linters/tests verify the files, and the conventional git commit command is provided for you to run manually (no automatic commits).
