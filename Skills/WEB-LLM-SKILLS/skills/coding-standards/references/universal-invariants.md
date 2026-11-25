# Universal Engineering Invariants & Quality Checklists

---

## 1. Concurrency & Event-Loop Protection
*Never execute blocking or synchronous I/O operations inside asynchronous event loops or concurrency worker threads.*
- Use non-blocking asynchronous network, disk, and database drivers inside async functions, goroutines, or Tokio tasks.
- Avoid synchronous file reads, blocking HTTP clients, or thread-blocking sleeps inside async paths.

## 2. Perimeter Schema Validation (Zero Implicit Trust)
*Never trust external input or deserialized data without runtime schema validation at the perimeter.*
- Validate HTTP bodies, query params, queues, env vars, and file inputs via runtime schemas (Zod, Pydantic v2, Serde, Go struct unmarshaling) before executing business logic.
- Reject malformed payloads immediately with structured errors.

## 3. Resource Lifecycle & Mandatory Tenant Scoping
*Every resource allocation must have deterministic cleanup; every data mutation must be explicitly scoped.*
- Close file handles, DB transactions, HTTP clients, and temp workspaces deterministically (`try...finally`, `defer`, `with`, RAII).
- Never run unparameterized SQL; in multi-tenant systems, scope every `SELECT`, `UPDATE`, and `DELETE` by `tenant_id` / `organization_id`.

## 4. Contextual Error Wrapping (Zero Swallowed Errors)
*Never swallow errors (`catch {}`, `except: pass`, `_ = err`).*
- Catch specific errors, attach operational context (operation, paths, IDs, correlation ID), and handle deterministically or rethrow.
- Return structured API error envelopes `{ data: null, error: { code, message, details } }` without exposing internal paths or stack traces.

## 5. State Minimization & Functional Purity
*Favor pure, stateless functions over shared mutable state or hidden globals.*
- Pass dependencies/state explicitly via arguments or DI containers.
- Return new structures rather than mutating caller inputs.

## 6. Surgical Diff Integrity (Karpathy Law)
*Touch only what you must. Clean up only your own mess.*
- Match existing style, quotes, indentation, and conventions. Never reformat unrelated code.
- Pass the **Senior Engineer Simplicity Test**: reject unrequested abstractions, premature factories, and speculative generality (YAGNI).

## 7. Ephemeral & Temporary Scripts Cleanup
*Destroy scratch diagnostics, ad-hoc migration scripts, and temporary helpers immediately after verification.*
- Never leave temporary debug scripts uncommitted in the repo root. Permanent scripts belong in tested project directories.

---

## Architecture & Pattern Baseline

### Repository Pattern
Encapsulate storage access behind an abstract interface (`findAll`, `findById`, `save`, `delete`) so business logic does not couple to a specific database, HTTP API, or file driver and remains trivial to test.

### Standard API Envelope
Use a consistent response shape: `success` / status indicator, nullable `data`, nullable `error` (`{ code, message, details }`), and `meta` for pagination (`total`, `page`, `limit`).

### Skeleton Project & Research Reuse Strategy
Before writing non-trivial new systems:
1. Search GitHub (`gh search repos` / `gh search code`) and primary docs (Context7 MCP / official documentation) before inventing custom utilities.
2. Check package registries (`npm`, `PyPI`, `crates.io`)—prefer battle-tested libraries over hand-rolled infrastructure.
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
