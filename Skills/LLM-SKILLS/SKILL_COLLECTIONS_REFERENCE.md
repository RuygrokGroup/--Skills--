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
- **Active Skills Directory:** [skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/skills) (210 verified skills)
- **Active Subagents Directory:** [agents/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/agents) (45 specialized agents)
- **Cursor Rules Directory:** [.cursor/rules/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/.cursor/rules) (90 active rules)
- **Cursor Skills Directory:** [.cursor/skills/](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/.cursor/skills) (98 native skills)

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
| **Agent Skills** (Addy Osmani) | [agent-skills-main/](file:///Users/alexanderruygrok/Desktop/agent-skills-main) | Full lifecycle engineering from spec to ship: constraints, doubt, SDD, code simplification, source-driven. | **Completed (8 Tier-1 Skills Ingested)** |
| **Andrej Karpathy Guidelines** | [andrej-karpathy-skills-main/](file:///Users/alexanderruygrok/Desktop/andrej-karpathy-skills-main) | Behavioral coding guardrails, defect prevention, simplicity first, surgical changes, goal-driven execution. | **Completed (1 Tier-1 Skill + Ref Distilled)** |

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
| **VIP-06** | **Diff-Scoped Floor Guard** | `agent-skills-main` | Catches silent bar-lowering: `.skip` tests, stripped assertions, suppressed checks (`@ts-ignore`), and deleted rules. | Ported in `skills/constraint-driven-development/` | Complete |
| **VIP-07** | **Adversarial Doubt Protocol** | `agent-skills-main` | Cross-examines non-trivial branching and boundary decisions with a fresh-context persona biased to disprove. | Ported in `skills/doubt-driven-development/` | Complete |
| **VIP-08** | **Phase 0 Capability Mapping** | `agent-skills-main` | Mandatory decomposition of multi-capability initiatives into modular tables with stable IDs before specifying. | Ported in `skills/spec-driven-development/` | Complete |
| **VIP-09** | **HTTP Revalidation Citation Cache** | `agent-skills-main` | Transparent HTTP caching for doc fetches using `ETag` and `304 Not Modified` conditional revalidation. | Documented in `skills/source-driven-development/` | Complete |
| **VIP-10** | **Block-Level Simplify Protection** | `agent-skills-main` | `/* simplify-ignore-start */` masking preventing refactoring models from mutating manually unrolled/perf code. | Documented in `skills/code-simplification/` | Complete |
| **VIP-11** | **Goal-Driven Step Plans (`[Step] -> verify: [check]`)** | `andrej-karpathy-skills-main` | Transforms imperative coding requests into declarative, verifiable loops before implementation. | Ported in `skills/karpathy-guidelines/` & `rules/common/` | Complete |
| **VIP-12** | **Orthogonal Edit Immunity & Diff Traceability** | `andrej-karpathy-skills-main` | Mandates that 100% of diff lines trace directly to prompt; forbids touching adjacent comments, code, or formatting. | Ported in `skills/karpathy-guidelines/` & `rules/common/` | Complete |
| **VIP-13** | **Explicit Confusion & Ambiguity Surfacing** | `andrej-karpathy-skills-main` | Prohibits silent guesswork on unverified assumptions; requires exposing trade-offs and pushing back on bloat. | Ported in `skills/karpathy-guidelines/` | Complete |

---

## 6. How to Add a New Collection Folder (Quick Guide)

Whenever you have a new skill collection folder to evaluate:
1. Reference the folder path or repository in chat.
2. We run the Phase 1 Reconnaissance scan per [SKILL_INTAKE_SOP.md](file:///Users/alexanderruygrok/Developer/--Docs--/Skills/LLM-SKILLS/SKILL_INTAKE_SOP.md).
3. We present the 4-Tier Audit Matrix for your approval before writing or porting any code.
4. Approved Tier 1 & Tier 2 items are standardized into canonical `skills/<skill-name>/SKILL.md` with corresponding Cursor `.cursor/rules/` and `.cursor/skills/` entries for multi-harness parity.
5. The entry is permanently tracked in this document under Section 4, linters/tests verify the files, and the conventional git commit command is provided for you to run manually (no automatic commits).
