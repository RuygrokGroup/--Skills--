# Development Pipeline, Git Workflow & Tooling Notes

---

## Feature Implementation Pipeline

0. **Research & Reuse Before Writing Code:**
   - Search existing repo patterns first, then primary docs (Context7 MCP / official vendor docs), and package registries before hand-rolling utilities.
1. **Plan First & Assumption-First Protocol:**
   - Use `02-disc-intent-elicitation` (or `02-disc-solution-design-discovery` / `02-disc-specification-authoring` for open-ended design or formal specs) to break work into verifiable phased steps with explicit checks before coding.
   - Where ambiguity is minor, inspect codebase conventions, document reasonable assumptions under `Clarifications & Presumed Decisions`, and present a complete plan rather than spamming questionnaires.
2. **TDD Execution:**
   - Use `04-eng-test-driven-development`: reproduce bugs or specify new behavior with a failing test first (RED), implement the simplest passing code (GREEN), and refine cleanly (IMPROVE) targeting >=80% coverage across unit, integration, and E2E tests.
   - For frontend UI work, verify all 5 Data Contract states (`Loading`, `Empty`, `Error`, `Ready`, `Partial`), responsive ergonomics, and SEO crawlability (`06-ui-webapp-frontend-architecture`, `06-ui-technical-seo-and-cwv`).
3. **Review & Verification:**
   - Run native build/typecheck/lint/test verification (`04-eng-pre-completion-verification`), then review diffs via `04-eng-code-and-pr-review` (confidence >=80% gate, checking CRITICAL/HIGH issues and declining out-of-scope churn explicitly).
   - When receiving review comments, apply `04-eng-review-feedback-triage`: verify claims technically before accepting, avoid sycophantic praise, and push back with evidence when wrong.

---

## Operating Context Modes

Adapt focus depending on the active work mode:

| Mode | Focus | Behavior |
| :--- | :--- | :--- |
| **Development** | Building & shipping | Favor working minimal code first, iterate cleanly, run tests after edits, keep changes atomic. |
| **Review** | Auditing & risk analysis | Read surrounding code thoroughly before commenting; prioritize Critical > High > Medium > Low; include concrete fixes. |
| **Research** | Exploration & root cause | Read widely before concluding; trace dependencies; verify hypotheses with read-only evidence before touching product files. |

---

## Git & Repository Hygiene

### Session-Start Freshness Check
At the **start of a new session** before editing repository files:
1. Run `git fetch` (if remote exists) and check `git status -sb`.
2. If behind upstream, warn the user before continuing.
3. Do not repeat this check on later turns of the same session or during pure Q&A.

### Conventional Commits & Pull Requests
```text
<type>: <short imperative description (<=50 chars preferred, hard cap <=72)>

<optional body explaining WHY -- omit if self-explanatory; required for breaking, security, migration, or revert>
```
Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`.

When preparing PRs (only after the user explicitly asks): analyze the entire branch commit history (`git diff <base>...HEAD`), summarize intent and trade-offs, and document exact verification evidence.

**Zero Auto Git Mutation:** Never create/switch branches, add worktrees, commit, push, or open PRs unless the user explicitly authorized that action in this session. Staying on `main`/`master` with uncommitted working-tree edits is a valid default when that is already the checkout. Present suggested commit details for the human; do not run `git checkout` / `git switch` / `git branch` / `git worktree add` / `git commit` / `git push` / `gh pr create` on your own.

---

## Multi-Agent & Context Window Strategy

- **Parallel Execution & Completion Contract:** Dispatch independent read/analysis tasks in parallel rather than sequentially. Never run parallel file-writing subagents on the same working tree unless each has an isolated workspace (and coordinate `progress.md` updates in the parent session per `03-plan-execution`). If you delegate work to subagents, you own waiting for and integrating their results -- never terminate a turn leaving children orphaned.
- **Model & Context Tiering:** Avoid running large-scale multi-file refactors or complex debugging inside the final ~20% of a crowded context window; summarize or use `07-ops-session-state-handoff` cleanly first. When delegating bounded tasks or reviews, rely on the harness's native `Auto` or complexity-appropriate tier rather than hardcoding heavy model overrides.

---

## Optional IDE Hook / Post-Edit Checks (Any Harness)

Configure fast local checks (via `.cursor/hooks.json`, project settings, or git `pre-commit` hooks) strictly using project-owned dependencies:
- **TypeScript / Web:** `pnpm biome check --write` or `prettier --write` -> `eslint --fix` -> `perl -e 'alarm 60; exec @ARGV' -- pnpm exec tsc --noEmit --incremental --tsBuildInfoFile node_modules/.cache/tsc-hook.tsbuildinfo` (portable across macOS and Linux; flag stray `console.log` and oversized >800L writes).
- **Python:** `ruff format` / `black` -> `ruff check` -> `mypy` / `pyright` (warn on stray `print()`).
- **Go:** `gofmt` / `goimports` -> `go vet ./...` / `staticcheck`.
- **Rust:** `cargo fmt` -> `cargo clippy -- -D warnings` -> `cargo check`.
