# Commands Quick Reference

> 34 curated workflow command templates. In Cursor, reference any command template via `@.cursor/commands/<command>.md` in Cursor Chat or Composer.

---

## 1. Core Lifecycle & Feature Development

| Command | What it does |
|---------|-------------|
| `/plan` | Restate requirements, assess risks, and write step-by-step implementation plan. Supports `--interactive` (interview protocol), `--canvas` (visual browser review), and `--prd` (problem-first requirements). **Waits for confirm before touching code.** |
| `/feature-dev` | Guided end-to-end feature development with architectural grounding and test-driven implementation. |
| `/project-init` | Initialize and scaffold a new project with established framework standards, linting, and harness configs. |
| `/pr` | Create a polished GitHub Pull Request from the current branch with clean summary, test results, and linked issues. |

---

## 2. Code Review & Quality Assurance

| Command | What it does |
|---------|-------------|
| `/code-review` | Unified polyglot code review for local uncommitted changes or GitHub PRs (pass PR number or URL). Enforces confidence-based filtering (>80%) and zero false positives. |
| `/review-pr` | Deep automated PR review orchestrating `code-reviewer`, `security-reviewer`, `silent-failure-hunter`, and `code-simplifier`. |
| `/quality-gate` | Rigorous quality gate check verifying formatting, linting, type checks, and test suites against project standards. |
| `/security-scan` | Scan for hardcoded credentials, API keys, path traversal, injection risks, and known supply-chain IOCs. |

---

## 3. Build, Refactoring & Error Triage

| Command | What it does |
|---------|-------------|
| `/build-fix` | Auto-detect project build system (TypeScript, Next.js, Go, Rust, Python) and fix build/type errors with minimal surgical diffs. |
| `/refactor-clean` | Identify and eliminate dead code, unused imports, redundant abstractions, and unnecessary complexity while preserving behavior. |
| `/setup-pm` | Configure project package manager (npm, pnpm, yarn, bun) and lockfile invariants. |

---

## 4. Testing & Verification

| Command | What it does |
|---------|-------------|
| `/test-coverage` | Detect test runners (Vitest, Jest, pytest, cargo test, go test), analyze coverage gaps, and generate missing tests to hit 80%+ coverage. |

---

## 5. Sessions & Checkpointing

| Command | What it does |
|---------|-------------|
| `/checkpoint` | Create, verify, or list workflow checkpoints after running verification checks. |
| `/save-session` | Serialize current conversation state, active task context, and decisions to disk. |
| `/resume-session` | Restore conversation state and task context from a previously saved session. |
| `/sessions` | List, inspect, and manage active and saved session states. |
| `/aside` | Answer a quick side question without interrupting or losing context from the active task. |

---

## 6. Skills, Learning & Hooks

| Command | What it does |
|---------|-------------|
| `/skill-create` | Author, test, and benchmark new reusable agent skills following the Agent Skills specification. |
| `/skill-health` | Audit installed skills for schema compliance, trigger clarity, and stale dependencies. |
| `/learn` | Extract reusable patterns, conventions, and architectural heuristics from the current session. |
| `/learn-eval` | Evaluate extracted heuristics for accuracy, anti-sycophancy, and signal-to-noise ratio. |
| `/instinct-export` | Export learned patterns and heuristics to project memory. |
| `/hookify` | Unified hook manager to inspect, create, and configure behavioral triggers and guardrails (`/hookify list`, `/hookify configure`). |

---

## 7. Autonomous Execution & System Utilities

| Command | What it does |
|---------|-------------|
| `/loop-start` | Start an autonomous execution loop with safety bounds, progress tracking, and stall detection. |
| `/loop-status` | Monitor active autonomous loop execution, iterations, and checkpoint status. |
| `/marketing-campaign` | Generate developer marketing copy, launch documentation, and conversion landing page assets. |
| `/model-route` | Evaluate task complexity and recommend optimal model tiers (e.g. Sonnet vs Opus) for token economy. |
| `/cost-report` | Calculate token usage and estimated API costs for the current session or task run. |
| `/harness-audit` | Audit harness configuration, multi-harness parity, and rule triggers across Cursor, Claude Code, and Antigravity. |
| `/update-docs` | Synchronize documentation, architecture records, and README catalogs with current codebase state. |
| `/update-codemaps` | Rebuild symbol maps, dependency graphs, and call hierarchies across the project. |
| `/jira` | Inspect, link, and transition Jira issues directly from the agent harness. |
| `/pm2` | Manage, inspect, and restart background daemon processes via PM2. |
| `/auto-update` | Pull the latest upstream harness improvements and verify managed targets. |
