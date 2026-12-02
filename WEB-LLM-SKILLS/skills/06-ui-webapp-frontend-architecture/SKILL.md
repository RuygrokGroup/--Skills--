---
name: 06-ui-webapp-frontend-architecture
description: "Core stack-agnostic frontend architecture specification. Governs SSR/ISR public websites vs. CSR/SPA private webapps, Critical First Paint & prefetching (Option A/B), Zero-Value number inputs, inline vs. modal error recovery, 5-state Data Contracts, Zero-LocalStorage Auth Law, and mobile ergonomics (React/Next.js examples)."
metadata:
  invocation: on-demand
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

| Application Archetype | Rendering Model | Delivery & Client JS | Framework Examples |
| :--- | :--- | :--- | :--- |
| **Websites (Public & SEO)** | SSR / SSG / ISR | Edge-cached HTML, minimal client JS (leaf islands) | Next.js, Astro, SvelteKit, Nuxt |
| **Webapps (Private & Tool-Heavy)** | CSR / SPA | Edge-served static bundle, rich local/session interaction | Vite + React, Vue, Svelte, Solid |

---

## 3. Performance & Delivery: Critical First Paint & Prefetching

- **Critical First Paint:** Render only minimum Above-The-Fold content initially; defer below-the-fold modules with dynamic imports and dimension-matched skeletons.
- **Option A (Brute-Force Prefetching):** After initial paint, silently prefetch linked routes and data in the background for instantaneous transitions.
- **Option A/B (Hybrid Fallback):** When high link density risks exceeding payload budgets, prefetch primary nav immediately and observe secondary route cards via `IntersectionObserver`.

---

## 4. UI/UX Presentation & Interaction Standards

- **Zero-Value Number Inputs:** On focus, clear `'0'` so typing replaces it immediately; on blur, revert empty values to `'0'`, clamp `min`/`max`, and render `tabular-nums` (`type="text" inputMode="numeric"`). *(Implementation: [references/patterns.md](references/patterns.md)).*
- **Input Constraints & Pointer Discipline:** Enforce strict `min`/`max` lengths on all inputs, truncate overflow cleanly (`truncate` / `line-clamp`), apply `cursor: pointer` strictly to interactive targets.
- **Error UX Recovery:** Display field syntax errors inline below inputs (never `window.alert()`). For network/server mutation failures, keep optimistic UI state intact and present an accessible modal with a **"Retry"** action without wiping form state.
- **Tactile Motion Discipline:**
  - **The Raycast Principle:** Zero animation (`animation: none`) on keyboard-triggered palettes, toggles, or 100+/day actions.
  - **Physical Origin & Entry:** Popovers/tooltips scale from `--transform-origin` starting at `scale(0.95)` + `opacity: 0` (never `scale(0)`). Exits finish faster than entrances.
  - **Tactile Feedback & Interruptible Gestures:** Interactive buttons scale `0.97` on `:active` (see [references/patterns.md](references/patterns.md)); draggable sheets track touch 1:1 with velocity-seeded spring release (zero CSS `@keyframes` on draggables).

---

## 5. The Four Pillars of Frontend Architecture

- **Pillar 1 -- Content (Material):** Finished, project-neutral UI materials encoding semantic HTML, ARIA, keyboard operability, and named design tokens (`bg-surface-neutral`), free of outer layout widths or hardcoded hex colors.
- **Pillar 2 -- Presentation:** Respect the 4-tier breakpoint scale and `@container` queries; functional at 200% text zoom. Keep `'use client'` boundaries at minimal leaf components rather than entire pages.
- **Pillar 3 -- 5-State Data Contract:** Account explicitly for all 5 discriminated states (`DataContractState<T>` TypeScript union in [references/patterns.md](references/patterns.md)):

| State | Required UI Behavior |
| :--- | :--- |
| **Loading** | Skeleton placeholder sized identically to final content to prevent CLS. |
| **Empty** | Clear empty state message paired with the logical primary next action. |
| **Error** | Recoverable error banner or modal distinguishing retryable failures vs. permission denied. |
| **Ready** | Fully populated view matching the domain schema. |
| **Partial** | Available fields rendered with clear missing-data indicators when permitted by contract. |

- **Pillar 4 -- Zero-LocalStorage Auth Law & Caching:**
  - Cache public site data via CDN/ISR HTTP headers.
  - Store **auth tokens strictly in `HttpOnly; Secure; SameSite` cookies** (matching `05-back-application-security-audit`) -- **NEVER** in `localStorage` or `sessionStorage`. Reserve `memory` or `sessionStorage` strictly for non-credential private UI/session view state. Avoid aggressive background re-fetching on private SPAs; invalidate caches immediately after mutations and enforce authorization strictly on the server.

---

## 6. Mobile-Native Webapp Shell & Touch Floor

Alongside `06-ui-responsive-layout-system` floors (`viewport-fit=cover`, `@media (hover: hover) and (pointer: fine)`, `touch-action: manipulation`, `>= 44x44px` hit areas, `>= 16px` inputs), full-screen webapps enforce `100dvh` on app shells (`100svh` for marketing heroes), `overscroll-behavior: none` to block pull-to-refresh hijacks, and physical device verification.

---

## 7. Anti-Patterns & Quality Checks

| Anti-Pattern | Severity | Remediation |
| :--- | :---: | :--- |
| `[BAD]` Storing auth tokens in `localStorage` or `sessionStorage` | `[CRITICAL]` | Move auth tokens strictly to `HttpOnly; Secure; SameSite` cookies; keep only non-credential UI state in memory/`sessionStorage`. |
| `[BAD]` Marking full page as `'use client'` for 1 widget | `[HIGH]` | Extract widget into an isolated client component leaf. |
| `[BAD]` Unhandled empty or error states | `[HIGH]` | Implement full 5-state `DataContractState<T>` matrix. |
| `[BAD]` Discarding user form context on error | `[HIGH]` | Use modal error popup with inline retry loop preserving context. |
| `[BAD]` Missing `0` clear on number input focus | `[MEDIUM]` | Apply `ZeroValueNumberInput` focus/blur cycle. |
| `[BAD]` Ungated `:hover` on mobile touch targets | `[HIGH]` | Wrap in `@media (hover: hover) and (pointer: fine)`. |
| `[BAD]` Input font-size < 16px causing mobile zoom | `[HIGH]` | Set minimum 16px on inputs, textareas, and selects. |
| `[BAD]` 100vh on mobile app shell or bottom-pinned UI | `[HIGH]` | Use 100dvh for app shells; 100svh for marketing heroes. |
| `[BAD]` Animating keyboard-initiated actions | `[MEDIUM]` | Raycast Principle: use instant transitions (animation: none). |
