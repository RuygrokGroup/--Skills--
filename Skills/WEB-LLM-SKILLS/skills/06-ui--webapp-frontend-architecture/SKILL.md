---
name: 06-ui--webapp-frontend-architecture
description: "Core stack-agnostic frontend architecture specification. Governs SSR/ISR public websites vs. CSR/SPA private webapps, Critical First Paint & prefetching (Option A/B), Zero-Value number inputs, inline vs. modal error recovery, 5-state Data Contracts, Zero-LocalStorage Auth Law, and mobile ergonomics (React/Next.js examples)."
metadata:
  invocation: proactive-model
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
- **Server / Client Boundaries:** Keep interactive client bundles at the smallest leaf boundary when using SSR frameworks (e.g., Next.js App Router, SvelteKit, Nuxt, Astro).
- **Backend APIs, Databases & CLI:** Do NOT trigger for backend services, database schemas/migrations, or headless CLI scripts.

---

## 2. Core Architecture Split (Stack-Open)

Divide frontend architecture by application archetype rather than forcing one rendering model everywhere:

```
┌────────────────────────────────────────────────────────────────────────┐
│                      FRONTEND ARCHITECTURE SPLIT                       │
├───────────────────────────────────┬────────────────────────────────────┤
│ 1. Websites (Public & SEO)        │ 2. Webapps (Private & Tool-Heavy)  │
├───────────────────────────────────┼────────────────────────────────────┤
│ • SSR / SSG / ISR                 │ • Client-Side Rendered (CSR / SPA) │
│ • Edge-cached HTML & public data  │ • Edge-served static bundle        │
│ • Minimal client JS (leaf islands)│ • Rich local/session interaction   │
│ • Example: Next.js (Recommended), │ • Example: Vite + React, Vue,      │
│   Astro, SvelteKit, Nuxt          │   Svelte, Solid                    │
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

### D. Micro-Interactions & Motion Discipline (Tactile UI Standards)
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
- **Public Edge Caching (Websites):** Public content is cached at the CDN edge via ISR / HTTP cache headers.
- **Private / Authenticated Data (Session-Only):** Private user data and ephemeral client session state must live strictly in memory or `sessionStorage` (with actual auth tokens kept in `HttpOnly` cookies where applicable). **Private auth data must NEVER be persisted to `localStorage`**. Closing the browser/tab clears the cache, forcing a fresh fetch and auth check on reopen.
- **Staleness Model:**
  - *Private Webapps (SPA):* Avoid aggressive background re-fetching of stale private data; offer an explicit manual "Refresh" action.
  - *Public Websites (SSR/ISR):* Public data remains cached during a session while ISR / edge revalidation updates subsequent visits.
- **Mutations & Invalidation:** Trigger mutations through server actions or API endpoints and immediately invalidate affected entity caches/routes on success.
- **Server-Side Security:** All authorization and permissions checks must execute on the server. Client-side checks exist solely for UI/UX rendering decisions.

---

## 6. Mobile-Native Webapp Shell & Touch Floor

Canonical mobile ergonomics (viewport meta `viewport-fit=cover`, `@media (hover: hover) and (pointer: fine)`, `touch-action: manipulation`, `>= 44x44px` hit areas, `>= 16px` input font-size, and safe-area insets) live in `06-ui--responsive-layout-system`. In addition, full-screen webapps enforce:
- **Dynamic Viewport Height:** Use `100dvh` for interactive app shells and bottom navigation (`100svh` for marketing heroes).
- **Overscroll Hijack Prevention:** Apply `overscroll-behavior: none` on full-screen app shells and sheet components to prevent pull-to-refresh from hijacking gesture scrolling.
- **Hardware Verification:** Verify touch interactions on physical devices where sticky hover, tap delay, notches, and software keyboards actually trigger.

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
