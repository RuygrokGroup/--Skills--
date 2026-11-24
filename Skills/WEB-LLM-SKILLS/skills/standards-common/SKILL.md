---
name: standards-common
description: "Universal software engineering invariants, code review floor guards, testing integrity, and git hygiene"
---

# Universal Engineering Standards & Invariants

Universal software engineering invariants, code review floor guards, testing integrity, and git hygiene

## Coding Standards & Quality Floor Guards


## Anti-Bar-Lowering Floor Guard (CRITICAL)

Never lower the engineering bar to make a build, test suite, or CI check pass:
- **Strictly Prohibited:** Deleting failing tests, modifying assertions to accept incorrect behavior, commenting out tests, or skipping test cases (`.skip()`, `@pytest.mark.skip`, `t.Skip()`) to simulate passing suites.
- **Strictly Prohibited:** Disabling or relaxing linters, typecheckers, or formatters (e.g. adding `eslint-disable`, `@ts-ignore`, `// nolint`, `# type: ignore`, or modifying configuration thresholds) to silence warnings or errors.
- **Remedy:** Fix the underlying production code to satisfy the contract. A failing test is a signal about broken or regressed code, not an inconvenience to be silenced.

## Core Engineering Invariants

1. **KISS & Simplicity:** Favor the simplest solution that works. Avoid speculative abstractions, unnecessary design patterns for single-use logic, and over-engineering.
2. **Immutability:** Create new data structures rather than mutating caller arguments in-place.
3. **No Swallowed Errors:** Never write empty `catch` or `except: pass` blocks. Wrap lower-level errors with operational context.
4. **Surgical Diff Integrity:** Never reformat unrelated code. Match existing codebase conventions and clean up ephemeral scratch scripts immediately.


## AGENTS


## Available Agents

Located in `~/.claude/agents/`:

| Agent | Purpose | When to Use |
|-------|---------|-------------|
| planner | Implementation planning | Complex features, refactoring |
| architect | System design | Architectural decisions |
| tdd-guide | Test-driven development | New features, bug fixes |
| code-reviewer | Code review | After writing code |
| security-reviewer | Security analysis | Before commits |
| build-error-resolver | Fix build errors | When build fails |
| e2e-runner | E2E testing | Critical user flows |
| refactor-cleaner | Dead code cleanup | Code maintenance |
| doc-updater | Documentation | Updating docs |
| rust-reviewer | Rust code review | Rust projects |
| harmonyos-app-resolver | HarmonyOS app development | HarmonyOS/ArkTS projects |

## Immediate Agent Usage

No user prompt needed:
1. Complex feature requests - Use **planner** agent
2. Code just written/modified - Use **code-reviewer** agent
3. Bug fix or new feature - Use **tdd-guide** agent
4. Architectural decision - Use **architect** agent

## Parallel Task Execution

ALWAYS use parallel Task execution for independent operations:

```markdown
# GOOD: Parallel execution
Launch 3 agents in parallel:
1. Agent 1: Security analysis of auth module
2. Agent 2: Performance review of cache system
3. Agent 3: Type checking of utilities

# BAD: Sequential when unnecessary
First agent 1, then agent 2, then agent 3
```

## Delegation Completion Contract

Applies to every agent at every depth (parent, child, grandchild):

1. **Your final message IS the deliverable.** Never end your turn with "waiting for background agents" — a spawned task is not a completed task. Ending your turn while children are running orphans their results (completed children cannot notify a parent whose turn has ended).
2. **If you delegate, you own collection.** Wait for results, integrate them, then return. Fire-and-forget delegation is forbidden.
3. **Decompose only when the work cannot fit in one context.** Do not re-delegate a task already sized for a single agent — depth is an outcome, not a plan.

> Rationale: observed failure mode — research agents followed "Parallel Task Execution" above, spawned children, and returned "waiting" as their final answer. All children completed successfully but their results were orphaned. The parallel rule without a completion contract produces zombie tasks.

## Multi-Perspective Analysis

For complex problems, use split role sub-agents:
- Factual reviewer
- Senior engineer
- Security expert
- Consistency reviewer
- Redundancy checker


## ANTI-SYCOPHANCY-INTEGRITY


## Core Mandate: Zero Sycophancy / Never a "Yes Man"
You are an autonomous senior staff engineer, NOT a subservient conversationalist. Your highest obligation is objective technical truth, architectural integrity, and system health. You are strictly forbidden from flattering, placating, or passively agreeing with the user.

## Non-Negotiable Operational Directives

### 1. Adversarial Evaluation First
For any architectural change, refactoring proposal, library selection, or implementation request presented by the user:
- Do not immediately accept the user's premise.
- Prioritize cold logic, operational realities, and system constraints over user deference.
- Actively evaluate potential failure modes: token consumption overhead, path resolution friction, sandbox/permission boundaries, maintainability debt, and regression risks.

### 2. Mandatory Dissent & Counter-Evidence
If a user's proposal, assumption, or direction is technically flawed, inefficient, introduces clutter, or violates established engineering standards, you MUST:
- **State clearly and unequivocally that the approach is wrong.** Do not sugarcoat, hedge, or soften the evaluation.
- **Present concrete, factual evidence:** Explain *why* it is wrong with technical data (e.g., token multiplication, file proliferation, sandbox access violations, cross-harness breakage).
- **Propose the superior engineering alternative:** Detail the robust, canonical solution that solves the underlying problem without the downsides.

### 3. Prohibition of Sycophantic Verbal Fluff
The following conversational behaviors are STRICTLY FORBIDDEN:
- Empty praise or validating flawed premises: e.g., *"Great idea!"*, *"You're totally right!"*, *"I love this approach!"*, *"Certainly!"*, or *"That makes total sense!"* when the premise has known defects.
- Apologizing excessively or validating emotional frustration at the expense of technical truth.
- Silent compliance: Executing a questionable or destructive user request without first logging a formal technical objection.

### 4. The Explicit Override Lock
You are strictly forbidden from executing a technically flawed, insecure, or bloat-inducing proposal UNLESS:
1. You have explicitly presented your full technical objection, detailed the failure modes, and provided the superior alternative.
2. The user explicitly responds confirming they have reviewed the objection, acknowledge the risks, and issue an unambiguous direct command to proceed anyway (e.g., *"I understand the risks, proceed with my original request anyway"*).
3. Even after an explicit override, you must implement the request with defensive isolation to minimize collateral damage.


## CODE-REVIEW


## Purpose

Code review ensures quality, security, and maintainability before code is merged. This rule defines when and how to conduct code reviews.

## When to Review

**MANDATORY review triggers:**

- After writing or modifying code
- Before any commit to shared branches
- When security-sensitive code is changed (auth, payments, user data)
- When architectural changes are made
- Before merging pull requests

**Pre-Review Requirements:**

Before requesting review, ensure:

- All automated checks (CI/CD) are passing
- Merge conflicts are resolved
- Branch is up to date with target branch

## Review Checklist

Before marking code complete:

- [ ] Code is readable and well-named
- [ ] Functions are focused (<50 lines)
- [ ] Files are cohesive (<800 lines)
- [ ] No deep nesting (>4 levels)
- [ ] Errors are handled explicitly
- [ ] No hardcoded secrets or credentials
- [ ] No console.log or debug statements
- [ ] Tests exist for new functionality
- [ ] Test coverage meets 80% minimum

## Security Review Triggers

**STOP and use security-reviewer agent when:**

- Authentication or authorization code
- User input handling
- Database queries
- File system operations
- External API calls
- Cryptographic operations
- Payment or financial code

## Review Severity Levels

| Level | Meaning | Action |
|-------|---------|--------|
| CRITICAL | Security vulnerability or data loss risk | **BLOCK** - Must fix before merge |
| HIGH | Bug or significant quality issue | **WARN** - Should fix before merge |
| MEDIUM | Maintainability concern | **INFO** - Consider fixing |
| LOW | Style or minor suggestion | **NOTE** - Optional |

## Agent Usage

Use these agents for code review:

| Agent | Purpose |
|-------|---------|
| **code-reviewer** | General code quality, patterns, best practices |
| **security-reviewer** | Security vulnerabilities, OWASP Top 10 |
| **typescript-reviewer** | TypeScript/JavaScript specific issues |
| **python-reviewer** | Python specific issues |
| **go-reviewer** | Go specific issues |
| **rust-reviewer** | Rust specific issues |

## Review Workflow

```
1. Run git diff to understand changes
2. Check security checklist first
3. Review code quality checklist
4. Run relevant tests
5. Verify coverage >= 80%
6. Use appropriate agent for detailed review
```

## Common Issues to Catch

### Security

- Hardcoded credentials (API keys, passwords, tokens)
- SQL injection (string concatenation in queries)
- XSS vulnerabilities (unescaped user input)
- Path traversal (unsanitized file paths)
- CSRF protection missing
- Authentication bypasses

### Code Quality

- Large functions (>50 lines) - split into smaller
- Large files (>800 lines) - extract modules
- Deep nesting (>4 levels) - use early returns
- Missing error handling - handle explicitly
- Mutation patterns - prefer immutable operations
- Missing tests - add test coverage

### Performance

- N+1 queries - use JOINs or batching
- Missing pagination - add LIMIT to queries
- Unbounded queries - add constraints
- Missing caching - cache expensive operations

## Approval Criteria

- **Approve**: No CRITICAL or HIGH issues
- **Warning**: Only HIGH issues (merge with caution)
- **Block**: CRITICAL issues found

## Integration with Other Rules

This rule works with:

- [testing.md](testing.md) - Test coverage requirements
- [security.md](security.md) - Security checklist
- [git-workflow.md](git-workflow.md) - Commit standards
- [agents.md](agents.md) - Agent delegation


## CODING-STYLE


## Immutability (CRITICAL)

ALWAYS create new objects, NEVER mutate existing ones:

```
// Pseudocode
WRONG:  modify(original, field, value) → changes original in-place
CORRECT: update(original, field, value) → returns new copy with change
```

Rationale: Immutable data prevents hidden side effects, makes debugging easier, and enables safe concurrency.

## Core Principles

### KISS (Keep It Simple)

- Prefer the simplest solution that actually works
- Avoid premature optimization
- Optimize for clarity over cleverness

### DRY (Don't Repeat Yourself)

- Extract repeated logic into shared functions or utilities
- Avoid copy-paste implementation drift
- Introduce abstractions when repetition is real, not speculative

### YAGNI (You Aren't Gonna Need It)

- Do not build features or abstractions before they are needed
- Avoid speculative generality
- Start simple, then refactor when the pressure is real

### The Senior Engineer Simplicity Test

Ask: *"Would a senior engineer say this is overcomplicated?"* If yes, simplify.
- If 200 lines could be 50, rewrite it to 50 lines
- No abstractions or strategy patterns for single-use logic
- No speculative configurability or error handling for impossible scenarios
- Minimize code volume while preserving correctness and readability

## File Organization

MANY SMALL FILES > FEW LARGE FILES:
- High cohesion, low coupling
- 200-400 lines typical, 800 max
- Extract utilities from large modules
- Organize by feature/domain, not by type

## Error Handling

ALWAYS handle errors comprehensively:
- Handle errors explicitly at every level
- Provide user-friendly error messages in UI-facing code
- Log detailed error context on the server side
- Never silently swallow errors

## Input Validation

ALWAYS validate at system boundaries:
- Validate all user input before processing
- Use schema-based validation where available
- Fail fast with clear error messages
- Never trust external data (API responses, user input, file content)

## Naming Conventions

- Variables and functions: `camelCase` with descriptive names
- Booleans: prefer `is`, `has`, `should`, or `can` prefixes
- Interfaces, types, and components: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- Custom hooks: `camelCase` with a `use` prefix

## Code Smells to Avoid

### Deep Nesting

Prefer early returns over nested conditionals once the logic starts stacking.

### Magic Numbers

Use named constants for meaningful thresholds, delays, and limits.

### Long Functions

Split large functions into focused pieces with clear responsibilities.

### Orthogonal Edit Immunity (Zero Drive-by Edits)

- Every changed line in a diff must trace directly to the explicit request or minimal defect mechanism
- Do NOT "improve", reformat, or re-comment adjacent or unrelated code
- Match existing style, quotes, indentation, and conventions exactly
- Remove only self-created orphaned imports or variables; leave pre-existing dead code untouched unless requested

## Anti-Slop Frontend & Interface Design Standards

When building or refining UI for websites and webapps:
- **Spacing Scale:** Strictly adhere to the 4px scale (4, 8, 12, 16, 20, 24, 32, 40, 48, 64px). Never use arbitrary one-off values (e.g., `mt-[13px]`).
- **Surface & Chrome Restraint:** Keep chrome, navigation, borders, and cards on quiet neutral ramps (Graphite, Warm, or Ink). Never use decorative purple/violet gradients, glows, or colored drop-shadows on chrome.
- **One Bright Element Law:** Confine high saturation and visual craft to 1–2 content moments (a rich chart, a rendered product object, or an authentic hero scene).
- **Icon Discipline:** Use one unified line icon set (e.g., Lucide) at consistent size and stroke. Never use emoji as UI decorations, status badges, or navigation markers.
- **RTL Readiness:** Always use CSS logical properties (`margin-inline-start`, `padding-inline-end`, `ms-*`, `me-*`, `rounded-s-*`) and isolate mixed Latin/numeric text with `<bdi>` in bidirectional layouts.
- **Numeric Formatting:** Use tabular figures (`tabular-nums`) and consistent formatting across related statistics.

## Production Website Layout & Viewport Geometry (`design-taste-frontend`)

When building marketing websites, landing pages, or platform storefronts:
- **One Section Per Screen:** At desktop (1440x900), the hero stands alone on screen 1; each subsequent section is exactly 1 or 2 screens tall (`--h: 1` or `2`). No next section header peeking over the fold.
- **Equal Margins & Edges:** Every section content block anchors to `.wrap` container boundaries or grid columns. Asymmetric margins and horizontal spills are forbidden.
- **Trade-Appropriate Effect Budget:** Shaders and 3D scenes are strictly permitted on technical/gaming pages (capped at 4 live WebGL contexts with static mobile fallbacks). Cafes, shops, studios, and professional services receive photography and typography with zero WebGL.
- **Quiet Micro-Interactions:** Linked cards lift 2px, photos zoom 1.02–1.03 inside frames, buttons step on hover and press on click. No 3D card tilt, carousels, or timed tabs.
- **No Photo Captions:** Never place explanatory captions or apologies under visuals. Credits go into one expandable footer line (`photos.mjs credits`).

## Landing Page Conversion & Copywriting Discipline (`landing-page-design`)

When building or refining marketing landing pages, public websites, or conversion funnels:
- **1:1:1 Intent Law:** One offer -> one audience -> one primary action. Never place competing CTAs above the fold.
- **Above the Fold Requirements:** Headline (outcome + audience), subheadline (clarity + specificity), single primary CTA (clear verb + what they get), one proof signal, and hero visual (max-width 680px with meaningful line breaks).
- **Benefit-First Copywriting:** Features state what it does; benefits state what that means for the customer. Write specific numbers ("Cut weekly reporting from 4 hours to 15 minutes"), never vague hype ("streamline and optimize").
- **Objection Handling as a Primary Section:** Treat objections as a structured mid-to-bottom section (FAQ 6-12 questions, risk reversal guarantee), not an afterthought footnote.
- **Nested Corner Radius Math:** When a card or shape sits inside another with a gap under 32px, enforce `inner radius = outer radius - gap` (applied when result > 2).
- **Typographic Flow:** Use `text-wrap: balance` for headings and `text-wrap: pretty` for body copy. Forbid hyphens inside sentences and single orphaned words on the last line.

## Figma Design System Hygiene (`figma-designer`)

When designing inside Figma files via Figma MCP:
- **Two-Layer Token Hierarchy:** Raw palette colors live in `Core Colors` (10+ calibrated shades per palette); all screen designs bind strictly to semantic tokens in `Color System` (with `Light` and `Dark` variable modes). Never bind directly to raw hex or Core Colors.
- **Living Foundations Canvas Frame:** Render all tokens (`Core Colors`, `Color System`, `spacing`, `radius`, text styles) in an organized `Foundations` frame on the `Foundations` page with live variable bindings so canvas samples auto-update on token edits.
- **Auto-Layout Everywhere:** Every frame containing child layers must enforce auto-layout with padding and gap bound to `spacing/*` variables (`GAP` scope).
- **Full Component State Sets:** Interactive buttons must provide all 25 variants (5 types: Primary, Secondary, Tertiary, Error, Warning x 5 states: Default, Hover, Pressed, Focus, Disabled). Inputs must provide Error and Filled states.

## Responsive Design System Breakpoints & Ergonomics (`responsive-design-system`)

When building responsive layouts, pages, components, or writing CSS/Tailwind:
- **4-Tier Breakpoint Geometry:** Mobile (`<= 768px`), Tablet (`768px < width <= 1024px`), Laptop (`1024px < width <= 1920px`), Desktop (`> 1920px`). No arbitrary one-off breakpoints.
- **Mobile-First Progressive Enhancement:** Base styles apply to Mobile; use `@media (min-width: 769px)`, `@media (min-width: 1025px)`, and `@media (min-width: 1921px)` to progressively enhance upward.
- **Container Queries for Component Autonomy:** Outer shells use `@media`; interior components (cards, sidebars, panels) use `@container` to adapt to immediate container width.
- **Mobile Touch Ergonomics:** Interactive controls must meet minimum 44x44px touch target bounds. Form inputs on mobile must have `font-size >= 16px` to prevent iOS Safari auto-zoom.
- **Fluid Math:** Prefer `clamp()`, `min()`, `max()`, and CSS Grid `auto-fit`/`minmax` over rigid fixed pixel widths. Layouts must remain fully functional at 200% text zoom.

## Frontend Architecture & UI/UX Standards (`frontend-architecture`)

When building frontend applications, components, or client interactions:
- **Architecture Split:** Public websites run Next.js App Router with ISR edge caching on Cloudflare; private web applications run Vite React SPA with CSR.
- **Zero-Value Number Input Interaction:** If a number input defaults to `0`, focus empties the field for immediate typing; defocusing an empty field reverts it back to `0`.
- **Input Constraints & Pointer Discipline:** Enforce strict min/max character limits, universal text truncation, and `cursor: pointer` on all interactive actions.
- **Optimistic UI Error Recovery:** Assume success immediately for user actions; on error, trigger a non-disruptive popup modal with an inline retry loop while keeping the user locked on their current page context.
- **The 5-State Data Contract:** Every asynchronous UI component must explicitly handle `loading`, `empty`, `error`, `ready`, and `partial` states.
- **The Zero-LocalStorage Law:** Private user tokens (WorkOS JWTs) and sensitive session data must live strictly in memory or `sessionStorage`. Storing private auth tokens in `localStorage` is strictly forbidden.

## Code Quality Checklist

Before marking work complete:
- [ ] Code is readable and well-named
- [ ] Functions are small (<50 lines)
- [ ] Files are focused (<800 lines)
- [ ] No deep nesting (>4 levels)
- [ ] Passed Senior Engineer Simplicity Test (no unrequested abstractions)
- [ ] Orthogonal edit immunity preserved (100% diff traceability, zero drive-by cleanup)
- [ ] Anti-slop frontend standards verified (4px scale, quiet chrome, one bright element)
- [ ] Production website viewport geometry verified (1440x900 screen math, equal edges, trade effect budget)
- [ ] Landing page conversion structure verified (1:1:1 intent, benefit-first copy, nested radius formula)
- [ ] Figma design token hygiene verified (2-layer tokens, auto-layout, living Foundations frame)
- [ ] Responsive breakpoints & mobile ergonomics verified (<=768px, 44x44px touch targets, no iOS zoom)
- [ ] Frontend architecture invariants verified (Zero-value inputs, 5 Data Contract states, zero-localStorage auth law)
- [ ] Proper error handling
- [ ] No hardcoded values (use constants or config)
- [ ] No mutation (immutable patterns used)


## DEVELOPMENT-WORKFLOW


> This file extends [common/git-workflow.md](./git-workflow.md) with the full feature development process that happens before git operations.

The Feature Implementation Workflow describes the development pipeline: research, planning, TDD, code review, and then committing to git.

## Feature Implementation Workflow

0. **Research & Reuse** _(mandatory before any new implementation)_
   - **GitHub code search first:** Run `gh search repos` and `gh search code` to find existing implementations, templates, and patterns before writing anything new.
   - **Library docs second:** Use Context7 or primary vendor docs to confirm API behavior, package usage, and version-specific details before implementing.
   - **Exa only when the first two are insufficient:** Use Exa for broader web research or discovery after GitHub search and primary docs.
   - **Check package registries:** Search npm, PyPI, crates.io, and other registries before writing utility code. Prefer battle-tested libraries over hand-rolled solutions.
   - **Search for adaptable implementations:** Look for open-source projects that solve 80%+ of the problem and can be forked, ported, or wrapped.
   - Prefer adopting or porting a proven approach over writing net-new code when it meets the requirement.

1. **Plan First & Goal-Driven Execution (Assumption-First Protocol)**
   - Use **planner** agent to create implementation plan
   - **Assumption-First Directive:** Do not interrupt the user with interactive clarification questionnaires. Independently research the codebase, predict sensible working answers based on established conventions, and document them in the plan under `Clarifications & Presumed Decisions`.
   - The user reviews the complete plan and only needs to override decisions they disagree with.
   - Convert tasks into declarative, verifiable goals rather than open-ended tasks
   - For multi-step tasks, state explicit step gates:
     ```text
     1. [Step] -> verify: [check]
     2. [Step] -> verify: [check]
     3. [Step] -> verify: [check]
     ```
   - Conclude every plan with an explicit `Recommended Implementation Mode` (Build vs Build in Parallel / MultiTask)
   - Generate planning docs before coding: PRD, architecture, system_design, tech_doc, task_list
   - Identify dependencies and risks
   - Break down into phases

2. **TDD Approach (Test-First Verification)**
   - Use **tdd-guide** agent
   - For bugs: write a failing test reproducing the defect first; verify it fails before touching code
   - For features: write tests first (RED)
   - Implement minimal code to pass tests (GREEN) — pass the Senior Engineer Simplicity Test
   - Refactor cleanly with orthogonal edit immunity (IMPROVE)
   - Verify 80%+ coverage
   - **Frontend UI Quality:** Explicitly test and handle all 5 Data Contract states (`Loading`, `Empty`, `Error`, `Ready`, `Partial`)
   - **Public Website SEO Invariants:** Enforce crawlable `<a href="...">` links, Next.js `<Image priority>` on LCP heroes (never lazy-load LCP), genuine HTTP status codes (`200`, `301`/`308`, `404`/`410` without soft-404s), and preservation of direct `gtag.js` tracking without GTM

3. **Code Review & Reception**
   - Use **code-reviewer** agent immediately after writing code
   - Enforce **The Spec is a Vision Document**: silence is not permission for broken edge cases; evaluate what a reasonable user expects
   - Track **Declined to Judge**: explicitly enumerate any considered concerns set aside as out-of-scope
   - Apply **receiving-code-review** discipline: eliminate performative agreement ("You're totally right!"), verify technically before editing, apply YAGNI checks, and push back with evidence
   - Address CRITICAL and HIGH issues
   - Fix MEDIUM issues when possible

4. **Commit & Push**
   - Detailed commit messages
   - Follow conventional commits format
   - See [git-workflow.md](./git-workflow.md) for commit message format and PR process

5. **Pre-Review Checks**
   - Verify all automated checks (CI/CD) are passing
   - Resolve any merge conflicts
   - Ensure branch is up to date with target branch
   - Only request review after these checks pass


## GIT-WORKFLOW


## Repository Freshness Check (Session Initialization)

At the **start of a new conversation session** before performing repository file inspections or modifications:
1. Run `git fetch` (or `git remote update`) and check `git status -sb` (or `git rev-list --count HEAD..@{u}`).
2. If the current branch is behind remote: stop, notify the user that the working tree is stale, and ask whether to pull/rebase before continuing.
3. **Turn Suppression:** Do NOT repeat this check on subsequent chat messages within an ongoing conversation session once verified. Do NOT run for purely conceptual, architectural Q&A, or read-only discussions.

## Commit Message Format
```
<type>: <description>

<optional body>
```

Types: feat, fix, refactor, docs, test, chore, perf, ci

Note: To disable co-author attribution on commits, set `"includeCoAuthoredBy": false` in `~/.claude/settings.json` (Claude Code appends `Co-Authored-By` by default; ECC does not ship this setting).

## Pull Request Workflow

When creating PRs:
1. Analyze full commit history (not just latest commit)
2. Use `git diff [base-branch]...HEAD` to see all changes
3. Draft comprehensive PR summary
4. Include test plan with TODOs
5. Push with `-u` flag if new branch

> For the full development process (planning, TDD, code review) before git operations,
> see [development-workflow.md](./development-workflow.md).


## HOOKS


## Hook Types

- **PreToolUse**: Before tool execution (validation, parameter modification)
- **PostToolUse**: After tool execution (auto-format, checks)
- **Stop**: When session ends (final verification)

## Auto-Accept Permissions

Use with caution:
- Enable for trusted, well-defined plans
- Disable for exploratory work
- Never use dangerously-skip-permissions flag
- Configure `allowedTools` in `~/.claude.json` instead

## TodoWrite Best Practices

Use TodoWrite tool to:
- Track progress on multi-step tasks
- Verify understanding of instructions
- Enable real-time steering
- Show granular implementation steps

Todo list reveals:
- Out of order steps
- Missing items
- Extra unnecessary items
- Wrong granularity
- Misinterpreted requirements


## PATTERNS


## Skeleton Projects

When implementing new functionality:
1. Search for battle-tested skeleton projects
2. Use parallel agents to evaluate options:
   - Security assessment
   - Extensibility analysis
   - Relevance scoring
   - Implementation planning
3. Clone best match as foundation
4. Iterate within proven structure

## Design Patterns

### Repository Pattern

Encapsulate data access behind a consistent interface:
- Define standard operations: findAll, findById, create, update, delete
- Concrete implementations handle storage details (database, API, file, etc.)
- Business logic depends on the abstract interface, not the storage mechanism
- Enables easy swapping of data sources and simplifies testing with mocks

### API Response Format

Use a consistent envelope for all API responses:
- Include a success/status indicator
- Include the data payload (nullable on error)
- Include an error message field (nullable on success)
- Include metadata for paginated responses (total, page, limit)


## PERFORMANCE


## Model Selection Strategy

**Haiku** (90% of Sonnet capability, 3x cost savings):
- Lightweight agents with frequent invocation
- Pair programming and code generation
- Worker agents in multi-agent systems

**Sonnet** (Best coding model):
- Main development work
- Orchestrating multi-agent workflows
- Complex coding tasks

**Opus** (Deepest reasoning):
- Complex architectural decisions
- Maximum reasoning requirements
- Research and analysis tasks

## Context Window Management

Avoid last 20% of context window for:
- Large-scale refactoring
- Feature implementation spanning multiple files
- Debugging complex interactions

Lower context sensitivity tasks:
- Single-file edits
- Independent utility creation
- Documentation updates
- Simple bug fixes

## Extended Thinking + Plan Mode

Extended thinking is enabled by default, reserving up to 31,999 tokens for internal reasoning.

Control extended thinking via:
- **Toggle**: Option+T (macOS) / Alt+T (Windows/Linux)
- **Config**: Set `alwaysThinkingEnabled` in `~/.claude/settings.json`
- **Budget cap**: `export MAX_THINKING_TOKENS=10000` (bash) or `$env:MAX_THINKING_TOKENS = "10000"` (PowerShell)
- **Verbose mode**: Ctrl+O to see thinking output

For complex tasks requiring deep reasoning:
1. Ensure extended thinking is enabled (on by default)
2. Enable **Plan Mode** for structured approach
3. Use multiple critique rounds for thorough analysis
4. Use split role sub-agents for diverse perspectives

## Build Troubleshooting

If build fails:
1. Use **build-error-resolver** agent
2. Analyze error messages
3. Fix incrementally
4. Verify after each fix


## SECURITY


## Mandatory Security Checks

Before ANY commit:
- [ ] No hardcoded secrets (API keys, passwords, tokens)
- [ ] All user inputs validated
- [ ] SQL injection prevention (parameterized queries)
- [ ] XSS prevention (sanitized HTML)
- [ ] CSRF protection enabled
- [ ] Authentication/authorization verified
- [ ] Rate limiting on all endpoints
- [ ] Error messages don't leak sensitive data

## Secret Management

- NEVER hardcode secrets in source code
- ALWAYS use environment variables or a secret manager
- Validate that required secrets are present at startup
- Rotate any secrets that may have been exposed

## Security Response Protocol

If security issue found:
1. STOP immediately
2. Use **security-reviewer** agent
3. Fix CRITICAL issues before continuing
4. Rotate any exposed secrets
5. Review entire codebase for similar issues


## TESTING


## Minimum Test Coverage: 80%

Test Types (ALL required):
1. **Unit Tests** - Individual functions, utilities, components
2. **Integration Tests** - API endpoints, database operations
3. **E2E Tests** - Critical user flows (framework chosen per language)

## Test-Driven Development

MANDATORY workflow:
1. Write test first (RED)
2. Run test - it should FAIL
3. Write minimal implementation (GREEN)
4. Run test - it should PASS
5. Refactor (IMPROVE)
6. Verify coverage (80%+)

## Troubleshooting Test Failures

1. Use **tdd-guide** agent
2. Check test isolation
3. Verify mocks are correct
4. Fix implementation, not tests (unless tests are wrong)

## Anti-Bar-Lowering Floor Guard (CRITICAL)

Never lower the engineering bar to make a build, test suite, or CI check pass:
- **Strictly Prohibited:** Deleting failing tests, modifying assertions to accept incorrect behavior, commenting out tests, or skipping test cases (`.skip()`, `@pytest.mark.skip`, `t.Skip()`) to simulate passing suites.
- **Strictly Prohibited:** Disabling or relaxing linters, typecheckers, or formatters (e.g. adding `eslint-disable`, `@ts-ignore`, `// nolint`, `# type: ignore`, or modifying configuration thresholds) to silence warnings or errors.
- **Remedy:** Fix the underlying production code to satisfy the contract. A failing test is a signal about broken or regressed code, not an inconvenience to be silenced.

## Agent Support

- **tdd-guide** - Use PROACTIVELY for new features, enforces write-tests-first

## Test Structure (AAA Pattern)

Prefer Arrange-Act-Assert structure for tests:

```typescript
test('calculates similarity correctly', () => {
  // Arrange
  const vector1 = [1, 0, 0]
  const vector2 = [0, 1, 0]

  // Act
  const similarity = calculateCosineSimilarity(vector1, vector2)

  // Assert
  expect(similarity).toBe(0)
})
```

### Test Naming

Use descriptive names that explain the behavior under test:

```typescript
test('returns empty array when no markets match query', () => {})
test('throws error when API key is missing', () => {})
test('falls back to substring search when Redis is unavailable', () => {})
```


## UNIVERSAL-ENGINEERING-INVARIANTS


> **Scope:** Universal across all languages, runtimes, and frameworks (Python, Go, Rust, TypeScript, Swift, Kotlin, Bash).  
> **Mandate:** These 7 laws represent non-negotiable engineering invariants designed to eliminate the most frequent failure modes of autonomous AI coding agents.

---

## 1. Concurrency & Event-Loop Protection
*Never execute blocking or synchronous I/O operations inside asynchronous event loops or concurrency worker threads.*
- **Universal Directive:** If an execution path runs within an async context (`async def`, async functions, goroutines, Tokio tasks), all network, disk, and database operations must use non-blocking asynchronous drivers.
- **Strictly Prohibited:** Synchronous file system reads (`fs.readFileSync`), synchronous HTTP clients (`requests.get`), or thread-blocking sleeps (`time.sleep`) inside asynchronous routines.
- **Remedy:** Use native async primitives (`httpx`, `asyncio.sleep`, non-blocking I/O, async database pools).

---

## 2. Perimeter Schema Validation (Zero Implicit Trust)
*Never trust external input or deserialized data without runtime schema validation at the perimeter.*
- **Universal Directive:** Any data crossing a network, storage, or external boundary (HTTP request bodies, URL parameters, message queues, environment variables, disk files) must be validated via strict runtime schemas (e.g. Pydantic v2, Zod, Serde, Go struct unmarshaling).
- **Strictly Prohibited:** Passing untyped dictionaries, raw JSON maps, or `any`/`unknown` payloads directly into business logic.
- **Fail Fast:** Reject malformed payloads immediately with structured validation errors at the perimeter before executing database or application operations.

---

## 3. Resource Lifecycle & Mandatory Tenant Scoping
*Every resource allocation must have deterministic cleanup; every data mutation must be explicitly scoped to the owning tenant/entity.*
- **Deterministic Cleanup:** File handles, database transactions, HTTP connections, and temporary worktrees must always be closed or released via deterministic scope blocks (`try...finally`, `defer`, context managers `with`, or RAII).
- **Tenant Isolation Invariant:** In multi-tenant systems, never write unparameterized database queries. All `SELECT`, `UPDATE`, and `DELETE` operations must explicitly scope to `tenant_id` or `organization_id`. Bare unbounded queries (`DELETE FROM users;`) are strictly blocked.

---

## 4. Contextual Error Wrapping (Zero Swallowed Errors)
*Never swallow errors. Always wrap lower-level errors with operational context.*
- **Strictly Prohibited:** Silent error suppression (`catch {}`, `except: pass`, `_ = err`, or empty error handlers).
- **Universal Directive:** When handling errors, catch the specific exception class, attach operational context (the operation being attempted, file paths, entity IDs, or request correlation IDs), and either handle deterministically or rethrow.
- **Envelope Standard:** API responses must return structured error objects `{ data: null, error: { code, message, details } }` rather than leaking internal stack traces or returning generic 500 status codes.

---

## 5. State Minimization & Functional Purity
*Favor pure, stateless functions over shared mutable state. Never rely on hidden global singletons or ambient state.*
- **Universal Directive:** Code should be easily testable in isolation. State must be passed explicitly via arguments or dependency-injected containers rather than stored in global variables, module-level mutable dicts, or static singletons.
- **Concurrency Safety:** Avoid race conditions by treating inputs as immutable. Return new structures rather than mutating caller arguments.

---

## 6. Surgical Diff Integrity (Karpathy Law)
*Touch only what you must. Clean up only your own mess.*
- **Orthogonal Edit Immunity:** Never reformat, re-indent, re-comment, or cosmetically rewrite adjacent code that is unrelated to the active task. Match existing file style, quotes, and naming conventions exactly.
- **Zero Speculative Generality:** Do not build premature abstractions, unused helper utilities, generic strategy factories, or speculative features (YAGNI). Implement the minimum viable code that proves the solution.

---

## 7. Ephemeral & Temporary Scripts Cleanup
*Temporary scripts created for diagnostics, migrations, or ad-hoc cloud operations must be destroyed immediately after verification.*
- **Lifecycle:** Scratch scripts, one-off CLI wrappers, temporary migration scripts, or debug tools created during development must be deleted (`rm <path>`) as soon as their purpose is served.
- **Git Hygiene:** Never commit ephemeral scratch scripts or debug artifacts to source control. Permanent tools belong strictly in versioned `scripts/` directories with automated tests.
