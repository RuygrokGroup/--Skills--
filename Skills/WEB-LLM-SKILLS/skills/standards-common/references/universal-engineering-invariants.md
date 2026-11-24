# Universal Engineering Invariants & Architectural Defenses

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
