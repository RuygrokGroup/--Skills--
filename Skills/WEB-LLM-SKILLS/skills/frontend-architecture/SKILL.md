---
name: frontend-architecture
description: "Core frontend and UI/UX architecture specification. Governs the Next.js (Websites) vs Vite React (Webapps) split, Critical First Paint & prefetching (Option A/B), Zero-Value number input cycles, optimistic UI error modals, the Four Pillars of Frontend Architecture, 5 Data Contract states, and the Zero-LocalStorage private data caching law. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas (Neon Postgres, Drizzle ORM), Rust/Go services, Python ML, or CLI tools."
metadata:
  invocation: proactive-model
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
- **Full Website Viewport Geometry & Headless CDP Gates:** For 1440x900 multi-screen site builds and automated Chrome checks, apply `design-taste-frontend`.
- **Conversion Copy & Marketing Landers:** Apply `landing-page-design`.
- **Aesthetic De-Slop Polish:** Apply `unslop` for visual redesigns and redline passes.
- **Responsive Grids & WCAG 2.2 Compliance:** Apply `responsive-design-system` and `a11y-architect`.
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

### C. Error UX: Inline Validation vs. Optimistic Error Recovery Modal
- **Inline Validation (Forms):** Field syntax, missing required inputs, and schema errors display inline below the offending control (never `window.alert()`).
- **Assume Success (Mutations):** Animate and confirm non-destructive optimistic UI changes cleanly while awaiting server response.
- **Non-Disruptive Modal Recovery (API/Network Failures):** If a mutation fails due to network/server error, display an accessible popup modal explaining what failed with an inline "Retry" button — **keep the user locked on their current page context and never wipe uncommitted form state.**

---

### D. Micro-Interactions & Motion Discipline (Emil Kowalski Standards)
- **The Raycast Principle (High-Frequency Speed):** Never animate keyboard-initiated actions (command palettes, shortcut toggles, search modals) or high-frequency triggers repeated 100+ times/day. For power tools, immediate visual appearance (`animation: none`) beats any transition.
- **Physical Origin:** Popovers, dropdown menus, and tooltips must scale from their trigger element origin using `transform-origin: var(--transform-origin)` or Base UI anchor coordinates—never from center. (Modals and full-screen dialogs stay centered).
- **No Apparition (`scale(0.95)` Entry):** Real physical elements never appear from a single microscopic dot. Floating elements enter from `scale(0.95)` with `opacity: 0`, never `scale(0)`.
- **Asymmetric Enter/Exit Timing:** Press is slow and deliberate when deciding (hold-to-delete: 2s linear), but release is snappy (200ms ease-out). In general transitions, exits must be faster than entrances (e.g., enter 250ms, exit 180-200ms).
- **Tactile Feedback Floor:** Interactive buttons and clickable control surfaces must provide immediate feedback on `:active`:
  ```css
  button:active, [role="button"]:active {
    transform: scale(0.97);
    transition: transform 50ms var(--ease-out);
  }
  ```
- **Gesture Interruptibility:** Drag, swipe, and sheet interactions must track the pointer 1:1 during touch without easing. Release finishes with a velocity-seeded spring. **Never use CSS `@keyframes` on draggable surfaces**—keyframes cannot be caught mid-flight and cause jumps.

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

## 6. Mobile-Native Web Ergonomics & Touch Floor

Every mobile-facing web application or responsive view must ship with the mobile ergonomics baseline before the first component renders. These zero-dependency rules eliminate the "browser tells" that make webapps feel sluggish on phones:

### Baseline Mobile Standards
- **Viewport Meta Baseline:** Mandate `viewport-fit=cover` and `interactive-widget=resizes-content` to enable full-bleed notch design and software keyboard shrinking:
  ```html
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content" />
  <meta name="theme-color" media="(prefers-color-scheme: light)" content="#ffffff" />
  <meta name="theme-color" media="(prefers-color-scheme: dark)" content="#0a0a0a" />
  ```
- **Sticky Hover Elimination:** Never leave un-gated `:hover` styles on mobile. Touch devices have no hover state and faking it leaves buttons permanently highlighted. Wrap all hover rules in:
  ```css
  @media (hover: hover) and (pointer: fine) {
    /* all interactive hover styles live here */
  }
  ```
- **Tap Highlight & Latency Elimination:** Remove the 300ms tap delay and mobile tap flashes:
  ```css
  html {
    -webkit-tap-highlight-color: transparent;
    -webkit-text-size-adjust: 100%;
  }
  button, a, [role="button"] {
    touch-action: manipulation;
  }
  ```
- **Input Auto-Zoom Elimination:** Inputs with font size below 16px cause iOS Safari and mobile Chrome to forcefully zoom the viewport. Maintain a strict 16px floor:
  ```css
  input, textarea, select {
    font-size: 16px;
  }
  ```
  *(Never use `user-scalable=no` or `maximum-scale=1`—that breaks accessibility).*
- **Dynamic Viewport Height Standards:**
  - Application Shells / Bottom Navigation: Use `100dvh` (adapts dynamically as URL bar shrinks).
  - Marketing Heroes: Use `100svh` (prevents jarring layout shifts while the user scrolls).
- **Overscroll Hijack Prevention:** For full-screen app shells and sheet components, apply `overscroll-behavior: none` to prevent pull-to-refresh from hijacking gesture scrolling.
- **Hardware Test Mandate:** Desktop device emulation cannot reproduce sticky hover, tap delay, safe-area notches, or software keyboards. All touch interactions must be verified on physical hardware.

---

## 7. Anti-Patterns & Quality Checks

| Anti-Pattern | Severity | Remediation |
| :--- | :---: | :--- |
| `[BAD]` Storing private auth tokens in `localStorage` | `[CRITICAL]` | Move immediately to `sessionStorage` or in-memory state. |
| `[BAD]` Marking full page as `'use client'` for 1 widget | `[HIGH]` | Extract widget into an isolated client component leaf. |
| `[BAD]` Unhandled empty or error states | `[HIGH]` | Implement full 5-state `DataContractState<T>` matrix. |
| `[BAD]` Discarding user form context on error | `[HIGH]` | Use modal error popup with inline retry loop preserving context. |
| `[BAD]` Missing `0` clear on number input focus | `[MEDIUM]` | Apply `ZeroValueNumberInput` focus/blur cycle. |
| `[BAD]` Ungated `:hover` on mobile touch targets | `[HIGH]` | Wrap in `@media (hover: hover) and (pointer: fine)`. |
| `[BAD]` Input font-size < 16px causing mobile zoom | `[HIGH]` | Set minimum 16px on inputs, textareas, and selects. |
| `[BAD]` 100vh on mobile app shell or bottom-pinned UI | `[HIGH]` | Use 100dvh for app shells; 100svh for marketing heroes. |
| `[BAD]` Animating keyboard-initiated actions | `[MEDIUM]` | Raycast Principle: use instant transitions (animation: none). |
