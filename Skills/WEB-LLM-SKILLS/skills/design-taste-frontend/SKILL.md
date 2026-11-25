---
name: design-taste-frontend
description: >-
  Builds and refactors company websites and web applications at the craft level of figma.com and x.ai.
  Enforces mathematical 1440x900 single-section viewport geometry, equal left and right margins, trade-specific
  color palettes and typography pairings, authentic product UI fragments and photographs (zero mood stock),
  trade-calibrated effect budgeting (WebGL strictly on tech/gaming; zero shaders on cafes/shops), quiet
  micro-interactions, anti-slop copy linting, and a headless Chrome verification finish gate.
  Trigger ONLY for frontend web design, landing pages, web applications (React, Next.js, HTML), UI styling,
  and layout verification. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas
  (Neon Postgres, Drizzle ORM), DevOps/CI pipelines, or video editing (use taste for video).
metadata:
  invocation: proactive-model
  origin: taste-skill-main (Leonxlnx)
---

# Design Taste Frontend (Taste Skill 2.5)

Build the website or web application a world-class company would ship: plain copy in a distinctive voice, the real product or domain subject shown on every screen, and an interface that looks crafted specifically for the client—not assembled from a generic template or vibecoded as an art piece. `figma.com` and `x.ai` represent the quality benchmark.

The skill operates from the `skills/design-taste-frontend/` directory. It requires Node 22+ and Chrome, Edge, or Chromium (ffmpeg optional for WebP/hero cropping). All scripts run dependency-free using native Node.js APIs and the Chrome DevTools Protocol.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building, designing, redesigning, restyling, polishing, or reviewing a marketing landing page, company website, SaaS platform, AI tool, developer tool, product storefront, cafe/hotel/studio showcase, or web application.
- Implementing frontend UI as static HTML/CSS or within an existing **React, Next.js, Tailwind CSS, Vue, Svelte, or Astro** project.
- A user reports that an interface looks "generic", "templated", "vibecoded", or "AI-made".
- Dealing trade-calibrated color tokens (`start.mjs deal`), Google Fonts pairings (`type.json`), or hero layouts (`layout/deal.mjs`).
- Running automated headless Chrome layout and viewport audits (`consistency.mjs`, `perf.mjs`, `shoot.mjs`).
- Linting marketing copy for LLM residue, clichés, and buzzwords (`copy-lint.mjs`).
- Running the pre-completion finish gate (`gate.mjs`) to verify zero UI defects before shipping.

### Negative Triggers (When NOT to Use)
- **Backend Architecture & APIs:** Do NOT trigger for NestJS controllers, Fastify plugins, AWS Lambda serverless handlers, or REST/GraphQL endpoint logic (use `backend-patterns` or `api-design`).
- **Database Engineering:** Do NOT trigger for Neon Postgres schemas, Drizzle ORM queries, migrations, or SQL optimization (use `postgres-patterns`).
- **DevOps, Cloud & CI/CD:** Do NOT trigger for Cloudflare Worker routing, Docker configs, GitHub Actions, or deployment pipelines (use `docker-patterns`).
- **Video Editing & Music Videos:** Do NOT trigger for music video direction, video pacing, or angelcore edits (use dedicated media workflows).
- **Micro-Redline Detail Fixes:** For quick 9-pass surgical styling remediation without a full site build, consider `unslop`.

---

## 2. The Nine House Rules

These nine rules take precedence over everything else in this skill:

1. **No Captions or Descriptions Under Visuals:** Never place an explanatory caption or apology note under any photograph, render, or visual. License and photo credits go into a single expandable footer line (`photos.mjs credits`).
2. **Every Visual Draws:** Every visual must render fully at `1440`, `1024`, `768`, and `390` viewport widths—never an empty canvas or blank placeholder.
3. **One Section Per Screen:** At desktop (`1440x900`), the hero stands alone on the first screen. Every subsequent section is exactly one or two screens tall (`--h: 1` or `2`). No secondary section heading may peek over the fold. (The sole exception is a live `photo-chapters` section spanning 3–4 screens).
4. **Equal Left and Right Content Edges:** All content blocks anchor strictly to container `.wrap` boundary lines or the grid columns. Sideways horizontal scrolling or asymmetrical margins are strict failures.
5. **Quiet Micro-Interactions & Motion Discipline:**
   - Linked cards lift 2px, photos zoom 1.02–1.03 within their frames, buttons step on hover and press on click (`transform: scale(0.97)` on `:active`), underlines draw smoothly, card loops cycle in 2.5–4s (restarting on hover).
   - **The Raycast Principle:** Never animate keyboard shortcuts or command palettes (`animation: none`).
   - **Physical Origin:** Tooltips, popovers, and floating menus scale from their trigger origin (`var(--transform-origin)`), entering from `scale(0.95)` with `opacity: 0`, never `scale(0)`.
   - **Stagger Restraint:** Stagger delays are 30–80ms non-uniform cascading; stagger is decorative and must never block interaction.
   - No gratuitous 3D tilting, carousel wheels, or auto-cycling timed tabs. Every hero enters once on load (`data-enter`); creative reveal moments load only when an optional `assets/moments` kit is installed.
6. **Real Photographs Over Stock:** Genuine photographs where they fit; licensed stand-in photographs when the client has none (clearly logged in the build report). Never use generic stock models passed off as real employees.
7. **Authentic Product UI & Real Brand Icons:** Software and tech pages feature live, rewritten HTML UI fragments (`assets/ui/`) and pulsing node diagrams (`assets/diagrams/`). Brand icons use authentic, full-color SVGs resolved by `scripts/icons.mjs`—never hand-drawn lookalikes.
8. **Trade-Calibrated Effect Budgeting:** Shader grounds (`assets/effects/`) and scroll scenes (`assets/scenes/`) are strictly confined to **Software, Gaming, and Tech** pages, capped at a maximum of 4 live WebGL contexts with static mobile/reduced-motion fallbacks. Places, cafes, bakeries, hotels, shops, and professional services receive photographs and typography with **zero WebGL**.
9. **Fictitious Address Privacy Guard:** Never invent real house numbers, postcodes, or real phone numbers. Use street and district only; contacts anchor to `.example` domains.

---

## 3. Industry & Trade Planning Archetypes

Before drafting code or markup, classify the project into one of 6 archetypes:

| Trade Archetype | `page type` | `site-kind` | Key Characteristics & Allowed Visuals |
| :--- | :--- | :--- | :--- |
| **Software** | `software` | `software` | SaaS, AI, dev tools, fintech. Product UI leads at true size in `app-frame`. Card fragments, pulsing architecture diagrams, real tool icons. Capped shader ground. |
| **Gaming** | `software` | `gaming` | Game launches, game studios. Title in `<h1>`, full-bleed world key art, immersive scroll scene, dark aesthetic. |
| **Tech Hardware** | `product` | `tech` | Robots, drones, specialized hardware devices. Real hardware photos or 3D cutaways/renders (if requested). Bench diagrams and component closeups. |
| **Physical Product** | `product` | `other` | Consumer goods, furniture, apparel. Product whole in 3 sections maximum; new angles each screen. Clean flat grounds, swatches, no WebGL unless 3D requested. |
| **Service** | `service` | `other` | Law firms, medical clinics, creative agencies. Human photography leads (staff, rooms, craftsmanship). Real partner logos, flat grounds, zero shader effects. |
| **Place** | `place` | `other` | Cafes, bakeries, restaurants, boutique hotels, shops. 12–20 photographs lead the page; visit block on screen 2; trade-matched palette; flat grounds, zero WebGL. |

---

## 4. Asset Family Service Matrix

| Requirement | Asset Source | Software & Gaming | Tech Hardware | Product & Service | Place | Reference Guide |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| Viewport Geometry | `assets/layout/` | Dealt hero | Dealt hero | Dealt hero | Place hero | `references/layout-v4.md` |
| Page Recipes | `assets/starter.html` | Software plan | Product plan | Service plan | Place plan | `references/sections.md` |
| Design Tokens | `assets/system.css` | Yes | Yes | Yes | Place tokens | `references/system.md` |
| Micro-Motion | `assets/motion/` | Yes | Yes | Yes | Yes | `references/motion.md` |
| Curated Photography | `scripts/photos.mjs` | Secondary | Lead | Lead | Lead (12–20) | `references/photos.md` |
| Brand & Tool Icons | `scripts/icons.mjs` | Yes | Yes | Real tools used | - | `references/icons.md` |
| UI Fragments | `assets/ui/` | Lead UI | Device app | Client tools | - | `references/cards.md` |
| Diagrams & Pulses | `assets/diagrams/` | 0–2 pulsing | 0–2 pulsing | 0–1 still | - | `references/diagrams.md` |
| Shader Grounds | `assets/effects/` | 1 max (capped) | 1 max (capped) | - (Forbidden) | - (Forbidden) | `references/effects-usage.md` |
| Creative Moments *(optional unbundled kit)* | `assets/moments/` (external add-on) | Optional 1–2 | Optional 1–2 | Optional photo/type | Optional photo/type | `references/moments.md` |
| Performance Budget | `scripts/perf.mjs` | Audited | Audited | Audited | Audited | `references/perf.md` |

---

## 5. Deterministic 6-Step Execution Protocol

### Step 0: Stack & Project Setup
- **Static Site:** Copy templates from `skills/design-taste-frontend/assets/` into `./assets` and begin from `assets/starter.html`.
- **Next.js / React Project:** Copy assets from `skills/design-taste-frontend/assets/` into `public/assets/`, import `:root` variables into `app/globals.css`, and map tokens into Tailwind configuration.

### Step 1: Arm the Finish Gate
Before authoring markup, register the build with the finish gate:
```bash
node skills/design-taste-frontend/scripts/gate.mjs --start index.html --kind <kind> --category "<what is sold>" --primary "<main action>"
```
*(For a running Next.js dev server, pass `--start http://localhost:3000/`; for a static export, pass `--start out/index.html --root out`).*

### Step 2: Draft Anti-Slop Copy First
Write all copy prior to assembling components. Enforce [copy.md](references/copy.md) and [copy-voice.md](references/copy-voice.md):
- `<h1>` states plainly what is sold and for whom.
- 1 hard, measurable fact on the first screen.
- Buttons use an active verb and concrete object (e.g. `Order a kettle`, `Start free trial`).
- Zero empty marketing filler ("seamless", "revolutionize", "elevate", "cutting-edge").
- Test copy immediately:
```bash
node skills/design-taste-frontend/scripts/copy-lint.mjs index.html --kind <kind>
```

### Step 3: Plan Viewports Screen by Screen
Define the layout as distinct 1440x900 screens (`--h: 1` or `--h: 2`). Never allow ambiguous in-between heights.

### Step 4: Algorithmic Dealing (Never Choose by Whim)
Run the dealers from the project root to generate layout, palette, and fonts:
```bash
# 1. Deal hero layout
node skills/design-taste-frontend/assets/layout/deal.mjs --type <software|product|service|place> --has photo,ui

# 2. Deal color palette and typography pairing for the specific trade
node skills/design-taste-frontend/scripts/start.mjs deal --page <kind> --trade <trade>

# 3. Output CSS variables and font links
node skills/design-taste-frontend/scripts/start.mjs css --page <kind> --palette <id> --type <id> --radius soft

# 4. Pick creative moments (optional — skips gracefully when assets/moments is not bundled)
node skills/design-taste-frontend/scripts/moments.mjs pick --page <kind> --count 1
```

### Step 5: Build Component by Component
- Apply `<html data-type data-radius data-buttons data-motion>`.
- Build sections inside `<main>` with `.wrap` boundaries.
- Software pages mount live UI fragments from `assets/ui/<name>/fragment.html`.
- Resolve all referenced brand SVGs to local files:
```bash
node skills/design-taste-frontend/scripts/icons.mjs scan index.html --out assets/icons --colour
```

### Step 6: Headless Chrome Verification & Finish Gate
Execute the comprehensive automated verification suite:
```bash
# 1. Copy lint
node skills/design-taste-frontend/scripts/copy-lint.mjs index.html --kind <kind>

# 2. Viewport & responsive consistency (1440, 1024, 820, 768, 390)
node skills/design-taste-frontend/scripts/consistency.mjs index.html --widths 1440,1024,820,768,390 --profile .taste-skill/chrome-check --page <kind>

# 3. Layout headline stress test
node skills/design-taste-frontend/assets/layout/check.mjs --url index.html --profile .taste-skill/chrome-layout

# 4. Performance & Core Web Vitals audit
node skills/design-taste-frontend/scripts/perf.mjs index.html --profile .taste-skill/chrome-perf

# 5. Final completion gate
node skills/design-taste-frontend/scripts/gate.mjs index.html
```

Fix any reported `[FAIL]` items. The build is complete only when the final gate output reads:
```
GATE: PASS
```

---

## 6. Ruygrok Group Platform & Next.js Integration Guide

When applying `design-taste-frontend` within the Ruygrok Group **Next.js + TypeScript + Cloudflare Workers** stack:

1. **Token Integration (`app/globals.css`):**
   Copy the `:root` variables generated by `start.mjs css` into `app/globals.css`. Configure Tailwind to reference these CSS variables:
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
2. **Next.js Viewport Components:**
   Ensure Next.js section components use CSS classes that enforce 1440x900 viewport math:
   ```tsx
   export function HeroSection({ children }: { children: React.ReactNode }) {
     return (
       <section className="relative w-full min-h-[900px] h-screen max-h-[1080px] flex items-center justify-center overflow-hidden" data-enter>
         <div className="w-full max-w-[1440px] px-8 mx-auto">
           {children}
         </div>
       </section>
     );
   }
   ```
3. **Running the Headless Checks Against Next.js:**
   Start the local Next.js development server:
   ```bash
   npm run dev # Runs on http://localhost:3000
   ```
   Run the gate against the live server URL:
   ```bash
   node skills/design-taste-frontend/scripts/gate.mjs --start http://localhost:3000 --kind software
   ```

---

## 7. What Never to Do

- **NEVER** add scroll-jacking, text parallax, or cards that fade in on scroll.
- **NEVER** pass off generic stock photography as the client's actual team or products.
- **NEVER** use violet or purple gradients in page design (accent, ground, or tint) unless rendering an authentic third-party trademark (e.g. Stripe logo).
- **NEVER** introduce drawn lookalikes of real software brand logos; use `icons.mjs` to resolve official SVGs.
- **NEVER** exceed 4 live WebGL contexts, and never deploy WebGL shaders on non-technical pages (cafes, clinics, shops).
- **NEVER** edit kit files (`assets/`, `scripts/`) to bypass a check; fix the page's own markup or log an explicit waiver in `.taste-skill/waivers.json`.

---

## 8. Reference Specifications Index

All reference files reside in `skills/design-taste-frontend/references/`:

- **Layout & Viewports:** [layout-v4.md](references/layout-v4.md), [sections.md](references/sections.md), [sections-library.md](references/sections-library.md)
- **Design Tokens & Systems:** [system.md](references/system.md), [backgrounds.md](references/backgrounds.md), [cards.md](references/cards.md)
- **Anti-Slop Copywriting:** [copy.md](references/copy.md), [copy-voice.md](references/copy-voice.md), [copy-tells.md](references/copy-tells.md), [copy-moves.md](references/copy-moves.md), [copy-registers.md](references/copy-registers.md)
- **Motion & Micro-Interactions:** [motion.md](references/motion.md) *(plus optional external [moments.md](references/moments.md) kit if installed)*
- **Visuals, Photos & Icons:** [photos.md](references/photos.md), [icons.md](references/icons.md), [diagrams.md](references/diagrams.md)
- **Effects & Optional Scenes:** [effects-usage.md](references/effects-usage.md), [effects-creative.md](references/effects-creative.md) *(optional unbundled 3D/scene docs: [effects-objects.md](references/effects-objects.md), [scenes.md](references/scenes.md))*
- **Verification & Gating:** [gate.md](references/gate.md), [perf.md](references/perf.md)
