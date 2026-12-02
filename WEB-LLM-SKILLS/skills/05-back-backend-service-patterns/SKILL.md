---
name: 05-back-backend-service-patterns
description: "Stack-agnostic backend architecture patterns: controller/service/repository layering, atomic transactions, caching/TTL/lock hygiene, durable queues, distributed rate limiting, container security, and structured logging."
metadata:
  invocation: on-demand
---

# Backend Development Patterns

Scalable server-side architecture principles applicable across any backend runtime (TypeScript/Node, Python, Go, Rust, JVM), with illustrative TypeScript/SQL examples.

## When to Activate

- Designing API endpoints, service boundaries, or repository abstractions
- Eliminating N+1 queries, handling multi-step transactions, or adding caching/locks
- Offloading async jobs to durable queues, configuring rate limits, or containerizing services

---

## 1. Layering & Async Runtime Invariants

- **Controller / Route -> Service -> Repository Separation:**
  - *Controller / Handler:* Parse & validate boundary inputs (Zod/Pydantic/DTO), verify identity/session, delegate to service, map domain errors cleanly.
  - *Service Layer:* Orchestrate business logic and transactions; keep HTTP request/response types out of domain services.
  - *Repository Layer:* Encapsulate SQL/ORM queries behind domain interfaces; return typed domain entities rather than raw driver cursors.
- **Never Block Async Event Loops:** Keep synchronous file I/O, CPU-heavy loops, and blocking DB calls out of async route handlers (use async drivers or offload to worker threads/queues).

---

## 2. Database Query & Transaction Safety

1. **Select Explicit Columns Only:** Never `SELECT *` on hot endpoints; project only required fields.
2. **Eliminate N+1 Queries:** Batch-fetch child relations (`WHERE id IN (...)` / hash-map index) or use explicit SQL joins rather than querying inside loops.
3. **Atomic Transactions & Constraint Handling:** Wrap multi-step state mutations in an atomic DB transaction (`BEGIN ... COMMIT`, e.g., `db.transaction(...)`). Enforce uniqueness with DB `UNIQUE` constraints and catch constraint errors atomically instead of racy `SELECT`-before-`INSERT` checks.
4. **Always Paginate Lists:** Bound `limit` server-side (`<= 100`) and use keyset/cursor pagination with deterministic ordering (`ORDER BY id`) for large feeds (`05-back-relational-database-engineering`).

---

## 3. Caching, Distributed Locks, Rate Limits & Durable Queues

- **Cache-Aside & Explicit TTLs:** Check cache (`namespace:entity:id`), load on miss, write back with a bounded TTL (`5-15m` API cache; `24h` sessions), and explicitly invalidate on mutation. Never allow unbounded TTL-less cache keys, `KEYS *` scans in production, or unprotected cache-miss stampedes (guard hot rebuilds with singleflight/locks).
- **Token-Safe Distributed Locks:** Acquire locks atomically (`SET lock:<res> <token> NX PX <ttl_ms>` or advisory DB lock) and release in `finally` using atomic compare-and-delete matching `<token>` (never unconditional `DEL`).
- **Shared Rate Limiting:** Enforce limits via shared state (Redis, API gateway, WAF) -- **never** per-process memory counters that reset on deploy and fail open across replicas.
- **Durable Async Queues Over In-Memory Arrays:** Offload webhooks, media/PDF jobs, and heavy workflows to durable queues (Redis Streams with consumer groups + `XACK`, cloud queues, or DB `FOR UPDATE SKIP LOCKED`) rather than volatile in-memory arrays or fire-and-forget Pub/Sub.

---

## 4. Error Handling, Resilience & Container Hygiene

- **Error Boundary & Logging:** Throw typed operational errors for expected failures (`400/401/403/404/409/422`) matching the `05-back-rest-api-contracts` error envelope; catch unexpected throws centrally, emit structured JSON logs (`timestamp`, `requestId`, `userId`, sanitized error context) server-side, and return generic `500` responses without stack-trace leakage.
- **Idempotent Retries:** Wrap transient outbound calls in exponential backoff (`2^attempt * baseMs`) with jitter; never auto-retry non-idempotent writes without an `Idempotency-Key`.
- **Container & Process Hygiene (When Containerizing):** Use multi-stage builds with pinned base versions (never `:latest`), run as an explicit non-root user, drop unnecessary OS capabilities (`cap_drop: ALL`, `read_only` root FS where practical), never bake secrets into image layers, and expose explicit `/health` probes.

---

## Reference & Companion Skills

- **Illustrative TypeScript Snippets (Repo, Cache-Aside, Error Handler, RBAC):** [references/caching-queues-and-resilience.md](references/caching-queues-and-resilience.md)
- **Database Schema, Indexes & Query Tuning:** `05-back-relational-database-engineering`
- **HTTP Contracts & Versioning:** `05-back-rest-api-contracts`
- **Security & Threat Checklist:** `05-back-application-security-audit`
- **Live Framework / Library Docs:** `02-disc-official-docs-grounding`
