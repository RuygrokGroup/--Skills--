# Effects usage

Rules for visual effects, budgets, and placement across trade archetypes. An effect encompasses anything a shader,
canvas, WebGL context, or complex visual treatment creates: subtle background washes, interactive visual components, 3D product renders, and interactive sections. `cards.md` governs card details; `motion.md` governs timing.

## The Gate (House Rule 8: Trade-Calibrated Visual Budgeting)

Effects are permitted **strictly** on site-kind tech, software, and gaming (AI and developer tools count as software), and on product pages with technical hardware subjects. They are **strictly forbidden** on place, physical product brands/shops, service firms, medical clinics, or boutique hospitality (site-kind other).

### On Site-Kind Other (Place, Service, Shop, Clinic, Craft)
Photographs, authentic typography, and flat neutral CSS colors carry the entire page. Banned:
- Canvas and WebGL contexts
- Autoplay video, complex CSS gradients, SVG pattern or texture grounds
- `backdrop-filter`, CSS filters, `mix-blend-mode`, glassmorphism, artificial grain, halftone, dither, duotone
- Gratuitous custom cursors or heavy scroll/animation libraries
Allowed:
- The hero's clean single entrance
- High-resolution authentic photographs (client or vetted stand-ins)
- Real brand SVG icons, clean architecture diagrams (not on places)
- On a physical product whose brief asks for 3D: a clean, still product render on flat ground

## What Each Kind Gets

| Visual Dimension | Tech / Software / Gaming | Product / Service (Other) | Place (Hospitality / Shop) |
|---|---|---|---|
| Lead Visual | Real UI capture, hardware photo/render, or game art | Authentic client photograph (or vetted stand-in) | Authentic photography (or region landscape) |
| Live Effects | At most 1 subtle live effect | None | None |
| Card Grounds | Flat `--surface` or single quiet wash | Flat `--surface` token | Flat `--surface` token |
| Interaction Beats | 1 to 2 subtle interactive sections | 1 subtle interaction (photo cross-fade/focus) | Photo- or type-led only |
| Diagram Cards | 0 to 2, subtle pulse | 0 or 1, static | None |
| CSS Grounds | 0 to 2 subtle neutral grounds (`backgrounds.md`) | Flat neutral tokens | Flat neutral tokens |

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
- **NEVER** apply a filter, dither, or artificial grain over an authentic photograph.
- **NEVER** put a live, continuously moving canvas inside a small interactive card.
- **NEVER** place an explanatory caption or apology note under any visual.
- **NEVER** use violet or purple gradient fills in site design.
