---
name: responsive-design-system
description: "Mandatory responsive design system for websites, webapps, and UI components across screen sizes. Enforces 4-tier breakpoint geometry (Mobile <=768px, Tablet 768-1024px, Laptop 1024-1920px, Desktop >1920px), mobile-first CSS/Tailwind, container queries, mobile ergonomics (44x44px touch targets), and fluid clamp scaling. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas (Neon Postgres, Drizzle ORM), Rust/Go services, Python ML, or CLI tools."
metadata:
  origin: Frontend-Extra-Skills (Ruygrok Group)
---

# Responsive Design System

Mandatory build-quality standard for all responsive frontend work across websites, web applications, pages, layouts, and components.

All UI, component, and layout work must adhere to this responsive design system. These are non-negotiable platform requirements.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building or styling responsive layouts, pages, headers, navigation, grids, and cards.
- Writing CSS, Tailwind CSS classes, media queries, or container queries.
- Designing components that must adapt across mobile, tablet, laptop, and ultra-wide desktop viewports.
- Implementing fluid typography, spacing scales, or responsive visibility toggles.
- Auditing mobile touch targets, viewport zoom behavior, or responsive layout shifts.

### Negative Triggers (When NOT to Use)
- **Backend APIs & Lambdas:** NestJS, Fastify, AWS Lambda functions, microservices.
- **Database Engineering:** Neon Postgres, Drizzle ORM migrations, SQL queries.
- **Data & ML Pipelines:** Python, FastAPI, Apache Spark, dbt.
- **Low-Latency & Systems:** Rust services, Go infrastructure tooling.
- **CLI Tools & Scripts:** Headless terminal utilities, build scripts, GitHub Actions.

---

## 2. Breakpoint Geometry & Classification

The platform recognizes exactly four intentional screen categories. Do not invent arbitrary ad-hoc breakpoints.

| Device Tier | Viewport Width Range | Target Devices | Base Media Query |
| :--- | :--- | :--- | :--- |
| **Mobile** | `width <= 768px` | Smartphones, portrait phablets | Default (Base styles) |
| **Tablet** | `768px < width <= 1024px` | iPads, Android tablets, small foldables | `@media (min-width: 769px)` |
| **Laptop** | `1024px < width <= 1920px` | Laptops, desktop monitors, MacBooks | `@media (min-width: 1025px)` |
| **Desktop** | `width > 1920px` | 4K monitors, ultra-wide displays | `@media (min-width: 1921px)` |

---

## 3. Mobile-First Progressive Enhancement

Start with mobile base styles. Mobile is never an afterthought or a scaled-down desktop screen. Progressively enhance upward:

```css
/* [GOOD] Mobile-first CSS progressive enhancement */

/* 1. Base styles apply to Mobile (width <= 768px) */
.content-grid {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  padding-inline: 1rem;
}

/* 2. Progressive enhancement for Tablet (769px - 1024px) */
@media (min-width: 769px) {
  .content-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.5rem;
    padding-inline: 2rem;
  }
}

/* 3. Progressive enhancement for Laptop (1025px - 1920px) */
@media (min-width: 1025px) {
  .content-grid {
    grid-template-columns: repeat(3, 1fr);
    gap: 2rem;
    padding-inline: 3rem;
    max-width: 90rem;
    margin-inline: auto;
  }
}

/* 4. Progressive enhancement for Ultra-wide Desktop (> 1920px) */
@media (min-width: 1921px) {
  .content-grid {
    grid-template-columns: repeat(4, 1fr);
    max-width: 110rem;
  }
}
```

---

## 4. Tailwind CSS Configuration & Token Mappings

In Next.js and Tailwind projects, configure custom screen tokens or map to Tailwind utilities with strict consistency:

```typescript
// tailwind.config.ts / @theme configuration
export default {
  theme: {
    screens: {
      tablet: '769px',    // Tablet breakpoint (769px+)
      laptop: '1025px',   // Laptop breakpoint (1025px+)
      desktop: '1921px',  // Ultra-wide Desktop breakpoint (1921px+)
    },
  },
};
```

---

## 5. Container Queries (`@container`) for Component Autonomy

Viewport `@media` queries govern page-level shells (grids, page headers, body wrappers). Individual UI components (cards, form panels, list widgets) must use **CSS Container Queries** (`@container`) to adapt to their immediate parent container width:

```css
/* [GOOD] Container query for autonomous card layout */
.card-wrapper {
  container-type: inline-size;
  container-name: card;
}

.card {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

/* When the card container has 400px or more, switch to horizontal */
@container card (min-width: 400px) {
  .card {
    flex-direction: row;
    align-items: center;
  }
}
```

---

## 6. Fluid Scaling & Calibrated Math

Within each breakpoint, scale fluidly. Avoid rigid fixed pixel dimensions that cause horizontal overflow or cramped layouts:

```css
/* Fluid Typography */
--font-body: clamp(0.9375rem, 0.85rem + 0.35vw, 1.125rem); /* 15px - 18px */
--font-h3: clamp(1.25rem, 1.1rem + 0.75vw, 1.75rem);       /* 20px - 28px */
--font-h2: clamp(1.75rem, 1.4rem + 1.5vw, 2.75rem);        /* 28px - 44px */
--font-h1: clamp(2.25rem, 1.75rem + 2.5vw, 4rem);          /* 36px - 64px */

/* Fluid Spacing & Containers */
--gutter: clamp(1rem, 4vw, 4rem);
--section-gap: clamp(2.5rem, 5vw, 6rem);
--container-max: min(100% - 2rem, 90rem);

/* Intrinsic Fluid Grid */
grid-template-columns: repeat(auto-fit, minmax(min(100%, 18rem), 1fr));
```

---

## 7. Mobile Ergonomics & Safe Area Guardrails

1. **Minimum Touch Target:** Interactive targets must be at least **44x44px** in hit area.
2. **iOS Safari Zoom Prevention:** Inputs on mobile must have `font-size >= 16px` (`1rem`).
3. **Safe Area Inset Respect:** Pad floating/sticky elements with `env(safe-area-inset-bottom)`.
4. **200% Zoom Immunity:** Layouts must remain readable and functional at 200% text zoom without horizontal page scrolling.

---

## 8. Anti-Patterns & Quality Checks

| Anti-Pattern | Severity | Remediation |
| :--- | :---: | :--- |
| `[BAD]` Desktop-first `@media (max-width: ...)` | `[HIGH]` | Rewrite to mobile-first base styles with progressive `min-width` enhancement. |
| `[BAD]` Fixed pixel container widths (e.g., `width: 1200px`) | `[CRITICAL]` | Use fluid bounds: `width: 100%; max-width: 75rem; margin-inline: auto;`. |
| `[BAD]` Touch targets under 44x44px on mobile | `[HIGH]` | Expand click/touch target hit area with padding or pseudo-elements. |
| `[BAD]` Font size `< 16px` on mobile text inputs | `[HIGH]` | Set mobile input font size to `16px` (`1rem`) to prevent iOS Safari auto-zoom. |
| `[BAD]` Horizontal overflow / scroll on mobile | `[CRITICAL]` | Remove fixed widths, unconstrained image tags, or negative margins causing overflow. |
