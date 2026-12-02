---
name: 05-back-performance-and-profiling
description: "Backend and systems performance profiling specialist: CPU/heap/event-loop profiling, latency SLOs (p50/p95/p99), SQL query tuning, bounded concurrency, backpressure streaming, and cache hit optimization."
metadata:
  invocation: on-demand
---

# Backend Performance & Profiling

Identify and eliminate server-side latency, memory/heap growth, event-loop stalls, and database bottlenecks by measuring tail latency (`p95`/`p99`) and flamegraphs before changing code.

**Scope Boundary:** Use this skill strictly for backend services, runtimes, workers, and database workloads. For browser Core Web Vitals (`FCP`, `LCP`, `INP`, `CLS`), Lighthouse, and JS bundle optimization, use `06-ui-technical-seo-and-cwv`. For React re-renders and client `useEffect` leak cleanup, use `06-ui-webapp-frontend-architecture`.

---

## Profiling Commands by Runtime

```bash
# Node.js / V8 CPU, heap & event-loop profiling
node --cpu-prof --heap-prof dist/server.js
node --prof app.js && node --prof-process isolate-*.log
node --inspect app.js   # Heap snapshot diffing for retained closures

# Go CPU, memory & benchmark profiling
go test -bench=. -benchmem -cpuprofile=cpu.out -memprofile=mem.out ./...
go tool pprof -http=:8080 cpu.out

# Python & Rust profiling
py-spy top --pid <PID>   # or: python3 -m cProfile -s cumtime app.py
cargo flamegraph --bin server   # or: cargo bench (criterion)

# PostgreSQL execution plans & top slow queries
psql -c "EXPLAIN (ANALYZE, BUFFERS) SELECT id, status FROM orders WHERE tenant_id = '...' ORDER BY created_at DESC LIMIT 20;"
psql -c "SELECT calls, mean_exec_time, total_exec_time, query FROM pg_stat_statements ORDER BY total_exec_time DESC LIMIT 10;"
```

---

## Backend Performance Targets & SLOs

| Metric | Target | Primary Lever |
|---|---|---|
| API Tail Latency (`p95` / `p99`) | `< 100ms` / `< 250ms` (CRUD) | Eliminate N+1 queries, index hot predicates, bound downstream timeouts |
| Event-Loop Lag (Node.js) | `p99 < 20ms` | Offload CPU-bound parsing/crypto to worker threads; monitor via `monitorEventLoopDelay` |
| Heap Growth | Flat steady-state under load | Cap in-memory caches, stream large payloads, remove unbounded closure retainers |
| Cache Hit Ratio | `>= 90%` on hot reads | Explicit TTLs, singleflight/lock stampede control, stable cache keys |
| DB Query Duration | `< 50ms` OLTP hot paths | Composite/covering indexes, keyset pagination, explicit column projection |

---

## Optimization Checklist by Layer

1. **Algorithms & Data Structures:** Replace `O(n^2)` nested `filter`/`find` loops with `Map`/`Set` `O(1)` lookups; sort once outside loops; build large strings via array/buffer joins.
2. **Event Loop & Concurrency:** Never run sync I/O (`readFileSync`, sync compression, heavy regex backtracking) on request threads. Bound concurrent I/O with a semaphore or `p-limit` pool instead of unbounded `Promise.all` bursts.
3. **Streaming & Memory:** Stream large exports, uploads, and NDJSON/CSV responses with backpressure (`pipeline` / async iterators) instead of buffering whole payloads in heap.
4. **Queries & Network:** Select explicit columns (zero `SELECT *`), batch N+1 lookups (`WHERE id IN (...)`), tune pool sizes, compress responses (`gzip`/`zstd`), and reuse HTTP keep-alive connections.
5. **Caching & Stampede Control:** Guard expensive cache rebuilds with singleflight coalescing or short leases; never run `KEYS *` in production Redis.

---

## Red Flags -- Act Immediately

| Issue | Immediate Action |
|---|---|
| `p99` latency spike or DB query `> 500ms` | Capture `EXPLAIN (ANALYZE, BUFFERS)`, add missing composite/partial index, batch N+1 calls |
| Event-loop lag `> 50ms` | Record `--cpu-prof` flamegraph; move CPU/sync work off the main loop |
| Monotonic RSS / heap growth | Diff two heap snapshots under sustained load to isolate retained buffers/listeners |
| Unbounded `Promise.all` over dynamic input | Enforce bounded worker concurrency and explicit per-call timeouts |

---

## Reference Patterns & Audit Report Format

- **Backend Code Snippets (Algorithms, Event-Loop, Bounded Concurrency, Streaming, SQL/Cache, Report Template):** [references/profiling-and-optimization-patterns.md](references/profiling-and-optimization-patterns.md)
