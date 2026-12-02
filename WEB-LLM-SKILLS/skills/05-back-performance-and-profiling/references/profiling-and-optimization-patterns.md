# Backend Profiling, Optimization Patterns & Report Template

> **Parent Skill:** [05-back-performance-and-profiling](../SKILL.md)

Backend code patterns for algorithmic indexing, event-loop lag monitoring, bounded concurrency, backpressure streaming, SQL projection & batching, Redis cache singleflight, and the Backend Performance Audit Report format.

---

## 1. Algorithmic & Data Structure Refactors

```typescript
// BAD: O(n^2) nested lookup
for (const user of users) {
  const posts = allPosts.filter((p) => p.userId === user.id);
}

// GOOD: O(n) pre-indexed Map lookup
const postsByUser = new Map<string, Post[]>();
for (const post of allPosts) {
  const list = postsByUser.get(post.userId) ?? [];
  list.push(post);
  postsByUser.set(post.userId, list);
}
```

---

## 2. Event-Loop Monitoring & Bounded Concurrency

```typescript
import { monitorEventLoopDelay } from 'node:perf_hooks';

const loopHistogram = monitorEventLoopDelay({ resolution: 20 });
loopHistogram.enable();

// Sample in metrics exporter: p99 lag in milliseconds = loopHistogram.percentile(99) / 1e6
```

```typescript
// BAD: Unbounded fan-out can exhaust DB pools, sockets, and heap
await Promise.all(items.map((item) => syncExternalRecord(item)));

// GOOD: Bounded worker pool / semaphore concurrency
export async function mapWithConcurrency<T, R>(
  items: readonly T[],
  concurrency: number,
  worker: (item: T) => Promise<R>
): Promise<R[]> {
  const results = new Array<R>(items.length);
  let nextIndex = 0;

  async function runWorker(): Promise<void> {
    while (nextIndex < items.length) {
      const idx = nextIndex++;
      results[idx] = await worker(items[idx]);
    }
  }

  const workers = Array.from({ length: Math.min(concurrency, items.length) }, runWorker);
  await Promise.all(workers);
  return results;
}
```

---

## 3. Streaming & Backpressure for Large Payloads

```typescript
import { Readable } from 'node:stream';
import { pipeline } from 'node:stream/promises';

// Stream rows instead of materializing multi-MB JSON/CSV arrays in memory
export async function streamNdjson(rows: AsyncIterable<unknown>, dest: NodeJS.WritableStream): Promise<void> {
  const source = Readable.from(
    (async function* () {
      for await (const row of rows) {
        yield `${JSON.stringify(row)}\n`;
      }
    })()
  );
  await pipeline(source, dest);
}
```

---

## 4. SQL Projection, Batching & Singleflight Cache Control

- **Database:** Project explicit columns (`SELECT id, name, email`), replace N+1 loops with batched `WHERE id = ANY($1)` / joins, use keyset pagination (`WHERE id > $cursor ORDER BY id LIMIT $n`), and inspect `EXPLAIN (ANALYZE, BUFFERS)` for sequential scans or high shared buffer reads.
- **Cache Stampede Control:** Coalesce concurrent misses for the same key in-flight (singleflight map) or pair a logical soft-TTL refresh with a short lock so a cold key never triggers `N` identical origin queries.

---

## 5. Backend Performance Audit Report Template

```markdown
# Backend Performance Audit Report

## Executive Summary
- **Baseline p50 / p95 / p99:** Xms / Xms / Xms | **Throughput:** X req/s | **Critical Issues:** X

## Runtime & Database Bottlenecks
- **Event-Loop Lag (p99):** Xms (< 20ms target)
- **Peak Heap / RSS Under Load:** X MB (steady-state slope: flat / growing)
- **Slowest SQL Queries (`pg_stat_statements`):** Query hash, calls, mean/total ms
- **Cache Hit Ratio:** XX% (>= 90% target)

## Critical Issues
1. **[Issue Title]** (`path/to/service.ts:42`)
   - **Evidence:** Flamegraph / `EXPLAIN (ANALYZE, BUFFERS)` / heap diff measurement
   - **Impact:** +XXXms p99 latency / +XX MB retained heap
   - **Fix:** Concrete before/after snippet

## Measured Before / After Delta
- p95 / p99 latency: Xms -> Yms (-Z%) | Memory / DB CPU delta: -XX%
```
