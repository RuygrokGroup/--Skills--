---
name: 06-ui-brand-website-craft
description: >-
  Builds and refactors company websites and web applications at the craft level of figma.com and x.ai.
  Enforces mathematical 1440x900 single-section viewport geometry, equal left and right margins, trade-specific
  color palettes and typography pairings, authentic product UI fragments and photographs (zero mood stock),
  quiet micro-interactions, anti-slop copy standards, and native prebuilt Chrome DevTools visual verification.
  Trigger ONLY for frontend web design, landing pages, web applications (React, Next.js, HTML), UI styling,
  and layout verification. DO NOT trigger for backend APIs, database schemas,
  DevOps/CI pipelines, or video editing.
metadata:
  invocation: user-workflow
---

# Brand Website Craft

Build the website or web application a world-class company would ship: plain copy in a distinctive voice, the real product or domain subject shown on every screen, and an interface that looks crafted specifically for the client--not assembled from a generic template or vibecoded as an art piece. `figma.com` and `x.ai` represent the quality benchmark.

---

## 1. Triggering Guidelines & Context Boundaries

- **Positive Triggers:** Full company websites, editorial brand experiences, storefront/hospitality/studio showcases, or complete site builds/redesigns in React, Next.js, Tailwind CSS, Vue, Svelte, Astro, or static HTML/CSS where visual craft looks generic or vibecoded.
- **Negative Triggers:** Do NOT trigger for backend services/APIs (`05-back-backend-service-patterns`), DB schemas (`05-back-relational-database-engineering`), DevOps/CI, video/audio editing, SaaS app shells (`06-ui-webapp-frontend-architecture`), or minor surgical styling fixes (`06-ui-ui-visual-polish`).

---

## 2. The Nine House Rules

These nine rules override everything else in this skill:

1. **No Captions Under Visuals:** Never place explanatory captions or apologies under visuals; put legal credits in one discreet footer line.
2. **Every Visual Draws:** Every visual renders completely at `1440`, `1024`, `768`, and `390`px--zero empty canvases or broken placeholders.
3. **One Section Per Screen:** At `1440x900`, the hero stands alone on screen 1; each section fills `100svh` or `200svh` without heading peeks over the fold ([layout-v4.md](references/layout-v4.md)).
4. **Equal Content Edges:** Anchor all blocks strictly to symmetric page container gutters (`max-w-[1440px]` outer frame with `80px` desktop gutters yielding `1280px` content width / `1200px` content width for places; `24px` mobile gutters) with zero horizontal scroll.
5. **Quiet Micro-Interactions:** Cards lift `2px`, photos zoom `1.02-1.03`, buttons press (`scale(0.97)` utility / `translateY(1px) scale(0.985)` CTA). **Raycast Principle:** zero animation on shortcuts/palettes (`animation: none`). Popovers scale from `--transform-origin` (`scale(0.95)`, never `scale(0)`), stagger `30-80ms`, respect `prefers-reduced-motion` ([motion.md](references/motion.md)).
6. **Real Photographs Over Stock:** Authentic client or licensed stand-in photography only; never pose stock models as staff.
7. **Authentic Product UI & Brand Icons:** Feature realistic live UI fragments and official full-color brand SVGs -- no hand-drawn lookalikes.
8. **Trade-Calibrated Visual Budgeting:** Match domain lighting and palette; keep WebGL/dark chrome for tech/software and natural flat grounds for cafes, clinics, and services.
9. **Fictitious Address Privacy Guard:** Render real brief-provided contact details cleanly; when omitted from the brief, use street/district only (no invented house numbers/postcodes/phones) and non-visible `.example` form stand-ins (`copy-rules.md`).

---

## 3. Industry & Trade Planning Archetypes

Classify the site before drafting markup:

| Trade Archetype | Page Type | Site Kind | Visual & Structural Direction |
| :--- | :--- | :--- | :--- |
| **Software** | `software` | `software` | SaaS, AI, dev tools, fintech: lead with true-size two-pane product UI, card fragments, clean architecture diagrams, real icons. |
| **Gaming** | `software` | `gaming` | Studios/launches: title in `<h1>`, full-bleed world key art, dark palette. |
| **Tech Hardware** | `product` | `tech` | Robotics/devices: real hardware photos or cutaways, bench diagrams, closeups. |
| **Physical Product** | `product` | `other` | Consumer goods/apparel: product whole in <=3 sections, varied angles, flat grounds. |
| **Service** | `service` | `other` | Law/clinics/agencies: human photography (staff, rooms, craft), partner logos, flat grounds. |
| **Place** | `place` | `other` | Cafes/hotels/shops: 12-20 photos lead, visit block on screen 2, trade palette, flat grounds. |

---

## 4. Design Standards & Token Library

Calibrated variables and font pairings live in `library/palettes.json` and `library/type.json`:

- **Typography (`library/type.json`):** Trade-matched pairings (`Geist` + `Geist Mono` for dev tools; `Manrope` + `Instrument Sans` for SaaS; `Fraunces`/`Newsreader` for literary/hospitality).
- **Color (`library/palettes.json`):** Calibrated contrast ramps (`--bg`, `--surface`, `--ink`, `--muted`, single accent); zero generic purple/violet gradients.
- **Spacing:** Modular 4px/8px scale (`4px`, `8px`, `12px`, `16px`, `24px`, `32px`, `48px`, `64px`, `96px`).

---

## 5. Deterministic 6-Step Execution Protocol

- **Step 0 -- Stack Setup:** Semantic `<header>`, `<main>`, `<section>`, `<footer>` inside one container (`max-w-[1440px] mx-auto px-6 md:px-12 lg:px-20`, yielding `1280px` content width at `lg:`). For React/Next.js CSS token & `HeroSection` integration templates, read [references/system.md](references/system.md).
- **Step 1 -- Anti-Slop Copy First:** Enforce [copy-rules.md](references/copy-rules.md) & [copy-registers-and-tells.md](references/copy-registers-and-tells.md): plain `<h1>` stating what is sold and for whom, 1 measurable fact above the fold, concrete verb CTAs (`Order a kettle`, `Start free trial`), zero filler ("seamless", "revolutionize", "elevate").
- **Step 2 -- Screen-by-Screen Viewports:** Plan explicit `1440x900` screens (`100svh`/`200svh`) with zero awkward fold cutoffs.
- **Step 3 -- Palette & Fonts:** Apply trade tokens from `library/type.json` and `library/palettes.json`.
- **Step 4 -- Component Assembly:** Fixed opaque `<header>` with `1px` hairline, zero scroll-triggered text reveals, authentic data instead of lorem ipsum, official SVGs.
- **Step 5 -- Throttled Visual Verification (Native CDP):**
  > **Do NOT run CDP/screenshots on routine CSS tweaks or minor edits.** Run browser verification **only** on initial full-page builds, persistent layout bugs, or explicit requests. Test `1440x900`, `1024x768`, `768x1024`, and `390x844` (`scrollWidth === clientWidth`, `>= 44x44px` touch targets).
  - **Engine boundary:** Optional fast broken-asset smoke checks (`--dump assets`) may use `obscura`, but `scrollWidth === clientWidth`, responsive layout/typography parity, touch targets, WebGL, and [references/perf.md](references/perf.md) CPU/LCP budgets require real Chromium CDP.

---

## 6. What Never to Do

- **NEVER** add scroll-jacking, text parallax, or unthrottled scroll-reveal fades.
- **NEVER** deploy violet/purple gradients unless rendering an authentic third-party brand mark (e.g., Stripe).
- **NEVER** exceed 4 live WebGL contexts or put WebGL shaders on non-technical pages.
- **NEVER** trigger CDP screenshot loops on trivial styling edits.

---

## 7. Reference Specifications Index

All specs live in `references/`:
- **Layout & Viewports:** [layout-v4.md](references/layout-v4.md), [sections.md](references/sections.md)
- **Design Tokens & Framework Integration:** [system.md](references/system.md), [backgrounds.md](references/backgrounds.md), [cards.md](references/cards.md)
- **Anti-Slop Copywriting:** [copy-rules.md](references/copy-rules.md), [copy-registers-and-tells.md](references/copy-registers-and-tells.md)
- **Motion & Visuals:** [motion.md](references/motion.md), [photos.md](references/photos.md), [icons.md](references/icons.md), [diagrams.md](references/diagrams.md)
- **Effects & Performance:** [effects-usage.md](references/effects-usage.md), [perf.md](references/perf.md)
