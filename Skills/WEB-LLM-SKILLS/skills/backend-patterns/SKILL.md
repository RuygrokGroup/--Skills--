---
name: backend-patterns
description: Backend architecture patterns, repository/service layering, Drizzle ORM & Neon Postgres optimization, Redis caching, rate limiting, queues, and structured logging for TypeScript (Next.js, NestJS, Fastify) and polyglot APIs.
metadata:
  invocation: proactive-model
  origin: ECC (adapted to Ruygrok Group primary stack)
---

# Backend Development Patterns

Scalable server-side architecture patterns prioritizing **Next.js Route Handlers, NestJS, Fastify, Drizzle ORM, and Neon Postgres** while remaining cleanly transferable to any backend runtime.

## When to Activate

- Designing REST or GraphQL API endpoints and service/controller layers
- Structuring repository abstractions, batch queries (N+1 elimination), and DB transactions
- Implementing shared caching (Redis cache-aside), distributed rate limits, or async job queues
- Standardizing Zod/DTO validation, centralized error handling, RBAC middleware, and structured logs

---

## 1. Layering & API Design Invariants

- **Resource-Oriented Endpoints:** Use standard HTTP methods (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`) with explicit query filters and cursor pagination (`?status=active&cursor=...&limit=20`).
- **Controller -> Service -> Repository Separation:**
  - *Controller / Route Handler:* Parse/validate input (Zod or NestJS `ValidationPipe`), authenticate identity (WorkOS AuthKit / signed session), delegate to service, map domain errors cleanly.
  - *Service Layer:* Pure business orchestration across repositories and external adapters; zero HTTP framework leakage (`Request`/`Response`).
  - *Repository Layer:* Encapsulates Drizzle ORM / SQL queries behind clear domain interfaces; returns typed domain objects, never raw partial DB cursors.

---

## 2. Database Query & Transaction Rules (`Drizzle ORM` + `Neon Postgres`)

1. **Select Explicit Columns Only:** Never `SELECT *` / `.select()` on hot API routes; project only required fields (`{ id: users.id, email: users.email }`).
2. **Eliminate N+1 Queries:** Collect parent foreign keys and execute a single batched lookup (`inArray(...)` / `Map` index) or SQL `JOIN` rather than awaiting queries inside a loop.
3. **Wrap Multi-Step Writes in Transactions:** Use `await db.transaction(async (tx) => { ... })` so partial failures roll back atomically (never chain sequential non-transactional writes across balance/order creation).
4. **Always Paginate Lists:** Default and cap `limit` server-side (`Math.min(reqLimit ?? 20, 100)`); prefer keyset/cursor pagination for deep feeds (`postgres-patterns`).

---

## 3. Caching, Rate Limiting & Queues

- **Cache-Aside (Redis):** Check key (`entity:${id}`), fetch from DB on miss, write back with bounded TTL (`setex`), and explicitly invalidate on mutation (`del`).
- **Shared Rate Limiting:** Enforce sliding-window or token-bucket limits via Redis, Upstash, Cloudflare Workers/WAF, `@fastify/rate-limit`, or `@nestjs/throttler`. **Never** rely on in-process memory counters in serverless or multi-instance environments (they reset per cold start and fail open across replicas).
- **Durable Async Queues:** Offload webhooks, PDF/media processing, and AI jobs from request-response threads to durable queues (Redis Streams / BullMQ, Cloudflare Queues, or Postgres `FOR UPDATE SKIP LOCKED`), **not** volatile in-memory arrays.

---

## 4. Error Handling, Auth & Structured Logs

- **Error Boundary Discipline:** Throw typed operational errors (`ApiError` / HTTP exceptions) for expected failures (`400`, `401`, `403`, `404`, `409`); catch unexpected throws centrally, emit structured JSON logs (`timestamp`, `requestId`, `userId`, error details server-side), and return generic `500` responses without stack trace leakage.
- **Retry with Exponential Backoff:** Wrap transient outbound HTTP/third-party API calls with jittered backoff (`2^attempt * baseMs`) — never retry non-idempotent mutations without an `Idempotency-Key`.
- **Middleware Order:** Authenticate token/session -> enforce RBAC / tenant permission -> validate body schema -> execute handler.

---

## Reference & Related Skills

- **Full Code Examples:** [references/caching-queues-and-resilience.md](references/caching-queues-and-resilience.md)
- **Database Schema & SQL Tuning:** `postgres-patterns`
- **API Contracts & Versioning:** `api-design`
- **NestJS Module Architecture:** `nestjs-patterns`
- **Threat & Vulnerability Checks:** `security-review`
