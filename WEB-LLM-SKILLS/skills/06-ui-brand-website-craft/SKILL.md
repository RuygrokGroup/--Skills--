---
name: 06-ui-brand-website-craft
description: >-
  Builds and refactors company websites and web applications at the craft level of figma.com and x.ai.
  Enforces the shared anti-AI tells contract, default Set B Part 2 hero + Part 3 section structure for every
  marketing page, 12-column geometry, one type family / two text colours / one accent, authentic product
  cutouts and photographs (zero mood stock), and native prebuilt Chrome DevTools visual verification.
  Trigger ONLY for frontend web design, landing pages, web applications (React, Next.js, HTML), UI styling,
  and layout verification. DO NOT trigger for backend APIs, database schemas,
  DevOps/CI pipelines, or video editing.
metadata:
  invocation: user-workflow
---

# Brand Website Craft

Build the website or web application a world-class company would ship: plain copy in a distinctive voice, the real product or domain subject shown on every screen, and an interface that looks crafted specifically for the client--not assembled from a generic template or vibecoded as an art piece. Clean is not premium. `figma.com` and `x.ai` represent the quality benchmark.

---

## 0. Precedence & Shared Contract

1. **Explicit brief requirements** win (serif headlines, cream grounds, diagrams, glow/orbs, etc. only when the brief asks).
2. Shared **[anti-ai-tells-contract.md](references/anti-ai-tells-contract.md)** (Set A + Set B Part 1) and **[product-page-default.md](references/product-page-default.md)** (Set B Part 2-3) win over older trade exceptions in this skill.
3. Then skill-specific craft (tokens, CDP verification, copy registers).

`06-ui-ui-visual-polish` and `06-ui-conversion-landing-pages` defer to the same two references for marketing surfaces.

---

## 1. Triggering Guidelines & Context Boundaries

- **Positive Triggers:** Full company websites, editorial brand experiences, storefront/hospitality/studio showcases, or complete site builds/redesigns in React, Next.js, Tailwind CSS, Vue, Svelte, Astro, or static HTML/CSS where visual craft looks generic or vibecoded.
- **Negative Triggers:** Do NOT trigger for backend services/APIs (`05-back-backend-service-patterns`), DB schemas (`05-back-relational-database-engineering`), DevOps/CI, video/audio editing, SaaS app shells (`06-ui-webapp-frontend-architecture`), or minor surgical styling fixes (`06-ui-ui-visual-polish`).

---

## 2. The Nine House Rules

These nine rules override everything else in this skill **except** Section 0 precedence and the shared anti-AI / product-page contract:

1. **No Captions Under Visuals (except Part 3 macro):** Never place explanatory captions or apologies under visuals; the single small corner caption on the Part 3 full-bleed macro is the only caption exception. Put legal credits in one discreet footer line.
2. **Every Visual Draws:** Every visual renders completely at `1440`, `1024`, `768`, and `390`px--zero empty canvases or broken placeholders.
3. **Default Structure Is Part 2 Then Part 3:** Hero follows [product-page-default.md](references/product-page-default.md) Part 2; every section below follows Part 3 in order. Continuous background; 140-200px section gaps on desktop; no seams or divider bands ([layout-v4.md](references/layout-v4.md)).
4. **Equal Content Edges:** Anchor all blocks strictly to symmetric page container gutters (`max-w-[1440px]` outer frame with `80px` desktop gutters yielding `1280px` content width / `1200px` content width for places; `24px` mobile gutters) with zero horizontal scroll. Strict 12-column grid.
5. **Restrained Micro-Interactions:** Cards lift `2px`, photos zoom `1.02-1.03`, buttons press (`scale(0.97)` utility / `translateY(1px) scale(0.985)` CTA). Hero motion is Part 2 step 6 only (slow float + one light sweep on the product). **Raycast Principle:** zero animation on shortcuts/palettes (`animation: none`). Respect `prefers-reduced-motion` ([motion.md](references/motion.md)).
6. **Real Photographs Over Stock:** Authentic client or licensed stand-in photography only; never pose stock models as staff. No dither / halftone / 1-bit filters on photos.
7. **Authentic Product Cutout & Brand Icons:** Feature the trade subject as the Part 2 cutout (UI window, hardware, venue, craft) and official full-color brand SVGs -- no hand-drawn lookalikes, no architecture/node diagrams unless the brief asks.
8. **Trade-Calibrated Subject, Flat Default Grounds:** Match domain subject and palette; default grounds are one flat colour or a real photograph. Tech glow/mesh/dither/orbs only if the brief explicitly asks.
9. **Fictitious Address Privacy Guard:** Render real brief-provided contact details cleanly; when omitted from the brief, use street/district only (no invented house numbers/postcodes/phones) and non-visible `.example` form stand-ins (`copy-rules.md`).

---

## 3. Industry & Trade Planning Archetypes

Classify the site before drafting markup. **Structure is always Part 2 + Part 3**; only the cutout subject and proof inventory change:

| Trade Archetype | Page Type | Site Kind | Subject for Part 2 cutout |
| :--- | :--- | :--- | :--- |
| **Software** | `software` | `software` | True-size product UI cutout / UI fragment (no architecture diagrams unless brief asks) |
| **Gaming** | `software` | `gaming` | Title / character / world key-art cutout; dark palette only if brief/tokens say so |
| **Tech Hardware** | `product` | `tech` | Real hardware photo or cutaway cutout |
| **Physical Product** | `product` | `other` | Product whole cutout on flat ground |
| **Service** | `service` | `other` | Craft / room / outcome photograph cutout |
| **Place** | `place` | `other` | Venue / counter / shopfront cutout; flat grounds |

---

## 4. Design Standards & Token Library

Calibrated variables and font pairings live in `library/palettes.json` and `library/type.json`:

- **Typography (`library/type.json`):** **One type family** for the whole page by default. Serif / Instrument Serif / multi-family pairings only when `briefOnly` and the brief asks. Heading letter-spacing between `0` and `-0.02em` (never tighter). Mono only for real code or Swiss spec labels (Part 3 tip 4).
- **Color (`library/palettes.json`):** Exactly two text colours (`--ink`, `--muted`) + one accent; zero opacity tints on text; zero generic purple/violet gradients; cream/beige/`#F4F1EA` grounds are brief-only.
- **Spacing:** Modular 4px/8px scale (`4px`, `8px`, `12px`, `16px`, `24px`, `32px`, `48px`, `64px`, `96px`); section gaps `140-200px` desktop per Part 3.

---

## 5. Deterministic Execution Protocol

- **Step 0 -- Stack Setup:** Semantic `<header>`, `<main>`, `<section>`, `<footer>` inside one container (`max-w-[1440px] mx-auto px-6 md:px-12 lg:px-20`, yielding `1280px` content width at `lg:`). For React/Next.js CSS token templates, read [references/system.md](references/system.md).
- **Step 1 -- Anti-Slop Copy First:** Enforce [copy-rules.md](references/copy-rules.md) & [copy-registers-and-tells.md](references/copy-registers-and-tells.md) plus the anti-AI contract. Concrete verb CTAs; zero filler; zero decorative quiet/calm/real; sourced numbers only.
- **Step 2 -- Part 2 Hero:** Build the hero in Part 2 order ([product-page-default.md](references/product-page-default.md)): ~92% name, cutout over type, key light + contact shadow, corner specs (~60% empty), one frosted control dock, float+sweep only.
- **Step 3 -- Part 3 Sections:** Build below-hero sections in Part 3 order on one continuous background: thesis -> sticky dissection -> macro -> asymmetric metric splits -> Swiss footnoted specs -> hung pull-quote -> conversion strip + wordmark.
- **Step 4 -- Palette & Fonts:** Apply non-`briefOnly` tokens from `library/type.json` and `library/palettes.json` unless the brief overrides.
- **Step 5 -- Throttled Visual Verification (Native CDP):**
  > **Do NOT run CDP/screenshots on routine CSS tweaks or minor edits.** Run browser verification **only** on initial full-page builds, persistent layout bugs, or explicit requests. Test `1440x900`, `1024x768`, `768x1024`, and `390x844` (`scrollWidth === clientWidth`, `>= 44x44px` touch targets).
  - **Engine boundary:** Optional fast broken-asset smoke checks (`--dump assets`) may use `obscura`, but layout/typography parity, touch targets, WebGL, and [references/perf.md](references/perf.md) CPU/LCP budgets require real Chromium CDP.
- **Step 6 -- Unified Pre-Ship Gate:** Run the full gate in [anti-ai-tells-contract.md](references/anti-ai-tells-contract.md) (Set A + Part 1 + Part 2 + Part 3) and fix anything that slipped in.

---

## 6. What Never to Do (defaults)

- **NEVER** ship anything on the deduped must-not-ship list in [anti-ai-tells-contract.md](references/anti-ai-tells-contract.md) unless the brief explicitly overrides a brief-override row.
- **NEVER** add scroll-jacking, text parallax, or fade-up-on-scroll on every section.
- **NEVER** deploy violet/purple gradients unless rendering an authentic third-party brand mark (e.g., Stripe) or the brief asks.
- **NEVER** use architecture/node diagrams, tech glow/mesh/dither/orbs, pulsing live dots, Instrument Serif, cream grounds, or arrow characters in CTAs as defaults.
- **NEVER** exceed 4 live WebGL contexts or put WebGL shaders on non-technical pages.
- **NEVER** trigger CDP screenshot loops on trivial styling edits.

---

## 7. Reference Specifications Index

All specs live in `references/`:
- **Anti-AI & Default Page Structure:** [anti-ai-tells-contract.md](references/anti-ai-tells-contract.md), [product-page-default.md](references/product-page-default.md)
- **Layout & Viewports:** [layout-v4.md](references/layout-v4.md), [sections.md](references/sections.md)
- **Design Tokens & Framework Integration:** [system.md](references/system.md), [backgrounds.md](references/backgrounds.md), [cards.md](references/cards.md)
- **Anti-Slop Copywriting:** [copy-rules.md](references/copy-rules.md), [copy-registers-and-tells.md](references/copy-registers-and-tells.md)
- **Motion & Visuals:** [motion.md](references/motion.md), [photos.md](references/photos.md), [icons.md](references/icons.md), [diagrams.md](references/diagrams.md)
- **Effects & Performance:** [effects-usage.md](references/effects-usage.md), [perf.md](references/perf.md)
