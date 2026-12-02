---
name: 06-ui-conversion-landing-pages
description: >-
  Complete system for building high-converting landing pages: conversion structure, layout archetypes, copywriting formulas, SEO/AEO, and strict visual rules (typography, spacing, nested radius, dark surfaces, hero layout, and motion). Use for marketing landing pages and conversion funnels; DO NOT use for backend APIs or database schemas.
metadata:
  invocation: on-demand
---

# Conversion Landing Pages

A landing page wins one intent: **one offer -> one audience -> one primary action.** Work through **Part A (Strategy & Copy)** before **Part B (Visual System)**. *(Full intake questions, output outline template, and ship checklist live in [references/intake-and-checklists.md](references/intake-and-checklists.md); token lookup tables live in [references/visual-system-tokens.md](references/visual-system-tokens.md).)*

---

## 1. Triggering Boundaries & Precedence

- **Use for:** Marketing landing pages, SaaS conversion funnels, product launches, waitlist pages, and conversion copy reviews.
- **Defer elsewhere:** Multi-screen 1440x900 editorial brand sites -> `06-ui-brand-website-craft`; SaaS app/dashboard shells -> `06-ui-webapp-frontend-architecture`; quick 9-pass visual de-slop -> `06-ui-ui-visual-polish`; backend/DB/auth -> `05-back-*`.
- **Precedence:** When a framework default conflicts with this skill, this file wins; explicit user requirements override defaults.

---

# PART A -- Strategy & Structure

## A1. Intake & Page Structure
Gather only missing brief fields from [references/intake-and-checklists.md](references/intake-and-checklists.md) in one compact batch for straightforward landing pages; if product scope/intent is ambiguous, defer to `02-disc-intent-elicitation` (one question at a time).

**Section Flow & Build Order (build incrementally section-by-section, never whole-page rewrites):**
1. **Above the Fold:** Outcome+audience Headline -> specific Subheadline -> 1 verb+object Primary CTA -> 1 proof signal -> real Hero visual.
2. **Mid Page:** Problem -> solution transition -> `3-5` outcome Benefits -> 3-step How It Works -> Social Proof beside claims.
3. **Bottom:** `6-12` Objection FAQs -> Risk Reversal -> Final CTA identical to top. *(Optional subtle single-fire SaaS tagline reveal right after hero or benefits.)*

## A2. Layout Archetypes & Conversion Rules
- **Choose & justify one layout:** **A** Classic Hero+Sections (visualizable product), **B** Long-Form Story (skeptical/complex offer), **C** Minimal Conversion (high-intent/waitlist), or **D** Comparison (`X vs Y` search intent).
- **Rules:** Match ad/traffic headline; strictly 1 primary CTA above the fold; lead with benefits + concrete numbers (*"Cut weekly reporting from 4h to 15m"*); never use *"Learn more"* or *"Submit"* CTAs; write **Bold benefit** + proof detail; never invent proof.
- **SEO & AEO:** `noindex` ad-only/ephemeral campaign pages; index evergreen intent pages with clear title/meta, internal links, and plain Q&A FAQ + schema.

---

# PART B -- Visual System

Full token matrices live in [references/visual-system-tokens.md](references/visual-system-tokens.md).

- **Typography & Copy Cleanliness:** Recommend distinct brand fonts (`Geist`, `Manrope`, `Poppins`, `Instrument Sans`, plus `Geist Mono` for code/tabular data). Avoid `Roboto`, `Arial`, `Open Sans`, `Helvetica`, and `Inter` on marketing landing pages (reserve `Inter` or `Geist` for dense technical webapps under `06-ui-webapp-frontend-architecture`). Zero italics, max weight `600`, no mid-sentence `-` hyphens, `text-wrap: balance` on headings, `text-wrap: pretty` on body, and sizes snapped strictly to Tailwind steps (`text-xs`..`text-9xl`) mapped to kebab-case styles (`heading-1`, `title-3`, `body-4`, `button-md`, `caption-2`).
- **Spacing, Radii & Flat Dark Surfaces:** Shared `4px` modular scale (`Spacing-0..900`, `4px-96px` inside `06-ui-brand-website-craft`'s `128px` macro scale), nested radii `inner = outer - gap` (floor `4px`), perimeter hairline borders only (no single-sided accent borders). For **standalone SaaS conversion funnels**, flat calibrated dark surfaces (`#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209`) are permitted; for full multi-screen brand/editorial sites, defer to `06-ui-brand-website-craft`'s near-black (`#0c0d0e`..`#141416`) palette tokens.
- **Hero, Icons & Realism:** Cap hero heading/subhead at `680px`; optional monochrome `<h1>` ink fade (`#FFFFFF` -> `#9B9B9B` dark; `#000000` -> `#666666` light) on standalone SaaS conversion heroes only. Geometric vector icons only (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide` when matching existing app UI; zero emojis or Material Icons). Zero hype words or `{{placeholder}}` DOM markers.
- **Motion, States & Scoped Nav:** Animate `transform`/`opacity` via `ease-[cubic-bezier(0.22,1,0.36,1)]` (`duration-500` layout, `duration-300` colors). Standalone SaaS conversion funnels may use a centered translucent floating nav bar and single-fire `IntersectionObserver` reveal (`<= 32px`, instant under `prefers-reduced-motion`); defer full multi-screen brand/editorial sites to `06-ui-brand-website-craft`'s fixed opaque header and zero scroll reveals. Include Hover, Active (`scale(0.97)`), Focus ring, shape-matched Skeleton loading, Empty state, inline field validation, and `>= 16px` mobile inputs (`06-ui-responsive-layout-system`).
