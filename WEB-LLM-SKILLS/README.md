# Stack-Open Web & Software Engineering Skill Collection (`WEB-LLM-SKILLS`)

> A curated, high-density collection of language-agnostic engineering standards, architecture patterns, workflow protocols, and specialist skills for AI coding assistants (**Cursor IDE**, **Claude Code**, **Google Antigravity**, and **Codex**).

* **Zero Dependencies (Terminal-Only):** Pure Markdown skills plus centralized POSIX/Bash utilities in `scripts/` (with `jq` / `python3` stdlib fallback where JSON parsing is required). No `node_modules`, no Node.js runtime scripts, and no background daemons.
* **Duty-Based 1-Level Taxonomy:** Every capability lives as a clean, non-overlapping `SKILL.md` package under `skills/<domain>-<duty>/`, preserving 100% 1-level auto-discovery compatibility across AI coding harnesses.
* **Two-Tier Autonomous Progressive Loading:** Keep `6` universal guardrails (`proactive-model`) active at startup while the AI assistant autonomously matches your natural prompt to specialist (`on-demand`) or workflow (`user-workflow`) skills just-in-time -- zero memorization or manual tags required.
* **Stack-Open Core + Opinionated Web Preset:** Base coding standards define clean, general engineering logic once (`04-eng-universal-engineering-standards`) so models adapt naturally to the repository's active stack, paired with deep opt-in playbooks when working in web/Next.js/Tailwind or persistence layers.
* **Invocation Clarity:** Every skill declares `metadata.invocation` as **`[Proactive Standard]`** (`proactive-model`, Tier 1 always active), **`[On-Demand]`** (`on-demand`, Tier 2 autonomously loaded on demand), or **`[User Workflow]`** (`user-workflow`, multi-step playbooks triggered explicitly or when relevant).

---

## Quick Integration

Install this skill collection into any target project using the command for your AI coding tool:

### Claude Code (`.claude/` -- Live Symlinks)

**Run directly inside your project root** (copy & paste -- defaults to current directory):

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/link-claude.sh
```

**Or target a specific project path from anywhere:**

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/link-claude.sh /path/to/your-target-project
```

* Sets up `.claude/skills/` -> symlinked to `WEB-LLM-SKILLS/skills/` (live updates propagate with zero drift).
* Sets up `.claude/scripts/` -> symlinked to `WEB-LLM-SKILLS/scripts/` (enforces floor guards, diff builders, and quality gates).
* *To detach cleanly later, run `bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/link-claude.sh --unlink` inside your project root (or append `/path/to/your-target-project`).*

### Antigravity & Codex (`.agents/` -- Direct Local Copy, No Symlinks)

**Run directly inside your project root** (copy & paste -- defaults to current directory):

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/copy-agents.sh
```

**Or target a specific project path from anywhere:**

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/copy-agents.sh /path/to/your-target-project
```

* Sets up `.agents/skills/` and `.agents/scripts/` as full local copies (no symlinks; skips `.DS_Store`; re-running refreshes cleanly and removes stale files).
* Generates a project-local `.agents/skills.json` manifest listing all copied skills in `include_only` so Antigravity reliably loads all 36/36 (Codex ignores `.agents/skills.json`).
* *To uninstall cleanly later (removing `.agents/skills`, `.agents/scripts`, and `.agents/skills.json`), run `bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/copy-agents.sh --uninstall` inside your project root (or append `/path/to/your-target-project`).*

---

## Quick Navigation & Structure

```text
WEB-LLM-SKILLS/
|-- README.md       # Master catalog (all 36 skills), usage guides & intake governance
|-- LICENSE         # MIT License (with CC-BY-4.0 notice for 06-ui-ui-visual-polish)
|-- scripts/        # Centralized pure Bash/POSIX utilities (zero JS)
|   |-- plan-repo.sh
|   |-- plan-workspace.sh
|   |-- extract-task-brief.sh
|   |-- build-review-diff.sh
|   |-- task-start.sh
|   |-- task-done.sh
|   |-- quality-gate.sh
|   |-- floor-guard.sh
|   |-- find-test-polluter.sh
|   |-- link-claude.sh
|   `-- copy-agents.sh
`-- skills/         # Single source of truth for all capabilities (36 skills, 1-level duty folders)
    |-- 02-disc-solution-design-discovery/
    |-- 04-eng-universal-engineering-standards/
    |-- 05-back-system-architecture/
    |-- 06-ui-webapp-frontend-architecture/
    |-- 08-work-read-only-side-question/
    `-- ...
```

---

## How to Use Across AI Tools

### 1. Project Installation Commands
Install all 36 skills and utility scripts into any target project using the script matching your tool (omit the path when running directly inside your project root):
```bash
# Claude Code (.claude/ -- live symlinks; detach with --unlink)
bash WEB-LLM-SKILLS/scripts/link-claude.sh [/path/to/your-project]

# Antigravity & Codex (.agents/ -- full direct local copy, no symlinks; remove with --uninstall)
bash WEB-LLM-SKILLS/scripts/copy-agents.sh [/path/to/your-project]
```
`link-claude.sh` creates live symlinks `.claude/skills` -> `WEB-LLM-SKILLS/skills` and `.claude/scripts` -> `WEB-LLM-SKILLS/scripts` so updates propagate automatically. `copy-agents.sh` writes standalone local directories under `.agents/skills` and `.agents/scripts` (skipping `.DS_Store`) plus a project-local `.agents/skills.json` manifest (used by Antigravity for reliable 36/36 loading and ignored by Codex), and re-running it refreshes cleanly and removes stale files.

### 2. In Cursor IDE
* **Reference Any Skill in Chat/Composer:** Type `@.agents/skills/<skill-folder>/SKILL.md` or `@.claude/skills/<skill-folder>/SKILL.md` (or `@skills/<skill-folder>/SKILL.md` directly inside this repo).
* **Universal User Rule (Skills + Auto-Clarity Chat Mode):** Add to Cursor / Claude Code / Antigravity User Rules:
  > *"Before executing any non-trivial task, check `.claude/skills/` or `.agents/skills/` and load the matching specialist `SKILL.md`. Default chat replies to terse, high-signal bullets/fragments with zero filler (keeping exact paths, symbols, commands, and errors), but expand to full clear prose for plans, specs, `SKILL.md`/docs authoring, security/irreversible warnings, technical dissent, required structured reports/menus, and whenever the user asks to explain or requests `normal mode`."*

### 3. In Claude Code, Google Antigravity & Codex
* **Claude Code** natively scans `.claude/skills/` (symlinked via `link-claude.sh`) and `skills/` one level deep.
* **Google Antigravity & Codex** natively scan `.agents/skills/` (direct local copies via `copy-agents.sh`) and `skills/` one level deep. `copy-agents.sh` also emits `.agents/skills.json` with `include_only` so Antigravity loads all 36/36 skills reliably while Codex scans `.agents/skills/` directly and ignores `.agents/skills.json`.
* Each tool auto-activates matching skills from their `name` and `description`.

### 4. Optional Tier-1 Headless Browser (`obscura` CLI)
* `WEB-LLM-SKILLS` remains 100% zero-dependency, but [02-disc-official-docs-grounding](skills/02-disc-official-docs-grounding/SKILL.md), [04-eng-browser-e2e-testing](skills/04-eng-browser-e2e-testing/SKILL.md), and [06-ui-technical-seo-and-cwv](skills/06-ui-technical-seo-and-cwv/SKILL.md) prefer `obscura` when available on `$PATH` **or** via the workspace bundle at `--resources--/core-tools/obscura/` (else install from GitHub Releases / `cargo install`) for fast docs/DOM/SSR checks before escalating to Chromium/Playwright (`obscura mcp` is optional). `scripts/link-claude.sh` and `scripts/copy-agents.sh` detect both locations.

---

## Master Skills Directory (36 Canonical Skills)

### 01. Governance & Harness Ops (1)
* **[01-gov-session-pattern-extractor](skills/01-gov-session-pattern-extractor/SKILL.md)** `[User Workflow]` -- Extracting, overlap-auditing, and formatting reusable session patterns & portable instincts.

### 02. Discovery, Research & Specifications (5)
* **[02-disc-intent-elicitation](skills/02-disc-intent-elicitation/SKILL.md)** `[User Workflow]` -- Interactive one-question-at-a-time requirements elicitation until ~95% confidence.
* **[02-disc-solution-design-discovery](skills/02-disc-solution-design-discovery/SKILL.md)** `[On-Demand]` -- Divergent/convergent ideation (HMW, SCAMPER, 12-month pre-mortem), Socratic design discovery, and approved design docs.
* **[02-disc-specification-authoring](skills/02-disc-specification-authoring/SKILL.md)** `[User Workflow]` -- Gated Phase 0 Capability Maps, Phase 1 Specifications, and Delta Specs under `docs/specs/`.
* **[02-disc-legacy-spec-extraction](skills/02-disc-legacy-spec-extraction/SKILL.md)** `[User Workflow]` -- Reverse-engineering Requirement and Invariant specs from existing codebases.
* **[02-disc-official-docs-grounding](skills/02-disc-official-docs-grounding/SKILL.md)** `[Proactive Standard]` -- Resolving current library/framework documentation via Context7 MCP (primary) and official vendor URLs (fallback).

### 03. Planning & Execution Orchestration (1)
* **[03-plan-execution](skills/03-plan-execution/SKILL.md)** `[User Workflow]` -- Unified task-by-task plan execution loop (supporting single-session and delegated runs) with `.agent-plans/` briefs, test-gated `progress.md` ledger, and final diff review.

### 04. Core Engineering, Testing & Verification (11)
* **[04-eng-universal-engineering-standards](skills/04-eng-universal-engineering-standards/SKILL.md)** `[Proactive Standard]` -- Universal engineering invariants, multi-interpretation surfacing, Senior Engineer Simplicity Test, Anti-Bar-Lowering Floor Guard, and Anti-Sycophancy.
* **[04-eng-test-driven-development](skills/04-eng-test-driven-development/SKILL.md)** `[Proactive Standard]` -- RED-GREEN-REFACTOR discipline, native runner/PM detection, coverage-gap closure (>=80%), and TDD evidence reporting.
* **[04-eng-browser-e2e-testing](skills/04-eng-browser-e2e-testing/SKILL.md)** `[User Workflow]` -- End-to-end Obscura (Tier-1 CLI/CDP) and Playwright (Tier-2 Chromium) journeys, Page Object Model, flake quarantine, and trace management.
* **[04-eng-pre-completion-verification](skills/04-eng-pre-completion-verification/SKILL.md)** `[Proactive Standard]` -- Pre-completion gate across build, typecheck, lint, test coverage, secret scans, and git diffs.
* **[04-eng-code-and-pr-review](skills/04-eng-code-and-pr-review/SKILL.md)** `[Proactive Standard]` -- Read-only polyglot code & PR review (>=80% confidence gate, HIGH/CRITICAL proof, simplicity check, formatter check, silent-failure hunting).
* **[04-eng-review-feedback-triage](skills/04-eng-review-feedback-triage/SKILL.md)** `[On-Demand]` -- Objective, non-defensive technical verification of code review feedback.
* **[04-eng-root-cause-debugging](skills/04-eng-root-cause-debugging/SKILL.md)** `[Proactive Standard]` -- Falsification-ranked root-cause investigation and four-phase debugging without speculative fixes.
* **[04-eng-minimal-defect-patching](skills/04-eng-minimal-defect-patching/SKILL.md)** `[On-Demand]` -- Minimal-diff defect remediation at the narrowest responsible layer with zero drive-by cleanup.
* **[04-eng-behavior-preserving-refactoring](skills/04-eng-behavior-preserving-refactoring/SKILL.md)** `[On-Demand]` -- Behavior-preserving refactoring, code simplification, and tiered dead-code cleanup.
* **[04-eng-compiler-and-build-repair](skills/04-eng-compiler-and-build-repair/SKILL.md)** `[User Workflow]` -- Polyglot incremental compiler/type-error resolution (TS, Go, Rust, Python, JVM) without masking warnings.
* **[04-eng-quality-constraints-contract](skills/04-eng-quality-constraints-contract/SKILL.md)** `[User Workflow]` -- Codifying project quality bars as `CONSTRAINTS.md` contracts enforced by `scripts/quality-gate.sh` and `scripts/floor-guard.sh`.

### 05. Backend, Data, Security & Performance (7)
* **[05-back-system-architecture](skills/05-back-system-architecture/SKILL.md)** `[On-Demand]` -- Principal system architecture, domain boundaries, scalability, and ADRs.
* **[05-back-rest-api-contracts](skills/05-back-rest-api-contracts/SKILL.md)** `[On-Demand]` -- REST API conventions: resource naming, status codes, pagination, filtering, error envelopes, and rate limiting.
* **[05-back-backend-service-patterns](skills/05-back-backend-service-patterns/SKILL.md)** `[On-Demand]` -- Stack-agnostic backend architecture: layering, async safety, atomic transactions, caching/TTL/locks, durable queues, and container hygiene.
* **[05-back-relational-database-engineering](skills/05-back-relational-database-engineering/SKILL.md)** `[On-Demand]` -- Relational database engineering: indexing, `EXPLAIN` query plans, cursor pagination, multi-tenant RLS isolation, pooling, and `SKIP LOCKED`.
* **[05-back-zero-downtime-migrations](skills/05-back-zero-downtime-migrations/SKILL.md)** `[On-Demand]` -- Systematic zero-downtime API deprecation and schema migration workflows.
* **[05-back-application-security-audit](skills/05-back-application-security-audit/SKILL.md)** `[On-Demand]` -- Stack-agnostic OWASP Top 10 checklist, secrets/SSRF/SQLi remediation, cloud infra security, and MCP/agent surface audits.
* **[05-back-performance-and-profiling](skills/05-back-performance-and-profiling/SKILL.md)** `[On-Demand]` -- Backend latency reduction, memory/CPU/event-loop profiling, SQL query tuning, concurrency bounds, and caching analysis.

### 06. Frontend, UI Craft, Accessibility & SEO (7)
* **[06-ui-webapp-frontend-architecture](skills/06-ui-webapp-frontend-architecture/SKILL.md)** `[On-Demand]` -- SSR/SSG/ISR (websites) vs. CSR/SPA (webapps) split, 5-state Data Contract, Zero-LocalStorage law, React render optimization, and webapp shell ergonomics.
* **[06-ui-brand-website-craft](skills/06-ui-brand-website-craft/SKILL.md)** `[User Workflow]` -- Brand/marketing sites with shared anti-AI tells contract, default Set B Part 2 hero + Part 3 sections for every trade, one type family / two text colours / one accent (serif, cream, diagrams, glow brief-only), palette/type libraries, and throttled native CDP verification.
* **[06-ui-conversion-landing-pages](skills/06-ui-conversion-landing-pages/SKILL.md)** `[On-Demand]` -- Conversion strategy + 1:1:1 intent law on the same Part 2-3 structure and anti-AI contract (no default scroll reveals / opacity taglines / 3-up icon cards).
* **[06-ui-responsive-layout-system](skills/06-ui-responsive-layout-system/SKILL.md)** `[On-Demand]` -- Canonical responsive breakpoint geometry, mobile-first enhancement, container queries, and mobile ergonomics (44x44px touch / 16px input floors).
* **[06-ui-wcag-accessibility-architecture](skills/06-ui-wcag-accessibility-architecture/SKILL.md)** `[On-Demand]` -- WCAG 2.2 AA accessibility architecture, semantic HTML, ARIA patterns, and keyboard focus audits.
* **[06-ui-technical-seo-and-cwv](skills/06-ui-technical-seo-and-cwv/SKILL.md)** `[On-Demand]` -- Build-time SEO & crawlability (metadata, sitemaps, JSON-LD), Core Web Vitals & JS bundle profiling, analytics preservation, and site audit checklist.
* **[06-ui-ui-visual-polish](skills/06-ui-ui-visual-polish/SKILL.md)** `[On-Demand]` -- Stripping generic AI tells across 9 ordered craft passes; marketing surfaces defer to the shared Set A/B contract + Part 2-3 defaults (CC-BY-4.0).

### 07. Diagnostics, Git & Ops (3)
* **[07-ops-codebase-execution-tracing](skills/07-ops-codebase-execution-tracing/SKILL.md)** `[User Workflow]` -- Execution-path tracing, dependency mapping, and architecture discovery across existing repos.
* **[07-ops-architecture-codemaps-and-docs](skills/07-ops-architecture-codemaps-and-docs/SKILL.md)** `[User Workflow]` -- Generating token-lean `docs/CODEMAPS/` architecture maps and syncing docs from real source files.
* **[07-ops-session-state-handoff](skills/07-ops-session-state-handoff/SKILL.md)** `[User Workflow]` -- Saving/resuming evidence-backed Markdown session handoffs and managing git checkpoints.

### 08. Communication & Productivity Workflows (1)
* **[08-work-read-only-side-question](skills/08-work-read-only-side-question/SKILL.md)** `[User Workflow]` -- Answering mid-task side questions read-only without derailing or losing active workflow state.

---

## Skill Intake & Quality Guidelines

1. **Selective Cherry-Picking (Zero Bloat):**
   Never bulk-copy external repositories. Maintain a curated, non-overlapping core where every added skill contributes a genuinely distinct capability.
2. **Stack-Open Core & Web/Next.js Preset:**
   Keep engineering rules general so models adapt naturally to any repository stack (using `02-disc-official-docs-grounding` for live API syntax), paired with opinionated web/Next.js/Tailwind presets inside `06-ui-*` when building web interfaces.
3. **Immutability, Openness & Safety First:**
   Keep base standards general and adaptable across stacks; enforce zero hardcoded credentials, schema validation at trust boundaries, and immutable data flow.
4. **Token Density & Progressive Disclosure:**
   Keep `SKILL.md` entrypoints focused and clean (<~300 lines / <=1,650 words), offloading deep specifications or large examples into `references/`. Keep formatting crisp and ASCII-safe (`[PASS]`, `[FAIL]`, `[GOOD]`, `[BAD]`).
5. **Strict Git Governance (Zero Auto Git Mutation):**
   AI assistants may prepare, validate, and summarize changes, but **MUST NEVER** create/switch branches, add worktrees, commit, push, or open PRs unless the user explicitly authorized that action in this session. Staying on `main`/`master` with uncommitted edits is a valid default. Present exact verification results and suggested commit details for the human developer to review and commit manually.

---

## License & Third-Party Attribution

This repository is licensed under the [MIT License](LICENSE).

- **MIT License:** Core repository standards and engineering/workflow skills.
- **CC-BY-4.0:** `06-ui-ui-visual-polish` adapted from Damir Sokolovsky's `unslop` specification (attribution preserved in [SKILL.md](skills/06-ui-ui-visual-polish/SKILL.md)).
