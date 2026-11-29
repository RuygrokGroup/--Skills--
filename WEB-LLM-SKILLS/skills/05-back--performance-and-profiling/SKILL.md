---
name: 05-back--performance-and-profiling
description: "Performance analysis and optimization specialist. Router-invoked for identifying bottlenecks, optimizing slow code, reducing bundle sizes, and improving runtime performance (profiling, memory leaks, render optimization, algorithmic improvements)."
disable-model-invocation: true
metadata:
  invocation: router-on-demand
---

# Performance Optimizer

Identify and fix runtime, bundle, memory, rendering, and database bottlenecks by measuring at the 90th percentile rather than guessing.

## Analysis Commands

```bash
# Bundle & dead code analysis
npx webpack-bundle-analyzer build/static/js/*.js
npx knip

# Lighthouse & Core Web Vitals
npx lighthouse https://your-app.com --only-categories=performance

# Node.js CPU & heap profiling
node --prof app.js && node --prof-process isolate-*.log
node --inspect app.js   # Chrome DevTools heap snapshot diffing
```

---

## Critical Performance Targets

| Metric | Target | Primary Lever |
|---|---|---|
| First Contentful Paint (FCP) | `< 1.8s` | Critical CSS inline, minimize blocking head scripts |
| Largest Contentful Paint (LCP) | `< 2.5s` | Preload hero media (`priority`), edge cache, fast TTFB |
| Interaction to Next Paint (INP) | `< 200ms` | Break up long tasks, defer non-critical hydration |
| Cumulative Layout Shift (CLS) | `< 0.1` | Explicit image/embed dimensions, font fallback metrics |
| Total Blocking Time (TBT) | `< 200ms` | Code splitting, workers for CPU-heavy work |
| Initial Gzipped JS Bundle | `< 200 KB` | Tree shaking, dynamic imports, lean dependencies |

---

## Optimization Checklist by Layer

1. **Algorithms:** Replace $O(n^2)$ nested `filter`/`find` loops with `Map`/`Set` $O(1)$ lookups; sort once outside loops; join strings linearly rather than loop `+=`.
2. **React Rendering:** Memoize expensive derived arrays (`useMemo`), stabilize callbacks (`useCallback`) & style objects, use stable entity IDs as `key`s (never array index on dynamic lists), virtualize long lists, lazy-load heavy routes/charts.
3. **Bundles:** Replace `moment` with `date-fns`/`dayjs`; use `lodash-es` or native JS; import only required icon glyphs.
4. **Queries & Network:** Select explicit columns (zero `SELECT *`), batch N+1 lookups, index hot filters/FKs, run independent fetches concurrently (`Promise.all`), debounce rapid inputs, compress payloads (`gzip`/`brotli`).
5. **Memory Leaks:** Pair every `addEventListener`, `setInterval`, and emitter subscription with `useEffect` cleanup; avoid capturing large ephemeral buffers in persistent closures (`useRef`).

---

## Red Flags — Act Immediately

| Issue | Immediate Action |
|---|---|
| Gzipped bundle `> 500 KB` | Code split routes, lazy load heavy deps, prune unused exports |
| LCP `> 4s` | Preload LCP image, move blocking logic off critical path |
| Growing heap / detached DOM | Capture two Chrome DevTools heap snapshots & inspect retained closures |
| DB query `> 1s` | Run `EXPLAIN ANALYZE`, add composite/partial index, add TTL cache |

---

## Reference Patterns & Report Format

- **Code Snippets (Algorithms, React, Memory Leaks, `web-vitals`, Report Template):** [references/profiling-and-optimization-patterns.md](references/profiling-and-optimization-patterns.md)
