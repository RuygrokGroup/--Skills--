---
name: frontend-architecture
description: "Core frontend and UI/UX architecture specification. Governs the Next.js (Websites) vs Vite React (Webapps) split, Critical First Paint & prefetching (Option A/B), Zero-Value number input cycles, optimistic UI error modals, the Four Pillars of Frontend Architecture, 5 Data Contract states, and the Zero-LocalStorage private data caching law. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas (Neon Postgres, Drizzle ORM), Rust/Go services, Python ML, or CLI tools."
metadata:
  origin: Frontend-Extra-Skills (Ruygrok Group)
---

# Frontend Architecture & UI/UX Standards

The master architecture specification governing frontend engineering, UI/UX interaction standards, performance delivery, and data integration across the platform.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Architecting, structuring, or reviewing frontend applications (Websites vs Webapps).
- Implementing data contracts, asynchronous state machines (`Loading`, `Empty`, `Error`, `Ready`, `Partial`), or loading skeletons.
- Implementing UI/UX interaction rules (Zero-Value number input behavior, input constraints, optimistic UI with modal error recovery).
- Designing private data caching layers (memory / `sessionStorage` vs forbidden `localStorage`).
- Implementing route prefetching models (Option A Brute-Force vs Option A/B Hybrid).
- Setting Server Component vs Client Component boundaries in Next.js App Router.

### Negative Triggers (When NOT to Use)
- **Backend APIs & Lambdas:** NestJS, Fastify, AWS Lambda functions, microservices.
- **Database Engineering:** Neon Postgres, Drizzle ORM migrations, SQL queries.
- **Data & ML Pipelines:** Python, FastAPI, Apache Spark, dbt.
- **Low-Latency & Systems:** Rust services, Go infrastructure tooling.
- **CLI Tools & Scripts:** Headless terminal utilities, build scripts, GitHub Actions.

---

## 2. Core Stack & Architecture Split

The platform strictly divides frontend architecture based on application archetype:

```
┌────────────────────────────────────────────────────────────────────────┐
│                      FRONTEND ARCHITECTURE SPLIT                       │
├───────────────────────────────────┬────────────────────────────────────┤
│ 1. Websites (Public & SEO)        │ 2. Webapps (Private & Tool-Heavy)  │
├───────────────────────────────────┼────────────────────────────────────┤
│ • Next.js App Router + TypeScript │ • Vite React + TypeScript          │
│ • Tailwind CSS                    │ • Tailwind CSS                     │
│ • Incremental Static Regen (ISR)  │ • Single Page Application (SPA)    │
│ • Edge-cached on Cloudflare       │ • Client-Side Rendering (CSR)      │
│ • Server Components HTML cache    │ • Edge-served static bundle        │
└───────────────────────────────────┴────────────────────────────────────┘
```

---

## 3. Performance & Delivery: Critical First Paint Model

All projects adhere to a **Critical First Paint** model combined with background prefetching:

### Critical First Paint
- **Initial Load:** Render and paint only the absolute minimum content required for the initial viewport (Above-The-Fold).
- Defer everything below the fold using dynamic imports, lazy loading, and dimension-matched loading skeletons.

### Prefetching Strategy: Option A vs Option A/B
- **Option A (Brute-Force Background Prefetching):** Once initial paint completes, silently prefetch the data and code for all linked routes on the page in the background to ensure instantaneous navigation.
- **Option A/B (Size-Bound Hybrid Fallback):** If the page has high link density or payload limits would be exceeded, degrade to the Hybrid Model:
  1. Brute-force prefetch only critical/primary navigation links immediately.
  2. Use `IntersectionObserver` to prefetch secondary routes only as their link cards scroll into the viewport.

---

## 4. UI/UX Presentation Standards

### A. Zero-Value Number Input Interaction Cycle
When an input expects a numeric value with a default of `0`:
1. On **Focus**: If value is `0`, empty the input field so the user can type immediately without backspacing `0`.
2. On **Blur**: If the user leaves the input field empty, automatically revert the value back to `0`.

```tsx
// [GOOD] Zero-Value Number Input Hook / Component Pattern
import React, { useState } from 'react';

interface ZeroValueInputProps {
  value: number;
  onChange: (val: number) => void;
  className?: string;
  min?: number;
  max?: number;
}

export function ZeroValueNumberInput({
  value,
  onChange,
  className = '',
  min,
  max,
}: ZeroValueInputProps) {
  const [displayValue, setDisplayValue] = useState<string>(value.toString());

  const handleFocus = () => {
    if (value === 0 || displayValue === '0') {
      setDisplayValue('');
    }
  };

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const raw = e.target.value;
    if (raw === '') {
      setDisplayValue('');
      onChange(0);
      return;
    }
    const parsed = Number(raw);
    if (!isNaN(parsed)) {
      setDisplayValue(raw);
      onChange(parsed);
    }
  };

  const handleBlur = () => {
    if (displayValue.trim() === '') {
      setDisplayValue('0');
      onChange(0);
    } else {
      let num = Number(displayValue);
      if (min !== undefined && num < min) num = min;
      if (max !== undefined && num > max) num = max;
      setDisplayValue(num.toString());
      onChange(num);
    }
  };

  return (
    <input
      type="text"
      inputMode="numeric"
      value={displayValue}
      onFocus={handleFocus}
      onChange={handleChange}
      onBlur={handleBlur}
      className={`tabular-nums ${className}`}
    />
  );
}
```

---

### B. Input Constraints & Pointer Discipline
- **Input Constraints:** Strict `min` and `max` character limits must be enforced on all text and numeric inputs.
- **Universal Text Truncation:** Apply text truncation (`truncate` or line-clamp) to prevent unexpected string overflow from breaking card or table layouts.
- **Pointer Discipline:** All clickable actions or interactive elements must explicitly utilize `cursor: pointer`. Non-interactive elements must never show pointer cursors.

---

### C. Optimistic UI & Error Recovery Modal
- **Assume Success:** Animate and confirm state changes to the user immediately, assuming the mutation completes successfully before the server responds.
- **Non-Disruptive Error Handling:** If an action fails or hits a network error, display a popup modal explaining the issue. **Keep the user locked on their current page context—never navigate away or wipe uncommitted form state.**
- **Modal Retry Loop:** Provide an inline "Retry" button inside the modal that re-executes the operation while keeping the user context preserved.

---

## 5. The Four Pillars of Frontend Architecture

### Pillar 1: Content (Material)
Finished, project-neutral UI materials (icons, components, sections, full pages):
- **Encodes:** Semantic markup, accessibility (ARIA, focus management, keyboard operability), and motion.
- **Avoids:** Does not dictate outer layout containers, global breakpoints, data-fetching, or auth.
- **Token Rule:** References design tokens by name (`bg-surface-neutral`, `text-body`), never hardcoded hex colors.

---

### Pillar 2: Presentation
Governs adaptation, layout, and rendering boundaries:
- **Adaptation:** Respect the 4-tier breakpoint scale. Use `@container` for variable-width components (cards, sidebars). Layouts must remain functional at 200% text zoom.
- **Next.js Server/Client Boundaries:** Keep Client Components (`'use client'`) at the smallest necessary leaf boundary (interactive buttons, browser APIs, local form state). Never mark an entire page as a Client Component for one interactive widget.

---

### Pillar 3: Data Contract & 5 State Standards
The strict agreement between the UI and the data it renders. The UI must explicitly account for all 5 contract states:

```typescript
// [GOOD] Discriminated union for complete Data Contract handling
export type DataContractState<T> =
  | { status: 'loading' }
  | { status: 'empty'; message?: string; action?: { label: string; onClick: () => void } }
  | { status: 'error'; message: string; recoverable: boolean; retry?: () => void }
  | { status: 'ready'; data: T }
  | { status: 'partial'; data: Partial<T>; missingFields: (keyof T)[] };
```

| State | Required UI Behavior |
| :--- | :--- |
| **Loading** | Shows a skeleton placeholder sized identically to the final content to eliminate layout shift. |
| **Empty** | Shows a clear empty message with a logical next action (e.g. "Create your first project"). |
| **Error** | Shows a recoverable error banner or modal distinguishing "try again" vs "permission denied". |
| **Ready** | Renders the primary, fully-populated view. |
| **Partial** | Renders available data while cleanly marking missing data, only if the contract permits partial states. |

---

### Pillar 4: Data Integration & Caching Rules

#### The Zero-LocalStorage Law for Private Auth Data
- **Public Edge Caching (Websites):** Public content is cached at the Cloudflare CDN edge via ISR.
- **Private / Authenticated Data (Session-Only):** Private user data and WorkOS session tokens must be stored strictly in memory or `sessionStorage`. **Private auth data must NEVER be saved to persistent `localStorage`**. Closing the browser/tab destroys the cache, requiring a fresh fetch and auth validation upon reopening.
- **Staleness Model:**
  - *Webapps (Vite):* Do not run aggressive background re-fetching for stale private data. Provide a visible manual "Refresh" button in the UI.
  - *Websites (Next.js):* Public data remains cached during a session; ISR revalidation timers handle background updates for subsequent visitors.
- **Mutations & Invalidation:** Mutations run through Next.js Server Actions or Vite API calls. Upon success, immediately invalidate affected entity cache tags and revalidate routes.
- **Server-Side Security:** All authorization and permissions checks must execute on the server. Client-side checks exist solely for UI/UX rendering decisions.

---

## 6. Anti-Patterns & Quality Checks

| Anti-Pattern | Severity | Remediation |
| :--- | :---: | :--- |
| `[BAD]` Storing private auth tokens in `localStorage` | `[CRITICAL]` | Move immediately to `sessionStorage` or in-memory state. |
| `[BAD]` Marking full page as `'use client'` for 1 widget | `[HIGH]` | Extract widget into an isolated client component leaf. |
| `[BAD]` Unhandled empty or error states | `[HIGH]` | Implement full 5-state `DataContractState<T>` matrix. |
| `[BAD]` Discarding user form context on error | `[HIGH]` | Use modal error popup with inline retry loop preserving context. |
| `[BAD]` Missing `0` clear on number input focus | `[MEDIUM]` | Apply `ZeroValueNumberInput` focus/blur cycle. |
