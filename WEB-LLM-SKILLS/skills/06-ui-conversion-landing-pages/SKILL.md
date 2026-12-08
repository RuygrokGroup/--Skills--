---
name: 06-ui-conversion-landing-pages
description: >-
  Complete system for building high-converting landing pages: conversion structure, layout archetypes,
  copywriting formulas, SEO/AEO, and strict visual rules. Defaults to the shared anti-AI tells contract and
  Set B Part 2 hero + Part 3 section structure. Use for marketing landing pages and conversion funnels;
  DO NOT use for backend APIs or database schemas.
metadata:
  invocation: on-demand
---

# Conversion Landing Pages

A landing page wins one intent: **one offer -> one audience -> one primary action.** Work through **Part A (Strategy & Copy)** before **Part B (Visual System)**. *(Full intake questions, output outline template, and ship checklist live in [references/intake-and-checklists.md](references/intake-and-checklists.md); token lookup tables live in [references/visual-system-tokens.md](references/visual-system-tokens.md).)*

---

## 1. Triggering Boundaries & Precedence

- **Use for:** Marketing landing pages, SaaS conversion funnels, product launches, waitlist pages, and conversion copy reviews.
- **Defer elsewhere:** Multi-screen editorial brand sites -> `06-ui-brand-website-craft`; SaaS app/dashboard shells -> `06-ui-webapp-frontend-architecture`; quick 9-pass visual de-slop -> `06-ui-ui-visual-polish`; backend/DB/auth -> `05-back-*`.
- **Precedence:**
  1. Explicit brief / user requirements win.
  2. Shared contract: [references/anti-ai-tells-contract.md](references/anti-ai-tells-contract.md) and default structure [references/product-page-default.md](references/product-page-default.md) (mirrors of `06-ui-brand-website-craft`; keep in sync).
  3. Then this skill's conversion strategy/copy formulas.
  When a framework default conflicts with this file, this file wins **after** the shared contract.

---

# PART A -- Strategy & Structure

## A1. Intake & Page Structure
Gather only missing brief fields from [references/intake-and-checklists.md](references/intake-and-checklists.md) in one compact batch for straightforward landing pages; if product scope/intent is ambiguous, defer to `02-disc-intent-elicitation` (one question at a time).

**Section Flow & Build Order (defaults to Part 2 then Part 3):**
1. **Part 2 Hero:** Product name ~92% width, cutout over type, key light + contact shadow, corner specs (~60% empty), one frosted control dock with **one** solid primary CTA + price/finish, float+sweep only.
2. **Part 3 below hero (in order):** Thesis band -> 55/45 sticky dissection -> full-bleed macro -> asymmetric 7/5 & 4/8 metric splits -> Swiss footnoted specs -> hung pull-quote -> conversion strip + oversized wordmark.
3. **Strategy content** (benefits, how-it-works, FAQ, risk reversal) is written into those Part 3 bands as plain sentences and sourced facts -- **not** as 3-up icon cards, bordered stat cards, or numbered `01 / 02 / 03` feature rows.

## A2. Layout Archetypes & Conversion Rules
- **Choose & justify one conversion archetype** for messaging density: **A** Classic, **B** Long-Form Story, **C** Minimal, or **D** Comparison -- but **chrome/structure still follows Part 2-3**.
- **Rules:** Match ad/traffic headline; strictly 1 primary CTA above the fold; lead with benefits + concrete **sourced** numbers; never use *"Learn more"* or *"Submit"*; never invent proof; never decorative quiet/calm/real.
- **SEO & AEO:** `noindex` ad-only/ephemeral campaign pages; index evergreen intent pages with clear title/meta, internal links, and plain Q&A FAQ + schema.

---

# PART B -- Visual System

Full token matrices live in [references/visual-system-tokens.md](references/visual-system-tokens.md). Marketing surfaces must also pass the shared pre-ship gate.

- **Typography & Copy Cleanliness:** **One type family** (Geist, Manrope, Poppins, Instrument Sans, etc. -- not Instrument Serif unless brief asks). Mono only for real code / Swiss spec labels. Zero italics for emphasis, max weight `600`, heading tracking `0` to `-0.02em`, sentence case, no heading-end periods, no eyebrows/pills/sparkles, no arrow characters in CTAs, no interpuncts (`*`). Avoid `Roboto`, `Arial`, `Open Sans`, `Helvetica`, and `Inter` on marketing pages.
- **Colour:** Exactly two text colours (ink + one muted grey) + one accent. No opacity tints on text. No cream/`#F4F1EA` grounds unless brief asks. No purple/violet/pink gradients or glow blobs unless brief asks.
- **Spacing, Radii & Surfaces:** Shared `4px` modular scale; button radius `8-16px`; solid primary buttons only; spacing-first grouping (borders must have a job); no card-internal dividers; no coloured left borders on quotes; continuous background with 140-200px section gaps.
- **Hero, Icons & Realism:** Part 2 hero only. Geometric vector icons (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide`); zero emojis/sparkles. Show the real product -- no architecture diagrams, fake terminal decor, or dither/halftone on photos unless the brief asks.
- **Motion, States & Nav:** Fixed opaque header (no floating blurred nav by default). **No fade-up-on-scroll on every section; no opacity tagline reveals; no pulsing live dots** unless the brief asks. Hero motion = slow float + one light sweep on the product only. Animate `transform`/`opacity` via `ease-[cubic-bezier(0.22,1,0.36,1)]`. Include Hover, Active (`scale(0.97)`), Focus ring, skeleton/empty/validation states, and `>= 16px` mobile inputs (`06-ui-responsive-layout-system`).
