# Frontend Core Web Vitals & JS Bundle Profiling

> **Parent Skill:** [06-ui-technical-seo-and-cwv](../SKILL.md)

Frontend performance measurement, JavaScript bundle profiling, `web-vitals` v4 instrumentation, and the Frontend Performance Audit Report format.

---

## 1. Bundle & Core Web Vitals Diagnostics

```bash
# Bundle & dead export analysis
npx webpack-bundle-analyzer build/static/js/*.js
npx knip

# Lighthouse & Core Web Vitals audit
npx lighthouse https://your-app.com --view --preset=desktop
npx lighthouse https://your-app.com --only-categories=performance --output=json --output-path=./lighthouse.json
```

---

## 2. Production CWV & Bundle Targets

| Metric | Production Target | Red Flag | Primary Lever |
|---|---|---|---|
| **FCP** | `< 1.8s` | `> 3.0s` | Inline critical CSS, eliminate blocking head scripts |
| **LCP** | `<= 2.5s` | `> 4.0s` | Preload LCP hero media (`priority`), edge ISR cache, fast TTFB |
| **INP** | `<= 200ms` | `> 500ms` | Break up long tasks, defer below-the-fold hydration |
| **CLS** | `<= 0.1` | `> 0.25` | Explicit `width`/`height` or `aspect-ratio`, matched font fallbacks |
| **TBT** | `< 200ms` | `> 600ms` | Route/component code splitting, Web Workers for CPU-heavy logic |
| **Initial Gzipped JS** | `< 200 KB` | `> 500 KB` | Tree-shake subpaths, dynamic `import()`, replace heavy deps |

*(Note: Local throttled headless CDP captures via SwiftShader software rendering measure layout/asset regressions against calibrated local thresholds rather than production CDN field targets; see `06-ui-brand-website-craft/references/perf.md`.)*

---

## 3. Bundle Tree-Shaking & Dependency Hygiene

- Replace `moment` with `date-fns` or `dayjs` (`import { format } from 'date-fns'`).
- Use `lodash-es` subpath imports (`import { debounce } from 'lodash-es'`) or native JS array/object methods.
- Import only required icon glyphs rather than whole icon packs; prune dead exports via `npx knip` and duplicate dependencies via `npx duplicate-package-checker-analyzer`.
- Lazy-load heavy charts, rich-text editors, and below-the-fold interactive widgets behind dynamic `import()` boundaries.

---

## 4. Real-User Telemetry (`web-vitals` v4)

```typescript
import { onCLS, onINP, onLCP, onFCP, onTTFB } from 'web-vitals';

export function reportWebVitals(sendMetric: (metric: unknown) => void): void {
  onCLS(sendMetric);
  onINP(sendMetric);
  onLCP(sendMetric);
  onFCP(sendMetric);
  onTTFB(sendMetric);
}
```

---

## 5. Frontend Performance Audit Report Template

```markdown
# Frontend Performance Audit Report

## Executive Summary
- **Lighthouse Performance Score:** X/100 | **Critical Issues:** X | **Recommendations:** X

## Bundle & Core Web Vitals Summary
- Initial JS Size (gzip): XXX KB (< 200 KB target)
- FCP (< 1.8s) | LCP (<= 2.5s) | INP (<= 200ms) | CLS (<= 0.1) | TBT (< 200ms)

## Critical Issues
1. **[Issue Title]** (`path/to/component.tsx:42`)
   - **Impact:** +XXXms LCP / +XX KB gzipped JS
   - **Fix:** Concrete before/after snippet

## Estimated Impact
- Bundle reduction: XX KB (XX%) | LCP / INP delta: -XXms
```
