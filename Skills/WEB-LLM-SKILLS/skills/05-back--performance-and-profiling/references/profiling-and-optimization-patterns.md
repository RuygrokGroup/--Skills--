# Profiling, Code Optimization Patterns & Report Template

> **Parent Skill:** [05-back--performance-and-profiling](../SKILL.md)

Detailed code examples for algorithmic indexing, React memoization, bundle tree-shaking, SQL query tuning, async parallelization, memory leak cleanup, `web-vitals` tracking, and the Performance Audit Report format.

---

## 1. Algorithmic & Data Structure Refactors

```typescript
// BAD: O(n^2) nested lookup
for (const user of users) {
  const posts = allPosts.filter((p) => p.userId === user.id);
}

// GOOD: O(n) pre-indexed Map lookup
const postsByUser = new Map<number, Post[]>();
for (const post of allPosts) {
  const list = postsByUser.get(post.userId) ?? [];
  list.push(post);
  postsByUser.set(post.userId, list);
}
```

---

## 2. React Rendering & Memory Leak Cleanup

```tsx
// Stable callbacks/memos + deterministic keys + non-mutating sort
const handleButtonClick = useCallback(() => handleClick(id), [handleClick, id]);
const sortedItems = useMemo(() => [...items].sort((a, b) => a.name.localeCompare(b.name)), [items]);

// Always pair listeners, intervals, and eventEmitter subscriptions with cleanup
useEffect(() => {
  window.addEventListener('resize', handleResize);
  const timer = setInterval(pollData, 1000);
  return () => {
    window.removeEventListener('resize', handleResize);
    clearInterval(timer);
  };
}, []);
```

Use `useRef` to keep latest state inside long-lived subscriptions without recreating listeners or retaining stale large closures.

---

## 3. Bundle Tree-Shaking, SQL & Parallel Async Network

- **Bundle:** Import specific subpaths (`import { format } from 'date-fns'`, `import { debounce } from 'lodash-es'`), remove dead exports (`npx knip`), inspect duplicates (`npx duplicate-package-checker-analyzer`).
- **Database:** Project explicit columns (`SELECT id, name, email`), eliminate N+1 loops with joins or batched lookups, add indexes on hot `WHERE`/FK columns.
- **Network:** Parallelize independent async calls with `Promise.all([...])`, debounce rapid search inputs (`300ms`), and cache read responses with TTL.

---

## 4. Lighthouse, Budgets & Core Web Vitals (`web-vitals` v4)

```bash
npx lighthouse https://your-app.com --view --preset=desktop
npx lighthouse https://your-app.com --only-categories=performance --output=json --output-path=./lighthouse.json
```

```typescript
import { onCLS, onINP, onLCP, onFCP, onTTFB } from 'web-vitals';
onCLS(console.log);
onINP(console.log);
onLCP(console.log);
onFCP(console.log);
onTTFB(console.log);
```

---

## 5. Performance Audit Report Template

```markdown
# Performance Audit Report

## Executive Summary
- **Overall Score**: X/100 | **Critical Issues**: X | **Recommendations**: X

## Bundle & Web Vitals Summary
- Total Size (gzip): XXX KB (< 200 KB target)
- LCP (< 2.5s) | INP (< 200ms) | CLS (< 0.1)

## Critical Issues
1. **[Issue Title]** (`path/to/file.ts:42`)
   - **Impact:** XXXms delay / +XX KB bundle
   - **Fix:** Concrete before/after snippet

## Estimated Impact
- Bundle reduction: XX KB (XX%) | LCP / TTI delta: -XXms
```
