---
name: 06-ui--ui-visual-polish
description: Turns vibecoded, AI-looking UI into a designed interface with its own character. Finds a direction from the product itself, then strips AI tells across spacing, color, icons, copy, type, layout, details, visuals, and motion in 9 sequential passes. Use when the user asks to unslop, polish, redesign, or remove purple gradients, glows, emoji labels, sparkle badges, or uniform SaaS card slop in React, Tailwind, HTML, or CSS. Defer marketing conversion strategy/copy to 06-ui--conversion-landing-pages and full-site 1440x900 trade archetypes/CDP visual inspection to 06-ui--brand-website-craft (user workflow).
license: CC-BY-4.0
disable-model-invocation: true
metadata:
  invocation: router-on-demand
  origin: unslop by Damir Sokolovsky
  author: Damir Sokolovsky
  x: https://x.com/heydamir
  site: https://heydamir.design/unslop
---

# Unslop

> **Attribution:** Created by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), licensed under CC BY 4.0. Keep this credit in any copy or adaptation. Also incorporates design-studio anti-template guardrails merged from `frontend-design`.

Vibecoded UI fails predictably: glowing surfaces, emoji labels, random spacing, shouting copy, cream/serif/terracotta or pitch-black/neon templates, dot-joined eyebrows, and uniform cards. **Unslopping fixes craft while keeping the product intact.** Quiet chrome leaves room for one or two purposeful content moments grounded in the product's real world.

---

## Precedence & Skill Routing

- **Aesthetic Refactor, Dashboard/App Craft & UI Polish (This Skill):** Surgical 9-pass redline cleanup, stripping AI tells, neutral ramps, chart/stat-card hierarchy, and bespoke product character.
- **Marketing Conversion Strategy & Copy:** Defer landing page intake, copywriting formulas, and AEO structure to `06-ui--conversion-landing-pages`.
- **Full Website Geometry & Trade Design Systems:** Defer 1440x900 multi-screen archetypes, trade palettes, and throttled native CDP visual verification to `06-ui--brand-website-craft` (user workflow).
- **Responsive Grids & A11y:** Defer fluid breakpoints/`clamp()` and mobile touch/input floors (`>= 44x44px`, `>= 16px` editable inputs) to `06-ui--responsive-layout-system`, and WCAG 2.2 audits to `06-ui--wcag-accessibility-architecture`.

---

## Execution Protocol

1. **Inspect Visually (Throttled CDP):** Review the codebase or render locally first. Only spin up native Chrome DevTools (CDP) screenshots for a major redesign overhaul, when stuck on a stubborn visual layout defect, or when the user explicitly requests it—never on routine minor edits.
2. **Audit Against AI Tells:** Record concrete issues via [references/signs.md](references/signs.md) (read [references/rtl.md](references/rtl.md) first for RTL locales — RTL rules win where different). Check visual craft against [references/refs.md](references/refs.md) and [references/visuals.md](references/visuals.md).
3. **Scope the Intervention:**
   - **Heavy slop:** Run full Direction + 9 passes.
   - **Light slop:** Polish mode — fix audited defects while keeping existing brand palette/type.
   - **No slop:** Confirm plainly, suggest 2–3 tiny tweaks max, do not rewrite good work.
4. **Lock 5-Line Direction Before Editing:**
   - **Product:** One plain sentence (what it does + for whom).
   - **Character:** 2–3 concrete words (ban generic words: *clean, modern, sleek, minimal, premium*).
   - **World:** Material/place the product belongs to (drives neutral tint + accent).
   - **Moments:** 1–2 focal areas carrying rich detail (chart, device preview, domain object).
   - **Signature:** 1 repeating craft detail unique to this product.
   *(Preserve real brand logos/colors/fonts; purple glows, sparkles, and gradient blobs are slop unless explicitly confirmed by user).*
5. **Apply 9 Ordered Passes (Using [references/tokens.md](references/tokens.md) & [references/passes.md](references/passes.md)):**
   1. **Spacing:** Strict 4px scale (`16px` panels, `20–24px` cards, `24–32px` page edges, `32–36px` sidebar rows); zero odd margin hacks like `mt-[13px]`.
   2. **Color:** One tinted neutral ramp, 3 text roles, 1 chrome accent (`>= 4.5:1` contrast). Ban surface gradients, colored glows, radial blobs, neon borders, and UI/card gradient text *(optional monochrome subtle `<h1>` fade permitted only in dark conversion heroes under `06-ui--conversion-landing-pages`)*.
   3. **Icons:** Zero emoji UI icons; one geometric SVG set matching the codebase (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide`; `16–18px`, `1.5` stroke), uniform aligned icon boxes.
   4. **Copy:** Specific headlines grounded in real facts, no exclamation marks (`!`), no greetings, no hype filler (`seamless`, `revolutionize`, `supercharge`), no `PRO`/`New` sparkle pills.
   5. **Type:** Character-fitted pair (1 UI + max 1 mono/display), weights `400–500` (rare `600`; zero `700–900` slabs, zero italics), sentence case everywhere, `tabular-nums`, <80 char body measure.
   6. **Layout:** Preserve app shell (`240–280px` sidebar, fluid main) or hero scene/split (`1` primary + max `1` secondary CTA). On mobile, follow `06-ui--responsive-layout-system` (`>= 11px` floor strictly on compact read-only micro-labels; interactive inputs stay `>= 16px`).
   7. **Details:** Nested radii (`inner = outer - padding >= 4px`), ranked chart hierarchy + single highlight accent, KPI stat cards without decorative sparklines, varied grid rhythm, tactile focus/hover states.
   8. **Visuals:** Replace generic blobs/3D filler with real UI previews or domain visuals (see [references/visuals.md](references/visuals.md), [references/effects.md](references/effects.md)).
   9. **Motion:** Strip infinite pulse/ping/shimmer, `transition-all`, bouncy springs, and card-container hover scale; animate strictly `transform`, `opacity`, and colors with one easing curve.
6. **Verify & Report:** Run checklist below, re-render (max 3 renders), and summarize changes per pass.

---

## Pre-Ship Checklist

- [ ] 5-line Direction locked; existing real brand preserved without template swaps
- [ ] Strict 4px spacing scale; aligned columns for icons, labels, and `tabular-nums` values
- [ ] Neutral ramp + single accent (`>= 4.5:1`); zero glows, hue blobs, neon borders, or UI gradient text
- [ ] Zero emoji UI chrome; uniform geometric icon set; sentence case everywhere (no `01/02/03` or `A · B · C` template chrome)
- [ ] Weights `400–600`, no italics, no negative tracking on small text; mobile interactive inputs `>= 16px`
- [ ] Nested radii consistent; charts structured with 1 hero focal visualization; KPI cards free of filler sparklines
- [ ] Real hero visual or product preview; no animated layout properties (`width`/`height`/`top`/`left`) or unrequested motion loops
- [ ] **Template test:** Changing the product name alone would break fit (character & signature are specific)
