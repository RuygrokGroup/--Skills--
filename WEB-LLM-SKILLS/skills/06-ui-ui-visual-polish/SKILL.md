---
name: 06-ui-ui-visual-polish
description: Turns vibecoded, AI-looking UI into a designed interface with its own character. Finds a direction from the product itself, then strips AI tells across spacing, color, icons, copy, type, layout, details, visuals, and motion in 9 sequential passes. Use when the user asks to unslop, polish, redesign, or remove purple gradients, glows, emoji labels, sparkle badges, or uniform SaaS card slop in React, Tailwind, HTML, or CSS. Defer marketing conversion strategy/copy to 06-ui-conversion-landing-pages and full-site 1440x900 trade archetypes/CDP visual inspection to 06-ui-brand-website-craft (user workflow).
license: CC-BY-4.0
metadata:
  invocation: on-demand
  origin: unslop by Damir Sokolovsky
  author: Damir Sokolovsky
  x: https://x.com/heydamir
  site: https://heydamir.design/unslop
---

# Unslop

> **Attribution:** Created by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), licensed under CC BY 4.0. Keep this credit in any copy or adaptation. Also incorporates design-studio anti-template guardrails merged from `frontend-design`.

Vibecoded UI fails predictably: glowing surfaces, emoji labels, random spacing, shouting copy, cream/serif/terracotta or pitch-black/neon templates, dot-joined eyebrows, and uniform cards. **Unslopping fixes craft while keeping the product intact.** Restrained chrome leaves room for one or two purposeful content moments grounded in the product's world.

---

## Precedence & Skill Routing

1. Explicit brief requirements win.
2. Shared marketing contract wins on marketing/landing surfaces: [references/anti-ai-tells-contract.md](references/anti-ai-tells-contract.md) and [references/product-page-default.md](references/product-page-default.md) (mirrors of `06-ui-brand-website-craft`; keep in sync).
3. Then this skill's 9 passes (app/dashboard chrome may keep denser craft; marketing pages must still pass the shared pre-ship gate).

- **Aesthetic Refactor, Dashboard/App Craft & UI Polish (This Skill):** Surgical 9-pass redline cleanup, stripping AI tells, and bespoke product character.
- **Marketing Conversion Strategy & Copy:** Defer landing intake/AEO to `06-ui-conversion-landing-pages` (same shared contract).
- **Full Website Geometry & Trade Design Systems:** Defer Part 2-3 default structure, trade subjects, and CDP verification to `06-ui-brand-website-craft`.
- **Responsive Grids & A11y:** Defer to `06-ui-responsive-layout-system` and `06-ui-wcag-accessibility-architecture`.

---

## Execution Protocol

1. **Inspect Visually (Throttled CDP):** Review the codebase or render locally first. Only spin up native Chrome DevTools (CDP) screenshots for a major redesign overhaul, when stuck on a stubborn visual layout defect, or when the user explicitly requests it--never on routine minor edits.
2. **Audit Against AI Tells:** Record concrete issues via [references/signs.md](references/signs.md) (read [references/rtl.md](references/rtl.md) first for RTL locales -- RTL rules win where different). Check visual craft against [references/refs.md](references/refs.md) and [references/visuals.md](references/visuals.md).
3. **Scope the Intervention:**
   - **Heavy slop:** Run full Direction + 9 passes.
   - **Light slop:** Polish mode -- fix audited defects while keeping existing brand palette/type.
   - **No slop:** Confirm plainly, suggest 2-3 tiny tweaks max, do not rewrite good work.
4. **Lock 5-Line Direction Before Editing:**
   - **Product:** One plain sentence (what it does + for whom).
   - **Character:** 2-3 concrete words (ban generic words: *clean, modern, sleek, minimal, premium*).
   - **World:** Material/place the product belongs to (drives neutral tint + accent).
   - **Moments:** 1-2 focal areas carrying rich detail (chart, device preview, domain object).
   - **Signature:** 1 repeating craft detail unique to this product.
   *(Preserve real brand logos/colors/fonts; purple glows, sparkles, and gradient blobs are slop unless explicitly confirmed by user).*
5. **Apply 9 Ordered Passes (Using [references/tokens.md](references/tokens.md) & [references/passes.md](references/passes.md)):**
   1. **Spacing:** Strict 4px scale (`16px` panels, `20-24px` cards, `24-32px` page edges, `32-36px` sidebar rows); zero odd margin hacks like `mt-[13px]`.
   2. **Color:** One tinted neutral ramp; **marketing: exactly 2 text colours** (ink + one grey) + 1 chrome accent (`>= 4.5:1`). Apps may keep denser ramps but still ban surface gradients, colored glows, radial blobs, neon borders, cream/`#F4F1EA` defaults, and opacity-tinted text on marketing copy.
   3. **Icons:** Zero emoji / sparkle UI icons; one geometric SVG set (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide`; `16-18px`, `1.5` stroke), uniform aligned icon boxes. No gradient icon tiles.
   4. **Copy:** Specific headlines grounded in sourced facts; no `!`, greetings, hype filler, decorative quiet/calm/real, eyebrow labels, badge pills, arrow chars in CTAs, or interpunct separators. See shared contract.
   5. **Type:** **One type family** for marketing pages (serif / Instrument Serif / second family only if brief asks). Heading tracking `0` to `-0.02em` only. Weights `400-500` (rare `600`); zero italics for emphasis; sentence case; mono only for real code / Swiss specs; no SNAKE_CASE or ALL_CAPS labels.
   6. **Layout:** Preserve app shell (`240-280px` sidebar, fluid main) or hero scene/split (`1` primary + max `1` secondary CTA). On mobile, follow `06-ui-responsive-layout-system` (`>= 11px` floor strictly on compact read-only micro-labels; interactive inputs stay `>= 16px`).
   7. **Details:** Nested radii (`inner = outer - padding >= 4px`), ranked chart hierarchy + single highlight accent, varied grid rhythm, tactile focus/hover states. Apps may keep compact KPI rows without sparklines; marketing pages use Part 3 metrics/Swiss specs -- not bordered stat cards.
   8. **Visuals:** Replace generic blobs/3D filler with real UI previews or domain visuals. No architecture diagrams, dither/halftone on photos, ASCII/terminal art, or fake code-path decor as defaults (see [references/visuals.md](references/visuals.md), [references/effects.md](references/effects.md)).
   9. **Motion:** Strip infinite pulse/ping/shimmer, pulsing green live dots, fade-up-on-scroll every section, `transition-all`, bouncy springs, and card-container hover scale; animate strictly `transform`, `opacity`, and colors with one easing curve. Marketing heroes: Part 2 step 6 only.
6. **Verify & Report:** Run checklist below **and** the shared Set A / Set B pre-ship gate for marketing pages; re-render (max 3 renders); summarize changes per pass.

---

## Pre-Ship Checklist

- [ ] 5-line Direction locked; existing real brand preserved without template swaps
- [ ] Strict 4px spacing scale; aligned columns for icons, labels, and `tabular-nums` values
- [ ] Marketing: ink + one grey + one accent; zero opacity text tints; zero glows/hue blobs/neon borders/cream defaults unless brief asks
- [ ] Zero emoji/sparkle chrome; uniform geometric icons; sentence case; no eyebrows, badge pills, `01/02/03`, `*` separators, or arrow CTAs
- [ ] One type family on marketing pages; heading tracking `0`..`-0.02em`; weights `400-600`; no italics for emphasis; mono only for real code
- [ ] Spacing-first grouping; borders have a job; no card-internal dividers; no coloured left quote bars; no 3-up icon card rows
- [ ] Real product preview; no architecture diagrams / dither-on-photos / fake terminal decor unless brief asks
- [ ] No fade-up-every-section; no pulsing live dots unless brief asks; marketing motion = Part 2 step 6
- [ ] Shared contract pre-ship gate completed for marketing surfaces
- [ ] **Template test:** Changing the product name alone would break fit (character & signature are specific)
