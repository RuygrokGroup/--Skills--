# Stack-Open Web & Software Engineering Skill Collection (`WEB-LLM-SKILLS`)

> A curated, high-density collection of language-agnostic engineering standards, architecture patterns, workflow protocols, and specialist skills for AI coding assistants (**Cursor IDE**, **Claude Code**, **Google Antigravity**, and **Codex**).

The collection combines portable Markdown skills with Bash utilities. Installation needs Bash and standard command-line tools. Some engineering utilities use `jq` or Python 3 for JSON. Obscura is optional.

## Quick Integration

Run the command for your agent from the target project root. Append a quoted project path to install from elsewhere.

### Antigravity and Codex

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/copy-agents.sh
```

This installs **`AGENTS.md` in the project root** and standalone copies in `.agents/skills/` and `.agents/scripts/`. Reinstalling refreshes the managed files, including local edits to those files. Use `--uninstall` to remove them and the managed instructions.

### Claude Code

```bash
bash /Users/alexanderruygrok/Developer/--Skills--/WEB-LLM-SKILLS/scripts/link-claude.sh
```

This installs **`CLAUDE.md` in the project root** and individual live links under `.claude/skills/` and `.claude/scripts/`. Edits to linked resources propagate immediately. Rerun the command for new or retired skills, scripts and root instructions. Use `--unlink` to remove managed links and instructions.

### Existing projects and upgrades

Both commands accept an optional project directory after the flag. For example, from the Skills workspace:

```bash
bash WEB-LLM-SKILLS/scripts/copy-agents.sh "/path/to/project"
bash WEB-LLM-SKILLS/scripts/link-claude.sh "/path/to/project"
```

- Each installation keeps a `.web-llm-skills.manifest` under its own hidden directory. Keep it with the installation. Refresh removes retired managed files. Untracked project resources remain in place.
- Create project skills in a separate, uniquely named directory at `.agents/skills/<name>/SKILL.md` or `.claude/skills/<name>/SKILL.md`. Never edit through a shared link for project-only changes.
- Name collisions, unexpected links and malformed manifests stop the operation. For a confirmed older Web copy without a manifest, review existing files first. The one-time `copy-agents.sh --adopt-legacy` option replaces matching paths, including local edits. Existing whole-directory links pointing to this collection migrate on reinstall.
- The installer stages files and rolls back failed changes. If interrupted with `.web-llm-skills.install` still present, review its backups before retrying.
- The two installations can coexist. Each manages only its own root file and installation paths. Neither creates `GEMINI.md`.
- Existing root instructions stay in place. The installer appends or refreshes a section between `WEB-LLM-SKILLS` HTML comments. Keep project-specific edits outside it. Removal deletes the root file only when the managed block was its sole content.
- Conflicting markers or a symlinked instruction file stop installation before changes. Resolve the conflict in the project and rerun the installer.
- Start a fresh agent session after installation to pick up new instructions.

### How skills activate

The root file tells agents to apply engineering standards before coding and verify completed changes. For the other tasks it names the relevant skills, including debugging, test-driven development, API research, code review and browser testing. Read only matching `SKILL.md` files and their relevant references.

Skill names and descriptions support automatic selection. Some clients expose only names initially. The `metadata.invocation` labels are repository classifications checked by our validator. They do not force automatic loading or restrict manual use.

| Classification | Intended use |
|---|---|
| `proactive-model` | Apply the standard when its engineering stage is reached. |
| `on-demand` | Select the specialist when its domain matches the request. |
| `user-workflow` | Follow a dedicated workflow when requested or clearly applicable. |

For example, a flaky login test calls for root-cause debugging and browser testing. A review of a pull request calls for read-only code review. A request to polish a dashboard calls for UI visual polish. Agents can also open a skill directly at `.agents/skills/<name>/SKILL.md` or `.claude/skills/<name>/SKILL.md`, including through Cursor file references.

### Obscura browser audit

Both installers check the CLI on `$PATH`, its version, the adjacent `obscura-worker` executable and an offline HTML-to-text smoke test. If the CLI fails, the installer tries the sibling `--resources--/core-tools/obscura/obscura` bundle or the binary specified by `OBSCURA_BUNDLED_PATH`. Keep the bundled CLI and worker together. The smoke test checks DOM rendering only.

The installer copies the verified CLI and adjacent worker into `.agents/.web-llm-skills-local/` or `.claude/.web-llm-skills-local/` and tests the copy offline. Each directory has its own Git ignore file. The current Apple Silicon pair totals about 136 MiB per installation, with copy-on-write cloning where supported on macOS. Refresh removes the old managed `.web-llm-skills.obscura` path hint. Keep the portable ownership manifest alongside copied skills. After cloning a project, rerun the installer on each machine to populate its local browser.

From a trusted project run `bash .agents/scripts/resolve-obscura.sh` or `bash .claude/scripts/resolve-obscura.sh`. The resolver checks PATH, any explicit `OBSCURA_BUNDLED_PATH`, then the local copy. It prints only a verified executable path on stdout. It does not change permissions, shell configuration or sandbox settings. If the sandbox prohibits execution or required network access, use the appropriate fallback. Obscura remains optional.

Prefer Obscura for DOM interactions, SSR, asset checks and lightweight browser journeys. Use a full browser directly for rendering fidelity, WebGL, performance measurements, traces or cross-browser coverage. Playwright can also drive Obscura over CDP. See [browser testing](skills/eng-browser-e2e-testing/SKILL.md) and [CLI examples](skills/eng-browser-e2e-testing/references/obscura-patterns.md).

## Verification

From the workspace root run `bash ./--resources--/tests/run-all.sh WEB-LLM-SKILLS`. QA uses Python 3 plus PyYAML or Ruby's YAML library. The installers remain Bash-only. The suite exercises disposable projects, rollback, scanner results, link integrity, frontmatter, template routing and shared UI references.

For checks in an installed project, use the scripts in the relevant agent directory. `scan-source.sh` reports matching filenames with values withheld. Exit 0 means no matches, 1 means review required and 2 means incomplete. `quality-gate.sh` accepts one JSON document per report, including a single array of axe pages. Invalid scanner output exits 2.

## Quick Navigation & Structure

```text
WEB-LLM-SKILLS/
|-- README.md       # Master catalog (all 36 skills), usage guides & intake governance
|-- LICENSE         # MIT License (with CC-BY-4.0 notice for ui-ui-visual-polish)
|-- templates/      # AGENTS.md and CLAUDE.md for target project roots
|-- scripts/        # Bash/POSIX utilities
|   |-- lib/install.bash
|   |-- resolve-obscura.sh
|   |-- scan-source.sh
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
    |-- disc-solution-design-discovery/
    |-- eng-universal-engineering-standards/
    |-- back-system-architecture/
    |-- ui-webapp-frontend-architecture/
    |-- work-read-only-side-question/
    `-- ...
```

---

## Master Skills Directory (36 Canonical Skills)

### 01. Governance & Harness Ops (1)
* **[gov-session-pattern-extractor](skills/gov-session-pattern-extractor/SKILL.md)** `[User Workflow]` -- Extracting, overlap-auditing, and formatting reusable session patterns & portable instincts.

### 02. Discovery, Research & Specifications (5)
* **[disc-intent-elicitation](skills/disc-intent-elicitation/SKILL.md)** `[User Workflow]` -- Interactive one-question-at-a-time requirements elicitation until ~95% confidence.
* **[disc-solution-design-discovery](skills/disc-solution-design-discovery/SKILL.md)** `[On-Demand]` -- Divergent/convergent ideation (HMW, SCAMPER, 12-month pre-mortem), Socratic design discovery, and approved design docs.
* **[disc-specification-authoring](skills/disc-specification-authoring/SKILL.md)** `[User Workflow]` -- Gated Phase 0 Capability Maps, Phase 1 Specifications, and Delta Specs under `docs/specs/`.
* **[disc-legacy-spec-extraction](skills/disc-legacy-spec-extraction/SKILL.md)** `[User Workflow]` -- Reverse-engineering Requirement and Invariant specs from existing codebases.
* **[disc-official-docs-grounding](skills/disc-official-docs-grounding/SKILL.md)** `[Proactive Standard]` -- Resolving current library/framework documentation via Context7 MCP (primary) and official vendor URLs (fallback).

### 03. Planning & Execution Orchestration (1)
* **[plan-execution](skills/plan-execution/SKILL.md)** `[User Workflow]` -- Unified task-by-task plan execution loop (supporting single-session and delegated runs) with `.agent-plans/` briefs, test-gated `progress.md` ledger, and final diff review.

### 04. Core Engineering, Testing & Verification (11)
* **[eng-universal-engineering-standards](skills/eng-universal-engineering-standards/SKILL.md)** `[Proactive Standard]` -- Universal engineering invariants, multi-interpretation surfacing, Senior Engineer Simplicity Test, Anti-Bar-Lowering Floor Guard, and Anti-Sycophancy.
* **[eng-test-driven-development](skills/eng-test-driven-development/SKILL.md)** `[Proactive Standard]` -- RED-GREEN-REFACTOR discipline, native runner/PM detection, coverage-gap closure (>=80%), and TDD evidence reporting.
* **[eng-browser-e2e-testing](skills/eng-browser-e2e-testing/SKILL.md)** `[User Workflow]` -- End-to-end Obscura (Tier-1 CLI/CDP) and Playwright (Tier-2 Chromium) journeys, Page Object Model, flake quarantine, and trace management.
* **[eng-pre-completion-verification](skills/eng-pre-completion-verification/SKILL.md)** `[Proactive Standard]` -- Pre-completion gate across build, typecheck, lint, test coverage, secret scans, and git diffs.
* **[eng-code-and-pr-review](skills/eng-code-and-pr-review/SKILL.md)** `[Proactive Standard]` -- Read-only polyglot code & PR review (>=80% confidence gate, HIGH/CRITICAL proof, simplicity check, formatter check, silent-failure hunting).
* **[eng-review-feedback-triage](skills/eng-review-feedback-triage/SKILL.md)** `[On-Demand]` -- Objective, non-defensive technical verification of code review feedback.
* **[eng-root-cause-debugging](skills/eng-root-cause-debugging/SKILL.md)** `[Proactive Standard]` -- Falsification-ranked root-cause investigation and four-phase debugging without speculative fixes.
* **[eng-minimal-defect-patching](skills/eng-minimal-defect-patching/SKILL.md)** `[On-Demand]` -- Minimal-diff defect remediation at the narrowest responsible layer with zero drive-by cleanup.
* **[eng-behavior-preserving-refactoring](skills/eng-behavior-preserving-refactoring/SKILL.md)** `[On-Demand]` -- Behavior-preserving refactoring, code simplification, and tiered dead-code cleanup.
* **[eng-compiler-and-build-repair](skills/eng-compiler-and-build-repair/SKILL.md)** `[User Workflow]` -- Polyglot incremental compiler/type-error resolution (TS, Go, Rust, Python, JVM) without masking warnings.
* **[eng-quality-constraints-contract](skills/eng-quality-constraints-contract/SKILL.md)** `[User Workflow]` -- Codifying project quality bars as `CONSTRAINTS.md` contracts enforced by `scripts/quality-gate.sh` and `scripts/floor-guard.sh`.

### 05. Backend, Data, Security & Performance (7)
* **[back-system-architecture](skills/back-system-architecture/SKILL.md)** `[On-Demand]` -- Principal system architecture, domain boundaries, scalability, and ADRs.
* **[back-rest-api-contracts](skills/back-rest-api-contracts/SKILL.md)** `[On-Demand]` -- REST API conventions: resource naming, status codes, pagination, filtering, error envelopes, and rate limiting.
* **[back-backend-service-patterns](skills/back-backend-service-patterns/SKILL.md)** `[On-Demand]` -- Stack-agnostic backend architecture: layering, async safety, atomic transactions, caching/TTL/locks, durable queues, and container hygiene.
* **[back-relational-database-engineering](skills/back-relational-database-engineering/SKILL.md)** `[On-Demand]` -- Relational database engineering: indexing, `EXPLAIN` query plans, cursor pagination, multi-tenant RLS isolation, pooling, and `SKIP LOCKED`.
* **[back-zero-downtime-migrations](skills/back-zero-downtime-migrations/SKILL.md)** `[On-Demand]` -- Systematic zero-downtime API deprecation and schema migration workflows.
* **[back-application-security-audit](skills/back-application-security-audit/SKILL.md)** `[On-Demand]` -- Stack-agnostic OWASP Top 10 checklist, secrets/SSRF/SQLi remediation, cloud infra security, and MCP/agent surface audits.
* **[back-performance-and-profiling](skills/back-performance-and-profiling/SKILL.md)** `[On-Demand]` -- Backend latency reduction, memory/CPU/event-loop profiling, SQL query tuning, concurrency bounds, and caching analysis.

### 06. Frontend, UI Craft, Accessibility & SEO (7)
* **[ui-webapp-frontend-architecture](skills/ui-webapp-frontend-architecture/SKILL.md)** `[On-Demand]` -- SSR/SSG/ISR (websites) vs. CSR/SPA (webapps) split, 5-state Data Contract, Zero-LocalStorage law, React render optimization, and webapp shell ergonomics.
* **[ui-brand-website-craft](skills/ui-brand-website-craft/SKILL.md)** `[User Workflow]` -- Brand/marketing sites with shared anti-AI tells contract, default Set B Part 2 hero + Part 3 sections for every trade, one type family / two text colours / one accent (serif, cream, diagrams, glow brief-only), palette/type libraries, and throttled native CDP verification.
* **[ui-conversion-landing-pages](skills/ui-conversion-landing-pages/SKILL.md)** `[On-Demand]` -- Conversion strategy + 1:1:1 intent law on the same Part 2-3 structure and anti-AI contract (no default scroll reveals / opacity taglines / 3-up icon cards).
* **[ui-responsive-layout-system](skills/ui-responsive-layout-system/SKILL.md)** `[On-Demand]` -- Canonical responsive breakpoint geometry, mobile-first enhancement, container queries, and mobile ergonomics (44x44px touch / 16px input floors).
* **[ui-wcag-accessibility-architecture](skills/ui-wcag-accessibility-architecture/SKILL.md)** `[On-Demand]` -- WCAG 2.2 AA accessibility architecture, semantic HTML, ARIA patterns, and keyboard focus audits.
* **[ui-technical-seo-and-cwv](skills/ui-technical-seo-and-cwv/SKILL.md)** `[On-Demand]` -- Build-time SEO & crawlability (metadata, sitemaps, JSON-LD), Core Web Vitals & JS bundle profiling, analytics preservation, and site audit checklist.
* **[ui-ui-visual-polish](skills/ui-ui-visual-polish/SKILL.md)** `[On-Demand]` -- Stripping generic AI tells across 9 ordered craft passes; marketing surfaces defer to the shared Set A/B contract + Part 2-3 defaults (CC-BY-4.0).

### 07. Diagnostics, Git & Ops (3)
* **[ops-codebase-execution-tracing](skills/ops-codebase-execution-tracing/SKILL.md)** `[User Workflow]` -- Execution-path tracing, dependency mapping, and architecture discovery across existing repos.
* **[ops-architecture-codemaps-and-docs](skills/ops-architecture-codemaps-and-docs/SKILL.md)** `[User Workflow]` -- Generating token-lean `docs/CODEMAPS/` architecture maps and syncing docs from real source files.
* **[ops-session-state-handoff](skills/ops-session-state-handoff/SKILL.md)** `[User Workflow]` -- Saving/resuming evidence-backed Markdown session handoffs and managing git checkpoints.

### 08. Communication & Productivity Workflows (1)
* **[work-read-only-side-question](skills/work-read-only-side-question/SKILL.md)** `[User Workflow]` -- Answering mid-task side questions read-only without derailing or losing active workflow state.

---

## Skill Intake & Quality Guidelines

1. **Selective Cherry-Picking (Zero Bloat):**
   Never bulk-copy external repositories. Maintain a curated, non-overlapping core where every added skill contributes a genuinely distinct capability.
2. **Stack-Open Core & Web/Next.js Preset:**
   Keep engineering rules general so models adapt naturally to any repository stack (using `disc-official-docs-grounding` for live API syntax), paired with opinionated web/Next.js/Tailwind presets inside `ui-*` when building web interfaces.
3. **Immutability, Openness & Safety First:**
   Keep base standards general and adaptable across stacks; enforce zero hardcoded credentials, schema validation at trust boundaries, and immutable data flow.
4. **Token Density & Progressive Disclosure:**
   Start each single-line description with "Use when", "Use before" or "Use after". Aim for 150-250 characters. Keep detailed procedures in the body. Review descriptions over 350 characters and keep root templates under 150 words.

   Keep `SKILL.md` entrypoints focused and clean (<~300 lines / <=1,650 words), offloading deep specifications or large examples into `references/`. Keep formatting crisp and ASCII-safe (`[PASS]`, `[FAIL]`, `[GOOD]`, `[BAD]`).
5. **Strict Git Governance (Zero Auto Git Mutation):**
   AI assistants may prepare, validate, and summarize changes, but **MUST NEVER** create/switch branches, add worktrees, commit, push, or open PRs unless the user explicitly authorized that action in this session. Staying on `main`/`master` with uncommitted edits is a valid default. Present exact verification results and suggested commit details for the human developer to review and commit manually.

---

## License & Third-Party Attribution

This repository is licensed under the [MIT License](LICENSE).

- **MIT License:** Core repository standards and engineering/workflow skills.
- **CC-BY-4.0:** `ui-ui-visual-polish` adapted from Damir Sokolovsky's `unslop` specification (attribution preserved in [SKILL.md](skills/ui-ui-visual-polish/SKILL.md)).
