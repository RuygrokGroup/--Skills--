# Effects usage

Rules for visual effects, budgets, and placement across trade archetypes. An effect encompasses anything a shader,
canvas, WebGL context, or complex visual treatment creates: subtle background washes, interactive visual components, 3D product renders, and interactive sections. `cards.md` governs card details; `motion.md` governs timing.

## The Gate (House Rule 8: Trade-Calibrated Visual Budgeting)

Effects are permitted **strictly** on site-kind tech, software, and gaming (AI and developer tools count as software), and on product pages with technical hardware subjects. They are **strictly forbidden** on place, physical product brands/shops, service firms, medical clinics, or boutique hospitality (site-kind other).

### Defaults for every marketing page
Photographs, authentic typography, flat grounds, and the Part 2 product cutout carry the page ([product-page-default.md](product-page-default.md)). **Banned as defaults** (brief override only where the contract allows):
- Canvas/WebGL, complex CSS gradients, glow blobs / gradient orbs
- Artificial grain, halftone, dither, duotone on photos or as page craft
- Architecture / node diagrams on marketing pages (show the actual product UI / subject instead)
- `backdrop-filter` / glassmorphism **except** the single Part 2 frosted control dock
- Fade-up-on-scroll on every section; pulsing green live status dots
- Fake code comments, file paths, terminal prompts, ASCII art, spinning globes, or terminal art as decoration
Allowed by default:
- Part 2 hero motion (slow float + one light sweep on the product only)
- High-resolution authentic photographs (client or vetted stand-ins); no dither/halftone/1-bit filters on them
- Real brand SVG icons and true-size product UI cutouts
- On a physical product whose brief asks for 3D: a clean, still product render on flat ground

## What Each Kind Gets (defaults)

| Visual Dimension | All marketing trades (default) | Brief-only extras |
|---|---|---|
| Lead Visual | Part 2 cutout of the real subject | 3D live render if brief asks |
| Live Effects | Part 2 step 6 only | One additional tech effect if brief asks |
| Card Grounds | Flat / spacing-first (no outline-every-card) | Soft wash if brief asks |
| Diagram Cards | None on marketing pages | Architecture/node graphs if brief asks |
| CSS Grounds | One flat colour or real photograph | Glow/mesh/dither only if brief asks |

**The Subject Always Comes Before the Effect:** An effect must never stand where the product, device, or place should be. Hardware with no client photos takes stand-in photos of that kind of machine in use; games lead with world key art or setting photography.

## Technical Budget (Tech / Software Only)

- **One Live Effect:** At most one live canvas effect on the entire page (in the hero or one featured visual frame). Never behind body copy, and never a full-page scroll canvas.
- **Context Limit:** At most 4 live WebGL contexts simultaneously (DevTools audit will flag performance degradation above 4).
- **Graceful Degradation:** Every live effect must render an immediate still poster on load, hold still under `prefers-reduced-motion`, and degrade gracefully to a clean SVG/static visual if WebGL is unavailable or on small mobile devices (<768px).
- **Resolution Cap:** Render at 1 sample per CSS pixel or less (0.75 when large), capped at ~1.5 megapixels regardless of device pixel ratio. Particle counts and ray marching should run at half resolution and <=30fps.
- **Automatic Pause & WCAG 2.2.2 Control:** Off-screen canvases and background tabs must pause their animation loop (`requestAnimationFrame` gated via `IntersectionObserver`). Any autonomous loop or moving visual running longer than **5 seconds** must include a visible, accessible circular pause/play toggle button in a non-occluding corner (never overlapping copy or clipped UI). Hide the pause control and hold a still frame under `prefers-reduced-motion`.

## Placement & Component Craft Standards

- **The Effect:** Placed strictly in the hero or inside a single dedicated visual showcase frame under a section heading.
- **Card Panels & Realistic Product UI:** Feature cards remain legible on flat `--surface` fills. Feature card inset panels must show **realistic, domain-authentic product UI** with real labels, states, and data (e.g., an actual code diff, invoice, payout list, or booking flow)--never empty placeholder frames or centered floating toy dialogs.
- **Restraint on Micro-Surfaces:** Never apply shiny, glass, silk, metallic, or moving textures inside small UI pills, chips, badges, or chart bars. Keep micro-surfaces crisp, flat, or low-contrast using solid tokens (`--surface` / `--accent`).
- **Authentic Maps vs. Fake Contours:** For visit or contact sections where the brief provides a street address, render genuine **OpenStreetMap** vector/SVG street, water, and park data (static, never animated on non-tech pages, with attribution in the footer credits line) or show a real exterior photograph of the location. Never use abstract contour lines or dot patterns to fake a map.
- **Contrast:** Every piece of text must maintain >= 7:1 contrast against its background (headings >= 4.5:1).

## Strict Invariants ("Never")

- **NEVER** apply a live effect, WebGL shader, or textured gradient to a non-technical page (cafes, clinics, hospitality, boutique brands).
- **NEVER** apply a filter, dither, halftone, or 1-bit effect over an authentic photograph (Set A #18 / Set B Part 1 #20).
- **NEVER** put a live, continuously moving canvas inside a small interactive card.
- **NEVER** place an explanatory caption or apology note under any visual except the single Part 3 macro corner caption.
- **NEVER** use violet or purple gradient fills in site design unless rendering an authentic third-party mark or the brief asks.
- **NEVER** ship architecture/node diagrams on marketing pages unless the brief asks.
