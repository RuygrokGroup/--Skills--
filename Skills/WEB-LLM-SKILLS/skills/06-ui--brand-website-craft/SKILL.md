---
name: 06-ui--brand-website-craft
description: >-
  Builds and refactors company websites and web applications at the craft level of figma.com and x.ai.
  Enforces mathematical 1440x900 single-section viewport geometry, equal left and right margins, trade-specific
  color palettes and typography pairings, authentic product UI fragments and photographs (zero mood stock),
  quiet micro-interactions, anti-slop copy standards, and native prebuilt Chrome DevTools visual verification.
  Trigger ONLY for frontend web design, landing pages, web applications (React, Next.js, HTML), UI styling,
  and layout verification. DO NOT trigger for backend APIs, database schemas,
  DevOps/CI pipelines, or video editing.
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Brand Website Craft

Build the website or web application a world-class company would ship: plain copy in a distinctive voice, the real product or domain subject shown on every screen, and an interface that looks crafted specifically for the client—not assembled from a generic template or vibecoded as an art piece. `figma.com` and `x.ai` represent the quality benchmark.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building, designing, redesigning, restyling, polishing, or reviewing a marketing landing page, company website, SaaS platform, AI tool, developer tool, product storefront, cafe/hotel/studio showcase, or web application.
- Implementing frontend UI as static HTML/CSS or within an existing **React, Next.js, Tailwind CSS, Vue, Svelte, or Astro** project.
- A user reports that an interface looks "generic", "templated", "vibecoded", or "AI-made".
- Selecting trade-calibrated color tokens and Google Fonts pairings (`library/palettes.json`, `library/type.json`).
- Verifying responsive viewport geometry, alignment, and visual rhythm at `1440px`, `1024px`, `768px`, and `390px`.

### Negative Triggers (When NOT to Use)
- **Backend Architecture & APIs:** Do NOT trigger for backend controllers, serverless handlers, or REST/GraphQL endpoint logic (use `05-back--backend-service-patterns` or `05-back--rest-api-contracts`).
- **Database Engineering:** Do NOT trigger for database schemas, ORM queries, migrations, or SQL optimization (use `05-back--relational-database-engineering`).
- **DevOps, Cloud & CI/CD:** Do NOT trigger for container configs, GitHub Actions, or deployment pipelines (use `05-back--backend-service-patterns` or dedicated CI workflows).
- **Video Editing & Media Direction:** Do NOT trigger for video production or audio editing.
- **Micro-Redline Detail Fixes:** For quick surgical styling remediation without a full site build, consider `06-ui--ui-visual-polish`.

---

## 2. The Nine House Rules

These nine rules take precedence over everything else in this skill:

1. **No Captions or Descriptions Under Visuals:** Never place an explanatory caption or apology note under any photograph, render, or visual. Photo credits go into a single discreet footer line if legally required.
2. **Every Visual Draws:** Every visual must render fully at `1440`, `1024`, `768`, and `390` viewport widths—never an empty canvas or broken placeholder.
3. **One Section Per Screen:** At desktop (`1440x900`), the hero stands alone on the first screen. Every subsequent section is exactly one or two viewport screens tall (`100svh` or `200svh`). No secondary section heading may peek over the fold.
4. **Equal Left and Right Content Edges:** All content blocks anchor strictly to symmetric page container boundaries (`max-w-[1280px]` inside symmetric `80px` desktop gutters at `1440px`, or `max-w-[1200px]` on place pages; `24px` gutters on mobile) or the 12-column grid lines. Sideways horizontal scrolling or asymmetrical margins are strict failures.
5. **Quiet Micro-Interactions & Motion Discipline:**
   - Linked cards lift 2px, photos zoom 1.02–1.03 within their frames, buttons step on hover and press on click (`transform: translateY(1px) scale(0.985)` on `:active`), underlines draw smoothly.
   - **The Raycast Principle:** Never animate keyboard shortcuts or command palettes (`animation: none`).
   - **Physical Origin:** Tooltips, popovers, and floating menus scale from their trigger origin (`var(--transform-origin)`), entering from `scale(0.95)` with `opacity: 0`, never `scale(0)`.
   - **Stagger Restraint:** Stagger delays are 30–80ms non-uniform cascading; stagger is decorative and must never block user interaction.
   - No gratuitous 3D tilting, carousel wheels, or auto-cycling timed tabs. Every hero enters once on load; scroll effects respect `prefers-reduced-motion` with instant fallbacks.
6. **Real Photographs Over Stock:** Genuine photographs where they fit; licensed stand-in photographs when the client has none. Never use generic stock models passed off as real employees.
7. **Authentic Product UI & Real Brand Icons:** Software and tech pages feature live, realistic UI fragments and crisp architecture diagrams. Brand icons use authentic, full-color SVGs—never hand-drawn lookalikes.
8. **Trade-Calibrated Visual Budgeting:** Visual treatment matches domain reality. Tech and software pages feature crisp technical UI and subtle dark tones; cafes, bakeries, hotels, shops, and professional services receive natural lighting, rich typography, and authentic photography—zero gratuitous shaders.
9. **Fictitious Address Privacy Guard:** Never invent real house numbers, postcodes, or real personal phone numbers. Use street and district only; sample contact addresses anchor to `.example` domains.

---

## 3. Industry & Trade Planning Archetypes

Before drafting code or markup, classify the project into one of 6 archetypes:

| Trade Archetype | Page Type | Site Kind | Key Characteristics & Allowed Visuals |
| :--- | :--- | :--- | :--- |
| **Software** | `software` | `software` | SaaS, AI, dev tools, fintech. Product UI leads at true size in a full-width two-pane application showcase window. Card fragments, subtle architecture diagrams, real tool icons. |
| **Gaming** | `software` | `gaming` | Game launches, game studios. Title in `<h1>`, full-bleed world key art, dark aesthetic. |
| **Tech Hardware** | `product` | `tech` | Robots, drones, specialized hardware devices. Real hardware photos or 3D cutaways/renders (if requested). Bench diagrams and component closeups. |
| **Physical Product** | `product` | `other` | Consumer goods, furniture, apparel. Product whole in 3 sections maximum; new angles each screen. Clean flat grounds, swatches. |
| **Service** | `service` | `other` | Law firms, medical clinics, creative agencies. Human photography leads (staff, rooms, craftsmanship). Real partner logos, flat grounds. |
| **Place** | `place` | `other` | Cafes, bakeries, restaurants, boutique hotels, shops. 12–20 photographs lead the page; visit block on screen 2; trade-matched palette; flat grounds. |

---

## 4. Design Standards & Token Library

Design variables and typography pairings are defined in `library/palettes.json` and `library/type.json`:

- **Typography Pairings (`library/type.json`):** Select deliberate pairings matching the trade archetype (e.g., `Geist` + `Geist Mono` for developer tools; `Manrope` + `Instrument Sans` for modern SaaS; editorial serifs like `Fraunces` or `Newsreader` for literary/hospitality).
- **Color Palettes (`library/palettes.json`):** Pick calibrated contrast ramps with explicit `--bg`, `--surface`, `--ink`, `--muted`, and single-accent tokens. Avoid generic pure purple/violet gradients.
- **Spacing Scale:** Standard 4px/8px modular scale (`4px`, `8px`, `12px`, `16px`, `24px`, `32px`, `48px`, `64px`, `96px`).

---

## 5. Deterministic 6-Step Execution Protocol

### Step 0: Stack & Project Setup
- **Static Site:** Structure layout with semantic `<header>`, `<main>`, `<section>`, and `<footer>` elements sharing one symmetric page container boundary (`max-w-[1280px] mx-auto` inside `px-6 md:px-12 lg:px-20`).
- **Next.js / React Project:** Configure tokens in `app/globals.css` or Tailwind `@theme`, mapping CSS variables to background, surface, text, and border utilities.

### Step 1: Draft Anti-Slop Copy First
Write all copy prior to assembling components. Enforce [copy.md](references/copy.md) and [copy-voice.md](references/copy-voice.md):
- `<h1>` states plainly what is sold and for whom.
- 1 hard, measurable fact on the first screen.
- Buttons use an active verb and concrete object (e.g. `Order a kettle`, `Start free trial`).
- Zero empty marketing filler ("seamless", "revolutionize", "elevate", "cutting-edge").

### Step 2: Plan Viewports Screen by Screen
Define the layout as distinct 1440x900 screens (each section one or two viewport screens tall, `100svh` or `200svh`). Never allow ambiguous in-between heights that cause awkward cutoffs on load.

### Step 3: Select Calibrated Palette & Fonts
Select typography and color tokens from `library/type.json` and `library/palettes.json` matching the trade archetype.

### Step 4: Build Component by Component
- Apply one unified page container (`max-w-[1280px] mx-auto` inside symmetric `80px` desktop gutters, 12-column grid with `24px` gutters) across header, sections, and footer (`<header>` fixed opaque with `1px` hairline, zero scroll-triggered text reveals).
- Build sections inside `<main>` with consistent container padding.
- Embed authentic UI representations with real data rather than lorem ipsum.
- Use official SVG brand icons for integrations.

### Step 5: Visual Verification & Native CDP Protocol

> [!IMPORTANT]
> **Throttled CDP Execution Invariant:**
> **Do NOT invoke CDP or capture screenshots on routine minor edits or incremental styling tweaks.**
> Spin up CDP visual inspection **ONLY** when:
> 1. An initial full-page build or major layout overhaul is completed.
> 2. You are stuck on a persistent layout defect and require visual ground truth.
> 3. The user explicitly requests visual verification.

When visual inspection is required, use the environment's prebuilt CDP instance (e.g., Chrome DevTools MCP or browser subagent):

1. **Serve the Preview:** Run the local dev server (e.g., `npm run dev` or local static server).
2. **Navigate & Emulate Viewports:**
   - Desktop: `1440x900` — verify hero stands alone on screen 1, no awkward fold cuts, equal container margins.
   - Laptop / Small Desktop: `1024x768` — verify grid columns adjust gracefully without overlap.
   - Tablet: `768x1024` — verify multi-column sections collapse to 2 columns or stacked layouts.
   - Mobile: `390x844` — verify single-column flow, touch targets >= 44x44px, zero horizontal overflow (`scrollWidth === clientWidth`).
3. **Capture & Review:** Take screenshots at each key breakpoint, inspect visual hierarchy, alignment lines, and contrast, and make targeted adjustments.

---

## 6. Framework Integration Example (e.g., Next.js / React)

When integrating into a modern component framework (such as Next.js App Router + Tailwind):

1. **Token Integration (`app/globals.css`):**
   ```css
   :root {
     --bg: #0c0d0e;
     --ink: #f4f5f6;
     --accent: #ff4d00;
     --surface: #141618;
     --muted: #8a8f98;
     --font-display: 'Geist', sans-serif;
     --font-text: 'Geist', sans-serif;
   }
   ```

2. **Viewport Container Geometry:**
   ```tsx
   export function HeroSection({ children }: { children: React.ReactNode }) {
     return (
       <section className="relative w-full min-h-[900px] h-[100svh] max-h-[1080px] flex items-center justify-center overflow-hidden">
         <div className="w-full max-w-[1280px] mx-auto px-6 md:px-12 lg:px-20">
           {children}
         </div>
       </section>
     );
   }
   ```

---

## 7. What Never to Do

- **NEVER** add scroll-jacking, text parallax, or cards that fade in on unthrottled scroll listeners.
- **NEVER** pass off generic stock photography as the client's actual team or products.
- **NEVER** use violet or purple gradients in page design (accent, ground, or tint) unless rendering an authentic third-party trademark (e.g. Stripe logo).
- **NEVER** introduce hand-drawn lookalikes of real software brand logos; use authentic SVGs.
- **NEVER** exceed 4 live WebGL contexts, and never deploy WebGL shaders on non-technical pages (cafes, clinics, shops).
- **NEVER** spin up CDP screenshot loops on minor copy or CSS tweaks.

---

## 8. Reference Specifications Index

All reference files reside in `references/`:

- **Layout & Viewports:** [layout-v4.md](references/layout-v4.md), [sections.md](references/sections.md), [sections-library.md](references/sections-library.md)
- **Design Tokens & Systems:** [system.md](references/system.md), [backgrounds.md](references/backgrounds.md), [cards.md](references/cards.md)
- **Anti-Slop Copywriting:** [copy.md](references/copy.md), [copy-voice.md](references/copy-voice.md), [copy-tells.md](references/copy-tells.md), [copy-moves.md](references/copy-moves.md), [copy-registers.md](references/copy-registers.md)
- **Motion & Micro-Interactions:** [motion.md](references/motion.md)
- **Visuals, Photos & Icons:** [photos.md](references/photos.md), [icons.md](references/icons.md), [diagrams.md](references/diagrams.md)
- **Effects & Performance:** [effects-usage.md](references/effects-usage.md), [perf.md](references/perf.md)
