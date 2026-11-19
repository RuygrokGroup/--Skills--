---
name: frontend-design-direction
description: Set an ECC-specific frontend design direction for production UI work. Use when building or improving websites, dashboards, applications, components, landing pages, visual tools, or any web UI that needs stronger product-specific design judgment and anti-AI-slop aesthetics.
metadata:
  origin: community / Anthropic frontend-design integration
---

# Frontend Design Direction

Use this skill when the work is not just making UI function, but making it feel
purposeful, polished, and appropriate to the product domain without falling into
templated AI defaults.

Source: Synthesized from community PR #1659 (`linus707`) and Anthropic's canonical
`frontend-design` studio guidelines.

## When to Use

- The user asks to build a web page, app, dashboard, artifact, component, or UI.
- The user asks to make an interface more polished, distinctive, beautiful, or
  less generic.
- The implementation needs visual hierarchy, typography, color, motion, layout,
  and interaction choices.
- The current UI works but reads as flat, generic, templated, or mismatched to
  the audience.

## Design Direction & Studio Methodology

Approach each interface as a design studio giving every product a distinct visual
identity grounded in the subject's vernacular.

Before coding, choose a specific direction:

1. **Purpose:** What exact job does the interface perform?
2. **Audience:** Who repeats this workflow, and what do they scan first?
3. **Tone:** Utilitarian, editorial, playful, industrial, refined, technical,
   maximal, minimal, dense, calm, or another explicit direction.
4. **Memorable detail:** One deliberate aesthetic anchor. Spend your boldness in
   one place; keep everything around it quiet, disciplined, and restrained.
5. **Constraints:** Framework, accessibility, performance, responsiveness, and
   existing design system.

Match the direction to the domain. A SaaS operations tool should usually be
dense, quiet, and scannable. A portfolio, launch page, game, or editorial piece
can be more expressive. Never force a landing-page composition onto a daily-use tool.

## The Two-Pass Workflow

1. **Pass 1: The Design Plan**
   - **Color:** Define a core base palette of 4-6 named hex values.
   - **Type:** One or two typefaces maximum with explicit roles, intentional scale,
     weights, and line-heights (<80 character line lengths).
   - **Layout:** ASCII wireframe or prose structure. Choose alignment deliberately
     (left, center, justified).
   - **Principles:** High-level guidance for what makes this interface unique.
2. **Pass 2: Anti-Default Review & Build**
   - Review the plan against the 5 telltale AI defaults below. If any element matches
     a generic default, revise it before writing code.
   - Build cleanly with robust CSS selector specificities.

## Anti-Patterns: The 5 AI-Generation Tells to Avoid

Unless the user's prompt explicitly requests one of these aesthetics, eliminate
these unmotivated defaults:

1. **The Claude Cream Palette:** Warm cream background (`~#F4F1EA`) with high-contrast
   serif display text and terracotta/warm-clay accents (`~#D97757`).
2. **The Terminal Dark Default:** Pitch-black background with a single neon acid-green
   or harsh vermilion accent.
3. **The Artificial Broadsheet:** Hairline borders on everything, zero border-radius,
   and dense newspaper-style column dumps on a web app.
4. **The Generic SaaS-Card Kit:** Content chopped into identical rounded cards, uniform
   border-radii regardless of hierarchy, the same soft grey shadow (`rgba(0,0,0,.1)`),
   and decorative purple/mesh gradient washes.
5. **Template Chrome & Micro-Gimmicks:**
   - Tracked-out ALL-CAPS eyebrow labels above every heading.
   - Meta strings joined with middle dots (`Feature A · Feature B · Feature C`).
   - Labels constructed as `WORD — fragment` with spaced em dashes.
   - Monospace font randomly applied to small data labels.
   - `→` automatically appended to every button and link.
   - Numbered markers (`01 / 02 / 03`) on content that is not an actual sequence.

## Implementation Guidance

- Build the actual usable experience as the first screen unless the user
  explicitly asks for marketing copy.
- Use existing project components, tokens, icon libraries, and routing patterns
  before introducing a new visual system.
- Use real or generated visual assets when the interface depends on images,
  products, places, people, gameplay, charts, or inspectable media.
- Prefer contextual typography and spacing over generic oversized hero text.
- Keep palettes multi-dimensional: avoid a UI dominated by one hue family.
- Use CSS variables or existing design tokens so the direction remains
  coherent across states.
- Design responsive constraints explicitly: grids, aspect ratios, min/max
  sizes, stable toolbars, and fixed-format controls should not shift when labels
  or hover states appear.
- Use motion sparingly but deliberately. A single orchestrated reveal or transition
  that answers user interaction is far superior to scattered hover animations on every card.
- Verify text fit on mobile and desktop. Long labels must wrap or resize
  cleanly rather than overflowing.

## Review Checklist

- [CHECK] The first viewport immediately communicates the product, workflow, or object.
- [CHECK] The visual hierarchy supports scanning and repeated daily use.
- [CHECK] Typography fits the container and avoids template chrome.
- [CHECK] Color choices have contrast (WCAG AA/AAA compliant) and avoid AI palette tells.
- [CHECK] Icons are used for familiar tool actions where available.
- [CHECK] Responsive layout has stable dimensions across screen sizes.
- [CHECK] Boldness is spent in one memorable place rather than cluttered decorative flourishes.
- [CHECK] The result matches the repo's existing frontend conventions.
