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
- Setting Server Component vs Client Component boundaries in Next.js App Router.

### Negative Triggers (When NOT to Use)
- **Backend APIs & Lambdas:** NestJS, Fastify, AWS Lambda functions, microservices.
- **Database Engineering:** Neon Postgres, Drizzle ORM migrations, SQL queries.
- **Data & ML Pipelines:** Python, FastAPI, Apache Spark, dbt.
- **Low-Latency & Systems:** Rust services, Go infrastructure tooling.
- **CLI Tools & Scripts:** Headless terminal utilities, build scripts, GitHub Actions.

---

## 2. Core Stack & Architecture Split

- **Websites (Public & SEO):** Next.js App Router + TypeScript + Tailwind CSS with ISR edge-cached via Cloudflare Workers. Server components act as HTML/cache layer.
- **Webapps (Private & Tool-Heavy):** Vite React + TypeScript + Tailwind CSS SPA with CSR served from Cloudflare edge.

---

## 3. UI/UX Presentation Standards

### A. Zero-Value Number Input Interaction Cycle
When an input expects a numeric value with a default of `0`:
1. On **Focus**: If value is `0`, empty the input field so the user can type immediately.
2. On **Blur**: If the user leaves the input field empty, automatically revert the value back to `0`.

### B. Input Constraints & Pointer Discipline
- **Input Constraints:** Strict `min` and `max` character limits must be enforced on all inputs.
- **Universal Text Truncation:** Apply text truncation to prevent string overflow.
- **Pointer Discipline:** All clickable actions or interactive elements must utilize `cursor: pointer`.

### C. Optimistic UI & Error Recovery Modal
- Animate and confirm state changes immediately, assuming success before the server responds.
- If an action fails, display a popup modal explaining the issue while keeping the user locked on their current page context.
- Provide an inline "Retry" button that re-runs the operation without losing form state.

---

## 4. The Four Pillars of Frontend Architecture

1. **Content (Material):** Project-neutral UI materials, semantic markup, accessibility (ARIA, keyboard navigation), token references by name.
2. **Presentation:** 4-tier breakpoint adaptation, `@container` for internal component layout, 200% zoom usability, smallest possible `'use client'` boundaries.
3. **Data Contract:** Mandatory handling of all 5 states: `Loading`, `Empty`, `Error`, `Ready`, `Partial`.
4. **Data Integration & Caching:**
   - Public content is cached at the edge via ISR.
   - **Zero-LocalStorage Law:** Private authenticated user data and session tokens must be stored strictly in memory or `sessionStorage`. **NEVER store private auth data in `localStorage`**.
   - Mutations invalidate affected entity cache tags and revalidate routes immediately.
   - All authorization and permissions checks must execute on the server.

---

## 5. Anti-Patterns & Quality Checks

| Anti-Pattern | Severity | Remediation |
| :--- | :---: | :--- |
| `[BAD]` Storing private auth tokens in `localStorage` | `[CRITICAL]` | Move immediately to `sessionStorage` or in-memory state. |
| `[BAD]` Marking full page as `'use client'` for 1 widget | `[HIGH]` | Extract widget into an isolated client component leaf. |
| `[BAD]` Unhandled empty or error states | `[HIGH]` | Implement full 5-state `DataContractState<T>` matrix. |
| `[BAD]` Discarding user form context on error | `[HIGH]` | Use modal error popup with inline retry loop preserving context. |
| `[BAD]` Missing `0` clear on number input focus | `[MEDIUM]` | Apply `ZeroValueNumberInput` focus/blur cycle. |
