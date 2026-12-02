# Universal Engineering Invariants & Quality Checklists

Companion deep reference to [SKILL.md](../SKILL.md) (Sections 2-3 define the core invariants; use this file for architecture baselines, research reuse, and pre-completion checklists).

---

## Architecture & Pattern Baseline

### Repository Pattern
Encapsulate storage access behind an abstract interface (`findAll`, `findById`, `save`, `delete`) so business logic does not couple to a specific database, HTTP API, or file driver and remains trivial to test.

### Standard API Envelope (`05-back-rest-api-contracts`)
Use the canonical REST API envelope with no top-level `success` field:
- Success payloads: `{ "data": ... }` (with `meta` for pagination: cursor `limit`/`next_cursor` or offset `page`/`per_page`/`total`).
- Error payloads: `{ "error": { "code": "...", "message": "...", "details": [...] } }` (HTTP `422` for validation errors, omitting internal stack traces).

### Skeleton Project & Research Reuse Strategy
Before writing non-trivial new systems:
1. Search GitHub (`gh search repos` / `gh search code`) and primary docs (Context7 MCP / official documentation) before inventing custom utilities.
2. Check package registries (`npm`, `PyPI`, `crates.io`) -- prefer battle-tested libraries over hand-rolled infrastructure.
3. For large initiatives, evaluate candidate starter patterns across security, extensibility, and stack fit.

---

## Pre-Completion Code Quality & Security Checklists

### Code Quality
- [ ] Readable, intention-revealing naming (`camelCase`/`snake_case` idioms, `is`/`has`/`should`/`can` booleans)
- [ ] Cohesive functions (<~50 lines), focused files (<~800 lines), shallow nesting (<=4 levels)
- [ ] Named constants for magic numbers/thresholds
- [ ] Passed Senior Engineer Simplicity Test (no speculative abstractions)
- [ ] Orthogonal edit immunity (every changed line traces directly to the task)
- [ ] Explicit contextual error handling; no leftover `console.log`/`print` debug statements
- [ ] Immutable data flow (no unrequested caller mutation)

### Mandatory Security Checks
- [ ] Zero hardcoded secrets, API keys, passwords, or tokens
- [ ] Schema validation at every external boundary
- [ ] Parameterized queries everywhere (SQL injection prevented)
- [ ] Output sanitization / XSS defense & CSRF protection verified
- [ ] Authentication, object-level authorization, and rate limiting verified
- [ ] Error responses omit internal stack traces and sensitive credentials
