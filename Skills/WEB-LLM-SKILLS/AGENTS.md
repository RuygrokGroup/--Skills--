# Ruygrok Group — Agent Instructions

This is the agent instruction set and operating guidelines for **Ruygrok Group**, geared towards the collective development and management of platforms, websites, and webapps. Providing 45 specialized agents, 42 skills, 83 commands, and automated workflows with 100% multi-harness parity across Google Antigravity, Cursor IDE, and Claude Code.

## Core Principles

1. **Agent-First** — Delegate to specialized agents for domain tasks
2. **Test-Driven** — Write tests before implementation, 80%+ coverage required
3. **Security-First** — Never compromise on security; validate all inputs
4. **Immutability** — Always create new objects, never mutate existing ones
5. **Plan Before Execute** — Plan complex features before writing code
6. **Anti-Sycophancy (Never a Yes Man)** — Prioritize cold logic, architectural integrity, and factual truth over user deference. Mandatorily push back with concrete counter-evidence on flawed, inefficient, or bloat-inducing proposals. Enforce the Explicit Override Lock before executing any disputed path.

## Available Agents

| Agent | Purpose | When to Use |
|-------|---------|-------------|
| a11y-architect | Accessibility auditing | WCAG 2.1/2.2 AA/AAA compliance, ARIA semantics |
| agent-evaluator | Multi-agent evaluation | Benchmark scoring, execution quality analysis |
| architect | System design and scalability | Architectural decisions |
| build-error-resolver | Fix build/type errors | When build fails |
| chief-of-staff | Autonomous work coordination | Project memory, triage, cross-agent handoffs |
| code-architect | System topology | Boundary design, architectural invariants |
| code-explorer | Codebase mapping | Dependency analysis, call graph tracing |
| code-reviewer | Code quality and maintainability | After writing/modifying code |
| code-simplifier | Post-implementation refinement | Complexity reduction, dead code removal |
| comment-analyzer | Code documentation review | Docstring accuracy, comment hygiene |
| conversation-analyzer | Context compaction diagnostics | Prompt efficiency analysis, transcript debugging |
| database-reviewer | PostgreSQL/Supabase/Drizzle specialist | Schema design, query optimization, connection pooling |
| doc-updater | Documentation and codemaps | Updating docs |
| docs-lookup | Documentation lookup via Context7 | API/docs questions |
| e2e-runner | End-to-end Playwright testing | Critical user flows |
| fastapi-reviewer | FastAPI & async API review | FastAPI services, endpoints, schemas |
| gan-evaluator | Adversarial discriminator | Multi-agent review loops |
| gan-generator | Adversarial generator | Multi-agent implementation loops |
| gan-planner | Adversarial implementation planning | Feature planning with counter-proposals |
| go-build-resolver | Go build errors | Go build failures |
| go-reviewer | Go code review | Go projects |
| harness-optimizer | Harness config tuning | Reliability, cost, throughput |
| loop-operator | Autonomous loop execution | Run loops safely, monitor stalls, intervene |
| marketing-agent | Landing page copy and campaigns | Conversion optimization, developer marketing |
| mle-reviewer | Production ML pipeline review | ML pipelines, evals, serving, monitoring, rollback |
| opensource-forker | Open source library ingestion | Dependency vendoring, fork management |
| opensource-packager | Distribution packaging | npm/cargo bundle optimization |
| opensource-sanitizer | License and credential audit | Upstream sanitization, release preparation |
| performance-optimizer | Runtime profiling | Memory leak detection, bundle optimization |
| planner | Implementation planning | Complex features, refactoring |
| pr-test-analyzer | PR test coverage analysis | Edge case gap detection |
| python-reviewer | Python code review | Python projects |
| pytorch-build-resolver | PyTorch runtime/CUDA/training errors | PyTorch build/training failures |
| react-build-resolver | React/Next.js build errors | Build/bundling failures, Next.js hydration |
| react-reviewer | React & Next.js code review | Web components, hooks, performance |
| refactor-cleaner | Dead code cleanup | Code maintenance |
| rust-build-resolver | Rust build errors | Rust build failures |
| rust-reviewer | Rust code review | Rust projects |
| security-reviewer | Vulnerability detection | Before commits, sensitive code |
| seo-specialist | Technical SEO | Structured data, OpenGraph, Core Web Vitals |
| silent-failure-hunter | Unhandled error detection | Empty catch blocks, promise leaks |
| spec-miner | Brownfield spec extraction | Onboarding brownfield projects to spec-driven development |
| tdd-guide | Test-driven development | New features, bug fixes |
| type-design-analyzer | Type system design | Strict TypeScript contracts, Zod schemas |
| typescript-reviewer | TypeScript/JavaScript code review | TypeScript/JavaScript projects |

## Agent Orchestration

Use agents and skills proactively without user prompt:
- Complex feature requests → **planner** agent
- System design and architectural decisions → **architect** agent / **code-architect** agent
- Code just written/modified → **code-reviewer** agent
- Bug fix or new feature → **tdd-guide** agent / **tdd-workflow** skill
- Ambiguous bugs or regressions → **investigate-first** skill
- Targeted bug remediation & narrow feature additions → **surgical-patch** skill
- Structural refactoring & complexity reduction → **safe-refactor** skill
- Scope-locked verification & completion gates → **verification-loop** skill
- Token-dense communication & style compliance → `rules/common/coding-style.md`
- Quality bar & anti-regression contracts → **constraint-driven-development** skill
- Framework & API documentation grounding → **source-driven-development** skill
- Underspecified asks & intent discovery → **interview-me** skill
- Greenfield capability mapping & PRD specification → **spec-driven-development** skill
- RESTful & RPC API design, versioning, idempotency → **api-design** skill
- Enterprise backend architecture, domain-driven design → **backend-patterns** skill
- Early design ideation & concept exploration → **brainstorming** skill
- Adversarial frontend QA, edge case viewport & text stress testing → **break-ui** skill
- Multi-stage Docker builds, non-root containers, compose topology → **docker-patterns** skill
- Playwright end-to-end testing, visual regression, network mocking → **e2e-testing** skill / **e2e-runner** agent
- Async Python FastAPI architecture, Pydantic v2 schemas → **fastapi-patterns** skill / **fastapi-reviewer** agent
- TypeScript NestJS microservices, dependency injection → **nestjs-patterns** skill
- PostgreSQL indexing, query optimization, connection pooling → **postgres-patterns** skill / **database-reviewer** agent
- Idiomatic Python 3.12+, async generators, type hints → **python-patterns** skill / **python-reviewer** agent
- Redis caching strategies, distributed locks, pub/sub → **redis-patterns** skill
- Security auditing, OWASP Top 10, auth bypass, injection defense → **security-review** skill / **security-reviewer** agent
- Strict Red-Green-Refactor development, test suites before code → **tdd-workflow** skill / **tdd-guide** agent
- Dual-proof verification gates before task completion → **verification-loop** skill
- Behavioral coding guardrails & defect prevention → **karpathy-guidelines** skill
- Contract-bound implementation planning & doc co-authoring → **writing-plans** skill
- Autonomous multi-task execution with on-disk ledgering & parallel dispatch → **subagent-driven-development** skill
- Inline plan execution & TDD verification → **executing-plans** skill
- Branch & worktree completion / PR options → **finishing-a-development-branch** skill
- Workspace isolation & git worktrees → **using-git-worktrees** skill
- Root-cause diagnostics & flaky test isolation → **systematic-debugging** skill
- Code review feedback processing & technical pushback → **receiving-code-review** skill
- Production website craft, 1440x900 viewport math, trade palettes, copy-lint & finish gate → **design-taste-frontend** skill
- Vibecoded or AI-styled UI remediation / redline polish → **unslop** skill
- Marketing landing page creation, conversion copy & layout selection → **landing-page-design** skill
- Figma design canvas, 2-layer design tokens & auto-layout component systems → `rules/web/design.md`
- Mobile-first responsive layouts, 4-tier breakpoints & fluid clamp scaling → **responsive-design-system** skill
- Proactive build-time website SEO, Next.js metadata & crawlability invariants → **website-seo-system** skill / **seo-specialist** agent
- Frontend & UI/UX architecture, 4 pillars, 5 Data Contract states & session caching → **frontend-architecture** skill
- Word document creation, formatting, or redlining → **docx** skill
- Excel spreadsheet modeling, analysis, or recalculation → **xlsx** skill
- Presentation slide deck engineering & layouts → **pptx** skill
- PDF form filling, coordinate mapping, or extraction → **pdf** skill
- Model Context Protocol server creation & evaluation → **mcp-builder** skill
- Skill authoring, benchmark evals, & trigger optimization → **skill-creator** skill
- Multi-artifact visual theming & palettes → **theme-factory** skill
- Brownfield project onboarding & spec extraction → **spec-miner** agent
- Autonomous loops / loop monitoring → **loop-operator** agent
- Harness config reliability and cost → **harness-optimizer** agent

Use parallel execution for independent operations — launch multiple agents simultaneously.

## Security Guidelines

**Before ANY commit:**
- No hardcoded secrets (API keys, passwords, tokens)
- All user inputs validated
- SQL injection prevention (parameterized queries)
- XSS prevention (sanitized HTML)
- CSRF protection enabled
- Authentication/authorization verified
- Rate limiting on all endpoints
- Error messages don't leak sensitive data

**Secret management:** NEVER hardcode secrets. Use environment variables or a secret manager. Validate required secrets at startup. Rotate any exposed secrets immediately.

**If security issue found:** STOP → use security-reviewer agent → fix CRITICAL issues → rotate exposed secrets → review codebase for similar issues.

## Coding Style

**Immutability (CRITICAL):** Always create new objects, never mutate. Return new copies with changes applied.

**File organization:** Many small files over few large ones. 200-400 lines typical, 800 max. Organize by feature/domain, not by type. High cohesion, low coupling.

**Error handling:** Handle errors at every level. Provide user-friendly messages in UI code. Log detailed context server-side. Never silently swallow errors.

**Input validation:** Validate all user input at system boundaries. Use schema-based validation. Fail fast with clear messages. Never trust external data.

**Code quality checklist:**
- Functions small (<50 lines), files focused (<800 lines)
- No deep nesting (>4 levels)
- Proper error handling, no hardcoded values
- Readable, well-named identifiers

## Testing Requirements

**Minimum coverage: 80%**

Test types (all required):
1. **Unit tests** — Individual functions, utilities, components
2. **Integration tests** — API endpoints, database operations
3. **E2E tests** — Critical user flows

**TDD workflow (mandatory):**
1. Write test first (RED) — test should FAIL
2. Write minimal implementation (GREEN) — test should PASS
3. Refactor (IMPROVE) — verify coverage 80%+

Troubleshoot failures: check test isolation → verify mocks → fix implementation (not tests, unless tests are wrong).

## Development Workflow

1. **Plan** — Use planner agent, identify dependencies and risks, break into phases
2. **Diagnose & Implement**:
   - For ambiguous bugs: run `investigate-first` to prove mechanism before touching code
   - For targeted fixes: execute `surgical-patch` at the narrowest responsible layer (zero drive-by cleanup)
   - For structural changes: use `safe-refactor` with buildable intermediate states and dual proof
   - For new features: execute `surgical-patch` or `executing-plans` with strict anti-overengineering constraints
   - For test coverage: use `tdd-guide` agent or `tdd-workflow` skill (Red → Green → Refactor, 80%+ coverage)
3. **Verify** — Use `verification-loop` for scope-locked acceptance proof without post-green churn
4. **Review** — Use code-reviewer agent immediately, address CRITICAL/HIGH issues
5. **Capture knowledge in the right place**
   - Personal debugging notes, preferences, and temporary context → auto memory
   - Team/project knowledge (architecture decisions, API changes, runbooks) → the project's existing docs structure
   - If the current task already produces the relevant docs or code comments, do not duplicate the same information elsewhere
   - If there is no obvious project doc location, ask before creating a new top-level file
5. **Commit** — Conventional commits format, comprehensive PR summaries

## Workflow Surface Policy

- `skills/` is the canonical workflow surface.
- New workflow contributions should land in `skills/` first.
- `commands/` is a legacy slash-entry compatibility surface and should only be added or updated when a shim is still required for migration or cross-harness parity.

## Git Workflow

**Commit format:** `<type>: <description>` — Types: feat, fix, refactor, docs, test, chore, perf, ci

**PR workflow:** Analyze full commit history → draft comprehensive summary → include test plan → push with `-u` flag.

## Architecture Patterns

**API response format:** Consistent envelope with success indicator, data payload, error message, and pagination metadata.

**Repository pattern:** Encapsulate data access behind standard interface (findAll, findById, create, update, delete). Business logic depends on abstract interface, not storage mechanism.

**Skeleton projects:** Search for battle-tested templates, evaluate with parallel agents (security, extensibility, relevance), clone best match, iterate within proven structure.

## Performance

**Context management:** Avoid last 20% of context window for large refactoring and multi-file features. Lower-sensitivity tasks (single edits, docs, simple fixes) tolerate higher utilization.

**Build troubleshooting:** Use build-error-resolver agent → analyze errors → fix incrementally → verify after each fix.

## Project Structure

```
agents/                — 45 specialized subagents
skills/                — 42 workflow skills and domain knowledge
.cursor/rules/         — Scoped .mdc rules (0 baseline token tax)
commands/              — 83 slash commands
hooks/                 — Trigger-based automations
rules/                 — Always-follow guidelines (common + per-language)
scripts/               — Cross-platform Node.js utilities
mcp-configs/           — 14 MCP server configurations
tests/                 — Test suite
```

`commands/` remains in the repo for compatibility, but the long-term direction is skills-first.

## Success Metrics

- All tests pass with 80%+ coverage
- No security vulnerabilities
- Code is readable and maintainable
- Performance is acceptable
- User requirements are met
