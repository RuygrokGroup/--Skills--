# WEB-LLM-SKILLS Agent Pointer

This project uses the centralized **WEB-LLM-SKILLS** library linked at `.agents/skills/`.

## Mandatory Autonomous Operating Sequence

1. **Tier 1 Core Baselines Always Active (Read First):**
   Before proposing a plan, drafting architecture, or touching product code in any session, you **MUST read all 7 Tier 1 Core Baseline skills in full**. This internalizes the foundational engineering invariants and primes prompt caching for the entire session:
   - `.agents/skills/01-gov-skill-router/SKILL.md` (Master router, trust boundary, output density baseline)
   - `.agents/skills/04-eng-universal-engineering-standards/SKILL.md` (Zero Bar Lowering / Floor Guard, KISS/YAGNI, perimeter schema validation, surgical diffs, anti-sycophancy)
   - `.agents/skills/04-eng-test-driven-development/SKILL.md` (RED-GREEN-REFACTOR discipline, native runner detection, >=80% test coverage)
   - `.agents/skills/04-eng-root-cause-debugging/SKILL.md` (Mandatory read-only root-cause tracing before proposing any bug fixes)
   - `.agents/skills/04-eng-pre-completion-verification/SKILL.md` (Native build, typecheck, lint, test, secret scans, and diff verification before claiming done)
   - `.agents/skills/04-eng-code-and-pr-review/SKILL.md` (Confidence-gated review >=80%, proof for HIGH/CRITICAL issues, silent-failure hunting)
   - `.agents/skills/02-disc-official-docs-grounding/SKILL.md` (Live framework/library documentation grounding via Context7 MCP or official vendor URLs rather than guessing APIs)

2. **Always Route On-Demand (Tier 2 Specialists):**
   With the Tier 1 baselines active, evaluate the **Autonomous Decision Matrix** in `.agents/skills/01-gov-skill-router/SKILL.md` whenever the user's request touches a specialized domain surface. Autonomously read that specialist skill's `SKILL.md` on a need-to-need basis (at most one primary domain driver + directly relevant companion gates):
   - **Webapps / UI:** `06-ui-webapp-frontend-architecture`, `06-ui-ui-visual-polish`, `06-ui-responsive-layout-system`, `06-ui-brand-website-craft`
   - **Backend & APIs:** `05-back-backend-service-patterns`, `05-back-rest-api-contracts`, `05-back-application-security-audit`
   - **Databases & Migrations:** `05-back-relational-database-engineering`, `05-back-zero-downtime-migrations`
   - **Diagnostics & Refactoring:** `04-eng-minimal-defect-patching`, `04-eng-behavior-preserving-refactoring`, `04-eng-review-feedback-triage`

3. **Zero User Memorization:**
   You are responsible for autonomously maintaining the Tier 1 baselines and selecting specialist skills without requiring manual skill tags (`@skills/...`) or slash commands from the user.
