---
name: 06-ui-responsive-layout-system
description: "Mandatory responsive design system for websites, webapps, and UI components across screen sizes. Enforces standard responsive breakpoint geometry (Mobile under 768px, Tablet md:768px, Laptop lg:1024px, Desktop xl:1280px+), mobile-first CSS/Tailwind, container queries, mobile ergonomics (44x44px touch targets), and fluid clamp scaling. DO NOT trigger for backend APIs, database schemas, systems services, or CLI tools."
metadata:
  invocation: router-on-demand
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
- **Backend APIs & Services:** REST/GraphQL APIs, serverless functions, microservices.
- **Database Engineering:** Relational schemas, ORM migrations, SQL queries.
- **Data & Systems Services:** Data pipelines, Rust/Go daemons, ML workflows.
- **CLI Tools & Scripts:** Headless terminal utilities, build scripts, CI pipelines.

---

## 2. Breakpoint Geometry & Classification

The platform aligns directly with standard Tailwind CSS responsive breakpoints to eliminate configuration collisions and ensure seamless portability across UI codebases:

| Device Tier | Viewport Width Range | Target Devices | Base Media Query | Tailwind Prefix |
| :--- | :--- | :--- | :--- | :--- |
| **Mobile** | `width < 768px` | Smartphones, portrait phablets | Default (Base styles) | (none / base) |
| **Tablet** | `768px <= width < 1024px` | iPads, Android tablets, foldables | `@media (min-width: 768px)` | `md:` |
| **Laptop** | `1024px <= width < 1280px` | Laptops, small desktop monitors | `@media (min-width: 1024px)` | `lg:` |
| **Desktop** | `width >= 1280px` | Desktop displays, 4K monitors | `@media (min-width: 1280px)` | `xl:` / `2xl:` |

---

## 3. Mobile-First Progressive Enhancement

Start with mobile base styles. Mobile is never an afterthought or a scaled-down desktop screen. Progressively enhance upward:

```css
/* [GOOD] Mobile-first CSS progressive enhancement */

/* 1. Base styles apply to Mobile (width < 768px) */
.content-grid {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  padding-inline: 1rem;
}

/* 2. Progressive enhancement for Tablet (768px - 1023px) */
@media (min-width: 768px) {
  .content-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.5rem;
    padding-inline: 2rem;
  }
}

/* 3. Progressive enhancement for Laptop (1024px - 1279px) */
@media (min-width: 1024px) {
  .content-grid {
    grid-template-columns: repeat(3, 1fr);
    gap: 2rem;
    padding-inline: 3rem;
    max-width: 80rem;
    margin-inline: auto;
  }
}

/* 4. Progressive enhancement for Desktop (>= 1280px) */
@media (min-width: 1280px) {
  .content-grid {
    grid-template-columns: repeat(4, 1fr);
    max-width: 90rem;
  }
}
```

---

## 4. Tailwind CSS Configuration & Standard Utility Mappings

In Tailwind CSS projects (e.g., Next.js, Vite), use standard Tailwind screen tokens (`md:`, `lg:`, `xl:`, `2xl:`) to maintain harmony across skills and eliminate ad-hoc custom prefixes:

```tsx
// [GOOD] Declarative responsive layout with standard Tailwind utilities
<div className="flex flex-col gap-4 p-4 md:grid md:grid-cols-2 md:gap-6 lg:grid-cols-3 lg:gap-8 xl:grid-cols-4 max-w-7xl mx-auto">
  <Card />
</div>
```

---

## 5. Distinct Layouts per Breakpoint (No Lazy Scaling)

Do not assume scaling alone makes a design work. Design intentionally for each tier. Intentionally alter:

1. **Navigation Structure:** Collapsed sheet/drawer or bottom tab bar on Mobile -> Horizontal exposed navigation with search on Laptop/Desktop.
2. **Column Counts:** 1 column on Mobile -> 2 columns on Tablet -> 3-4 columns on Laptop -> 4-6 columns on Desktop.
3. **Sidebar Placement:** Hidden off-canvas on Mobile/Tablet -> Static docked column on Laptop/Desktop.
4. **Card Layouts:** Stacked vertical media on Mobile -> Horizontal media-left layout or multi-column grid on Laptop.
5. **Content Alignment & Spacing:** Centered or full-width on Mobile -> Left-aligned with structured breathing room on Laptop.
6. **Secondary UI Visibility:** Defer secondary actions, verbose helper text, and secondary stats behind disclosure buttons or modals on Mobile.

---

## 6. Container Queries (`@container`) for Component Autonomy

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

## 7. Fluid Scaling & Calibrated Math

Within each breakpoint, scale fluidly. Avoid rigid fixed pixel dimensions that cause horizontal overflow or cramped layouts.

### Approved Scaling Primitives:
- `clamp(min, preferred, max)`
- `min()`, `max()`, `minmax()`
- Dynamic units: `%`, `rem`, `em`, `vw`, `dvh` / `svh` / `lvh`
- CSS Grid auto-fit / auto-fill

### Calibrated Clamp Scale:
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

## 8. Mobile Ergonomics & Safe Area Guardrails (Canonical)

Every mobile UI must respect physical touch ergonomics before the first component renders:

1. **Viewport Meta Baseline:** Mandate `viewport-fit=cover` and `interactive-widget=resizes-content` (never `user-scalable=no` or `maximum-scale=1`, which break accessibility):
   ```html
   <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content" />
   ```
2. **Minimum Touch Target (`>= 44x44px`):** Interactive targets (buttons, links, icon toggles, inputs) must be at least **44x44px** in hit area. If visual size is smaller, expand the hit target using `padding` or `::before` pseudo-elements.
3. **iOS Safari Zoom Prevention (`>= 16px`):** Interactive `<input>`, `<select>`, and `<textarea>` controls on mobile must have `font-size >= 16px` (`1rem` assuming root `16px`) to prevent automatic Safari page zoom. (Compact read-only preview micro-labels from `06-ui-ui-visual-polish` down to `11px` never apply to editable form controls).
4. **Sticky Hover & Tap Delay Elimination:** Gate hover styles behind `@media (hover: hover) and (pointer: fine)` and apply `-webkit-tap-highlight-color: transparent` + `touch-action: manipulation` on interactive controls.
5. **Dynamic Viewport Height:** Use `100dvh` for full-screen app shells/bottom bars and `100svh` for marketing heroes.
6. **Safe Area Inset Respect:** Floating mobile navigation, sticky footers, or bottom sheets must pad for device home indicator bars:
   ```css
   padding-bottom: max(1rem, env(safe-area-inset-bottom));
   padding-top: max(0.5rem, env(safe-area-inset-top));
   ```
7. **200% Zoom Immunity:** Layouts must remain readable and functional at 200% text zoom without horizontal page scrolling.

---

## 9. Harmonization with `06-ui-brand-website-craft`

- `06-ui-brand-website-craft` establishes the **Desktop 1440x900 viewport geometry** (one- or two-screen section framing, symmetric container edges, trade-calibrated palettes/type, and throttled native CDP visual verification).
- `06-ui-responsive-layout-system` establishes the **cross-viewport responsive continuum** (ensuring the 1440px desktop design gracefully reflows across `390px` mobile, `768px` tablet, `1024px` laptop, and scales up safely beyond `1920px`).

---

## 10. Anti-Patterns & Quality Checks

| Anti-Pattern | Severity | Remediation |
| :--- | :---: | :--- |
| `[BAD]` Desktop-first `@media (max-width: ...)` | `[HIGH]` | Rewrite to mobile-first base styles with progressive `min-width` enhancement. |
| `[BAD]` Fixed pixel container widths (e.g., `width: 1200px`) | `[CRITICAL]` | Use fluid bounds: `width: 100%; max-width: 75rem; margin-inline: auto;`. |
| `[BAD]` Touch targets under 44x44px on mobile | `[HIGH]` | Expand click/touch target hit area with padding or pseudo-elements. |
| `[BAD]` Font size `< 16px` on mobile text inputs | `[HIGH]` | Set mobile input font size to `16px` (`1rem`) to prevent iOS Safari auto-zoom. |
| `[BAD]` Horizontal overflow / scroll on mobile | `[CRITICAL]` | Remove fixed widths, unconstrained image tags, or negative margins causing overflow. |


---

## Adversarial UI Edge Testing (Worst-Case Data)

When stress-testing responsive layouts against realistic worst-case data (*"Aleksandra Wiśniewska-Kowalczyk"*, `"Jo"`, missing avatars, `0` items, `1` item, `1,000+` rows, `320px` width, `200%` text zoom, `dir="rtl"`):
1. **Use plausible or schema-backed values** (never `"aaaa..."`); pull real `maxLength` limits from Zod/Valibot/DB/API types.
2. **Test behind a dev-only toggle** (`?data=worst` with Demo / Worst case / Empty / One / 1,000 rows) at the mock/API boundary rather than hardcoding into components.
3. **Report breaks before fixing** unless explicitly asked to fix, and re-verify all toggle states after any fix.
