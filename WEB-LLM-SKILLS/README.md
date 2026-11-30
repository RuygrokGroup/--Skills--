# Stack-Open Web & Software Engineering Skill Collection (`WEB-LLM-SKILLS`)

> A curated, high-density collection of language-agnostic engineering standards, architecture patterns, workflow protocols, and specialist skills for AI coding assistants (**Cursor IDE**, **Claude Code**, and **Google Antigravity**).

* **Zero Dependencies (Terminal-Only):** Pure Markdown skills plus centralized POSIX/Bash utilities in `scripts/` (with `jq` / `python3` stdlib fallback where JSON parsing is required). No `node_modules`, no Node.js runtime scripts, and no background daemons.
* **Duty-Based 1-Level Taxonomy:** Every capability lives as a clean, non-overlapping `SKILL.md` package under `skills/<domain>-<duty>/`, preserving 100% 1-level auto-discovery compatibility across AI coding harnesses.
* **Two-Tier Autonomous Progressive Routing:** Keep `7` universal guardrails (`proactive-model`) active at startup while `01-gov-skill-router` autonomously inspects your natural prompt and loads matching specialist (`router-on-demand`) or workflow (`user-workflow`) skills just-in-time—zero memorization or manual tags required.
* **Stack-Open Core + Opinionated Web Preset:** Base coding standards define clean, general engineering logic once (`04-eng-universal-engineering-standards`) so models adapt naturally to the repository's active stack, paired with deep opt-in playbooks when working in web/Next.js/Tailwind or persistence layers.
* **Invocation Clarity:** Every skill declares `metadata.invocation` as **`[Proactive Standard]`** (`proactive-model`, Tier 1 always active), **`[Router On-Demand]`** (`router-on-demand`, Tier 2 autonomously loaded by `01-gov-skill-router`), or **`[User Workflow]`** (`user-workflow`, multi-step playbooks triggered explicitly or when routed).

---

## Quick Integration (Link to Any Project)

To integrate this skill collection into any project with zero file duplication and automatic updates, run:

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/link-to-project.sh /path/to/your-target-project
```

### What this sets up:
1. **`.agents/skills/`** $\to$ Symlinked to `WEB-LLM-SKILLS/skills/` (live updates propagate with zero drift).
2. **`.agents/scripts/`** $\to$ Symlinked to `WEB-LLM-SKILLS/scripts/` (enforces floor guards, diff builders, and quality gates).
3. **`.agents/AGENTS.md`** $\to$ Copied into the target project so Cursor, Claude Code, and Google Antigravity automatically enforce the 7 Tier 1 core baselines and route tasks through `01-gov-skill-router`.

*To detach cleanly later, run: `bash /path/to/WEB-LLM-SKILLS/scripts/link-to-project.sh --unlink /path/to/your-target-project`*

---

## Quick Navigation & Structure

```text
WEB-LLM-SKILLS/
├── README.md       # Master catalog (all 50 skills), usage guides & intake governance
├── LICENSE         # MIT License (with CC-BY-4.0 notice for 06-ui-ui-visual-polish)
├── scripts/        # Centralized pure Bash/POSIX utilities (zero JS)
│   ├── plan-repo.sh
│   ├── plan-workspace.sh
│   ├── extract-task-brief.sh
│   ├── build-review-diff.sh
│   ├── task-start.sh
│   ├── task-done.sh
│   ├── quality-gate.sh
│   ├── floor-guard.sh
│   ├── find-test-polluter.sh
│   └── link-to-project.sh
├── templates/      # Portable starter pointer files (.agents/AGENTS.md)
└── skills/         # Single source of truth for all capabilities (50 skills, 1-level duty folders)
    ├── 01-gov-skill-router/
    ├── 02-disc-solution-design-discovery/
    ├── 03-plan-implementation-planning/
    ├── 04-eng-universal-engineering-standards/
    ├── 05-back-system-architecture/
    ├── 06-ui-webapp-frontend-architecture/
    ├── 07-ops-git-worktree-isolation/
    ├── 08-work-read-only-side-question/
    └── ...
```

---

## How to Use Across AI Tools

### 1. Dynamic Project Linking (Recommended — Zero Drift)
Link all 50 skills and utility scripts into any target project under `.agents/` without copying files:
```bash
bash WEB-LLM-SKILLS/scripts/link-to-project.sh /path/to/your-project
```
This creates live symlinks `.agents/skills` -> `WEB-LLM-SKILLS/skills` and `.agents/scripts` -> `WEB-LLM-SKILLS/scripts` plus a compact `.agents/AGENTS.md` pointer so updates propagate automatically across Claude Code, Cursor, Antigravity, and Codex. Run with `--unlink` to detach cleanly.

### 2. In Cursor IDE
* **Reference Any Skill in Chat/Composer:** Type `@.agents/skills/<skill-folder>/SKILL.md` (or `@skills/<skill-folder>/SKILL.md` directly inside this repo).
* **Universal User Rule:** Add to Cursor User Rules:
  > *"Before executing any non-trivial task, check `.agents/skills/` and follow `.agents/skills/01-gov-skill-router/SKILL.md`."*

### 3. In Claude Code & Google Antigravity
* Both tools natively scan `.agents/skills/` and `skills/` one level deep and auto-activate `01-gov-skill-router`.

---

## Master Skills Directory (50 Canonical Skills)

### 01. Governance & Harness Ops (5)
* **[01-gov-skill-router](skills/01-gov-skill-router/SKILL.md)** `[Proactive Standard]` — Master autonomous router (two-tier decision matrix, trust boundary, floor guard, and output density baseline).
* **[01-gov-agent-harness-audit](skills/01-gov-agent-harness-audit/SKILL.md)** `[User Workflow]` — Auditing agent harness setups across 7 reliability/context/security dimensions plus model-tier routing.
* **[01-gov-repo-stack-onboarding](skills/01-gov-repo-stack-onboarding/SKILL.md)** `[User Workflow]` — Detecting repo stack manifests and producing a dry-run skills onboarding plan.
* **[01-gov-session-pattern-extractor](skills/01-gov-session-pattern-extractor/SKILL.md)** `[User Workflow]` — Extracting, overlap-auditing, and formatting reusable session patterns & portable instincts.
* **[01-gov-response-quality-evaluator](skills/01-gov-response-quality-evaluator/SKILL.md)** `[User Workflow]` — Scoring agent responses against a 5-axis rubric (accuracy, completeness, clarity, actionability, conciseness).

### 02. Discovery, Research & Specifications (5)
* **[02-disc-intent-elicitation](skills/02-disc-intent-elicitation/SKILL.md)** `[User Workflow]` — Interactive one-question-at-a-time requirements elicitation until ~95% confidence.
* **[02-disc-solution-design-discovery](skills/02-disc-solution-design-discovery/SKILL.md)** `[Router On-Demand]` — Divergent/convergent ideation (HMW, SCAMPER, 12-month pre-mortem), Socratic design discovery, and approved design docs.
* **[02-disc-specification-authoring](skills/02-disc-specification-authoring/SKILL.md)** `[User Workflow]` — Gated Phase 0 Capability Maps, Phase 1 Specifications, and Delta Specs under `docs/specs/`.
* **[02-disc-legacy-spec-extraction](skills/02-disc-legacy-spec-extraction/SKILL.md)** `[User Workflow]` — Reverse-engineering Requirement and Invariant specs from existing codebases.
* **[02-disc-official-docs-grounding](skills/02-disc-official-docs-grounding/SKILL.md)** `[Proactive Standard]` — Resolving current library/framework documentation via Context7 MCP (primary) and official vendor URLs (fallback).

### 03. Planning & Execution Orchestration (5)
* **[03-plan-implementation-planning](skills/03-plan-implementation-planning/SKILL.md)** `[User Workflow]` — Gated 70% confidence planning engine, risk assessment, PRD tracking, and `### Task N:` contract steps.
* **[03-plan-inline-plan-execution](skills/03-plan-inline-plan-execution/SKILL.md)** `[User Workflow]` — Single-session plan execution with shared `.agent-plans/` progress ledger and completion contract.
* **[03-plan-subagent-plan-execution](skills/03-plan-subagent-plan-execution/SKILL.md)** `[User Workflow]` — Sequential fresh subagents per plan task with two-stage spec & quality review.
* **[03-plan-quality-constraints-contract](skills/03-plan-quality-constraints-contract/SKILL.md)** `[User Workflow]` — Codifying project quality bars as `CONSTRAINTS.md` contracts enforced by `scripts/quality-gate.sh` and `scripts/floor-guard.sh`.
* **[03-plan-bounded-autonomous-loops](skills/03-plan-bounded-autonomous-loops/SKILL.md)** `[User Workflow]` — Managing bounded autonomous execution loops with `.agent-plans/` loop state, stop caps, and stall escalation.

### 04. Core Engineering, Testing & Verification (10)
* **[04-eng-universal-engineering-standards](skills/04-eng-universal-engineering-standards/SKILL.md)** `[Proactive Standard]` — Universal engineering invariants, multi-interpretation surfacing, Senior Engineer Simplicity Test, Anti-Bar-Lowering Floor Guard, and Anti-Sycophancy.
* **[04-eng-test-driven-development](skills/04-eng-test-driven-development/SKILL.md)** `[Proactive Standard]` — RED-GREEN-REFACTOR discipline, native runner/PM detection, coverage-gap closure (>=80%), and TDD evidence reporting.
* **[04-eng-browser-e2e-testing](skills/04-eng-browser-e2e-testing/SKILL.md)** `[User Workflow]` — End-to-end Playwright & Agent Browser journeys, Page Object Model, flake quarantine, and trace management.
* **[04-eng-pre-completion-verification](skills/04-eng-pre-completion-verification/SKILL.md)** `[Proactive Standard]` — Pre-completion gate across build, typecheck, lint, test coverage, secret scans, and git diffs.
* **[04-eng-code-and-pr-review](skills/04-eng-code-and-pr-review/SKILL.md)** `[Proactive Standard]` — Read-only polyglot code & PR review (>=80% confidence gate, HIGH/CRITICAL proof, simplicity check, formatter gate, silent-failure hunting).
* **[04-eng-review-feedback-triage](skills/04-eng-review-feedback-triage/SKILL.md)** `[Router On-Demand]` — Objective, non-defensive technical verification of code review feedback.
* **[04-eng-root-cause-debugging](skills/04-eng-root-cause-debugging/SKILL.md)** `[Proactive Standard]` — Falsification-ranked root-cause investigation and four-phase debugging without speculative fixes.
* **[04-eng-minimal-defect-patching](skills/04-eng-minimal-defect-patching/SKILL.md)** `[Router On-Demand]` — Minimal-diff defect remediation at the narrowest responsible layer with zero drive-by cleanup.
* **[04-eng-behavior-preserving-refactoring](skills/04-eng-behavior-preserving-refactoring/SKILL.md)** `[Router On-Demand]` — Behavior-preserving refactoring, code simplification, and tiered dead-code cleanup.
* **[04-eng-compiler-and-build-repair](skills/04-eng-compiler-and-build-repair/SKILL.md)** `[User Workflow]` — Polyglot incremental compiler/type-error resolution (TS, Go, Rust, Python, JVM) without masking warnings.

### 05. Backend, Data, Security & Performance (7)
* **[05-back-system-architecture](skills/05-back-system-architecture/SKILL.md)** `[Router On-Demand]` — Principal system architecture, domain boundaries, scalability, and ADRs.
* **[05-back-rest-api-contracts](skills/05-back-rest-api-contracts/SKILL.md)** `[Router On-Demand]` — REST API conventions: resource naming, status codes, pagination, filtering, error envelopes, and rate limiting.
* **[05-back-backend-service-patterns](skills/05-back-backend-service-patterns/SKILL.md)** `[Router On-Demand]` — Stack-agnostic backend architecture: layering, async safety, atomic transactions, caching/TTL/locks, durable queues, and container hygiene.
* **[05-back-relational-database-engineering](skills/05-back-relational-database-engineering/SKILL.md)** `[Router On-Demand]` — Relational database engineering: indexing, `EXPLAIN` query plans, cursor pagination, multi-tenant RLS isolation, pooling, and `SKIP LOCKED`.
* **[05-back-zero-downtime-migrations](skills/05-back-zero-downtime-migrations/SKILL.md)** `[Router On-Demand]` — Systematic zero-downtime API deprecation and schema migration workflows.
* **[05-back-application-security-audit](skills/05-back-application-security-audit/SKILL.md)** `[Router On-Demand]` — Stack-agnostic OWASP Top 10 checklist, secrets/SSRF/SQLi remediation, cloud infra security, and MCP/agent surface audits.
* **[05-back-performance-and-profiling](skills/05-back-performance-and-profiling/SKILL.md)** `[Router On-Demand]` — Latency reduction, memory profiling, query tuning, bundle optimization, and caching analysis.

### 06. Frontend, UI Craft, Accessibility & SEO (8)
* **[06-ui-webapp-frontend-architecture](skills/06-ui-webapp-frontend-architecture/SKILL.md)** `[Router On-Demand]` — SSR/SSG/ISR (websites) vs. CSR/SPA (webapps) split, 5-state Data Contract, Zero-LocalStorage law, and webapp shell ergonomics.
* **[06-ui-brand-website-craft](skills/06-ui-brand-website-craft/SKILL.md)** `[User Workflow]` — Trade-calibrated brand websites and webapps with 1440x900 single-screen geometry, palette/type libraries, anti-slop copy standards, and throttled native CDP visual verification.
* **[06-ui-conversion-landing-pages](skills/06-ui-conversion-landing-pages/SKILL.md)** `[Router On-Demand]` — Conversion-focused landing page structure, 1:1:1 intent law, proof, and objection handling.
* **[06-ui-responsive-layout-system](skills/06-ui-responsive-layout-system/SKILL.md)** `[Router On-Demand]` — Canonical responsive breakpoint geometry, mobile-first enhancement, container queries, and mobile ergonomics (44x44px touch / 16px input floors).
* **[06-ui-wcag-accessibility-architecture](skills/06-ui-wcag-accessibility-architecture/SKILL.md)** `[Router On-Demand]` — WCAG 2.2 AA accessibility architecture, semantic HTML, ARIA patterns, and keyboard focus audits.
* **[06-ui-technical-seo-and-cwv](skills/06-ui-technical-seo-and-cwv/SKILL.md)** `[Router On-Demand]` — Build-time SEO & crawlability (metadata, sitemaps, JSON-LD, CWV targets, `gtag.js` preservation — Next.js recommended for new public sites) and site audit checklist.
* **[06-ui-ui-visual-polish](skills/06-ui-ui-visual-polish/SKILL.md)** `[Router On-Demand]` — Stripping generic AI tells, visual bloat, and template chrome across 9 ordered craft passes (CC-BY-4.0).
* **[06-ui-adversarial-ui-edge-testing](skills/06-ui-adversarial-ui-edge-testing/SKILL.md)** `[User Workflow]` — Stress-testing UI layouts with adversarial edge-case data (long names, RTL, missing images, extreme overflows).

### 07. Diagnostics, Git & Ops (7)
* **[07-ops-codebase-execution-tracing](skills/07-ops-codebase-execution-tracing/SKILL.md)** `[User Workflow]` — Execution-path tracing, dependency mapping, and architecture discovery across existing repos.
* **[07-ops-architecture-codemaps-and-docs](skills/07-ops-architecture-codemaps-and-docs/SKILL.md)** `[User Workflow]` — Generating token-lean `docs/CODEMAPS/` architecture maps and syncing docs from real source files.
* **[07-ops-git-worktree-isolation](skills/07-ops-git-worktree-isolation/SKILL.md)** `[User Workflow]` — Creating isolated git worktrees cleanly with verified baseline tests.
* **[07-ops-branch-integration-closeout](skills/07-ops-branch-integration-closeout/SKILL.md)** `[User Workflow]` — Structured merge/PR/cleanup/discard completion workflow once tests pass.
* **[07-ops-github-pull-request](skills/07-ops-github-pull-request/SKILL.md)** `[User Workflow]` — Analyzing branch commits & templates to push clean, well-structured GitHub Pull Requests.
* **[07-ops-session-state-handoff](skills/07-ops-session-state-handoff/SKILL.md)** `[User Workflow]` — Saving/resuming evidence-backed Markdown session handoffs and managing git checkpoints.
* **[07-ops-open-source-release-audit](skills/07-ops-open-source-release-audit/SKILL.md)** `[User Workflow]` — Preparing private repositories for clean open-source release with secret sanitization and contributor docs.

### 08. Communication & Productivity Workflows (3)
* **[08-work-read-only-side-question](skills/08-work-read-only-side-question/SKILL.md)** `[User Workflow]` — Answering mid-task side questions read-only without derailing or losing active workflow state.
* **[08-work-technical-doc-coauthoring](skills/08-work-technical-doc-coauthoring/SKILL.md)** `[User Workflow]` — Three-stage collaborative document drafting with blind-spot reader verification.
* **[08-work-engineering-status-comms](skills/08-work-engineering-status-comms/SKILL.md)** `[User Workflow]` — 3P status updates, incident reports, engineering memos, and leadership briefings.

---

## Skill Intake & Quality Guidelines

1. **Selective Cherry-Picking (Zero Bloat):**
   Never bulk-copy external repositories. Maintain a curated, non-overlapping core where every added skill contributes a genuinely distinct capability.
2. **Stack-Open Core & Web/Next.js Preset:**
   Keep engineering rules general so models adapt naturally to any repository stack (using `02-disc-official-docs-grounding` for live API syntax), paired with opinionated web/Next.js/Tailwind presets inside `06-ui-*` when building web interfaces.
3. **Immutability, Openness & Safety First:**
   Keep base standards general and adaptable across stacks; enforce zero hardcoded credentials, schema validation at trust boundaries, and immutable data flow.
4. **Token Density & Progressive Disclosure:**
   Keep `SKILL.md` entrypoints focused and clean (<~300–500 lines), offloading deep specifications or large examples into `references/`. Keep formatting crisp and ASCII-safe (`[PASS]`, `[FAIL]`, `[GOOD]`, `[BAD]`).
5. **Strict Commit Governance (Zero Auto-Commits):**
   AI assistants may prepare, validate, and summarize changes, but **MUST NEVER run `git commit` automatically**. Present exact verification results and suggested commit details for the human developer to review and commit manually.

---

## License & Third-Party Attribution

This repository is licensed under the [MIT License](LICENSE).

- **MIT License:** Core repository standards and engineering/workflow skills.
- **CC-BY-4.0:** `06-ui-ui-visual-polish` adapted from Damir Sokolovsky's `unslop` specification (attribution preserved in [SKILL.md](skills/06-ui-ui-visual-polish/SKILL.md)).
