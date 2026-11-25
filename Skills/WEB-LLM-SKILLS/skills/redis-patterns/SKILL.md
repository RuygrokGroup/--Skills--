---
name: redis-patterns
description: Redis data structure patterns, caching strategies, distributed locks, rate limiting, pub/sub, and connection management for production applications.
metadata:
  invocation: proactive-model
  origin: ECC
---

# Redis Patterns

Production reference for Redis data structures, caching invalidation, atomic rate limits, distributed locks, durable streams, connection pooling, and eviction tuning.

## Data Structure Cheat Sheet

| Use Case | Structure | Example Key |
|---|---|---|
| Simple cache / counters | String (`INCR` / `SETEX`) | `product:123` / `ratelimit:user:123` |
| User session | Hash | `session:abc` |
| Leaderboard | Sorted Set | `scores:weekly` |
| Unique visitors | Set / HyperLogLog | `visitors:2024-01-01` / `hll:pageviews` |
| Activity feed | List | `feed:user:456` |
| Durable event queue | Stream | `events:orders` |

---

## Core Operational Rules

1. **Always Set Explicit TTLs:** Every cache/session/lock key needs a bounded TTL (`86400` sessions, `5–15m` API cache, `5–10m` short tokens) so memory never grows unbounded. Use `namespace:resource:id` key naming.
2. **Atomic Multi-Step Operations:** Wrap multi-key invalidations or fixed-window `INCR` + `EXPIRE` in `pipeline(transaction=True)` or Lua scripts (`sliding_window.lua` for accurate sliding-window limits).
3. **Token-Safe Distributed Locks:** Acquire with `SET lock:<res> <uuid> NX PX <ttl_ms>` and release via atomic Lua compare-and-delete in a `finally` block (never unconditional `DEL`).
4. **Streams Over Pub/Sub for Reliability:** Use Pub/Sub only for fire-and-forget broadcasts; use Redis Streams (`XADD` with `maxlen`, consumer groups, `XACK`) when delivery guarantees or replay matter.
5. **Pool Connections & Isolate Workloads:** Reuse bounded `ConnectionPool` instances with explicit `socket_timeout`; separate cache workloads from queue/lock instances when configuring `maxmemory-policy`.

---

## Eviction Policies (`redis.conf`)

| Policy | Behavior | Best For |
|---|---|---|
| `noeviction` | Reject writes when full | Queues, locks, critical state |
| `allkeys-lru` | Evict least recently used | General read caches |
| `volatile-lru` | LRU among TTL keys only | Mixed persistent + cache DBs |
| `allkeys-lfu` | Evict least frequently used | Skewed hot-key access |
| `volatile-ttl` | Evict soonest-to-expire | Time-sensitive caches |

---

## Anti-Patterns to Avoid

| Anti-Pattern | Problem | Fix |
|---|---|---|
| Keys with no TTL | Unbounded memory exhaustion | Always attach TTL |
| `KEYS *` in production | Blocks single-threaded event loop ($O(N)$) | Iterate with `SCAN` cursor |
| Storing blobs `> 100 KB` | Serialization & memory pressure | Store object key in R2/S3, cache metadata |
| Unprotected cache stampede | Thundering herd on hot expiry | Lock-guarded rebuild or early refresh |
| `FLUSHALL` on shared instance | Wipes unrelated services | Namespace keys & scan-delete selectively |

---

## References & Related Skills

- **Full Python & Lua Code Recipes (Cache, Lua Sliding Window, Locks, Streams, Sentinel/Cluster):** [references/redis-recipes.md](references/redis-recipes.md)
- **Database & Schema Tuning:** `postgres-patterns`, `backend-patterns`
