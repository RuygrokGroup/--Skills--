---
name: 06-ui--conversion-landing-pages
description: >-
  Complete system for building high-converting landing pages: customer intake questions, conversion page structure, layout archetype selection, conversion copywriting formulas, SEO/AEO, and strict visual rules for typography, spacing, corner radius, dark backgrounds, hero layout, and motion. Use whenever building, styling, or writing copy for marketing landing pages, public websites, or conversion funnels. DO NOT trigger for backend APIs, database schemas, or authentication providers.
metadata:
  invocation: proactive-model
---

# Conversion Landing Pages

A landing page is not a homepage. A homepage serves multiple intents. A landing page wins one intent:

**one offer -> one audience -> one primary action.**

This skill has two halves:
- **Part A:** Decides what the page says and how it is structured (strategy, intake, layout, conversion copy, build order).
- **Part B:** Non-negotiable visual system (Tailwind typography scale, named text styles, strict spacing tokens, nested corner radius, dark mode surfaces, hero gradient, motion curves, optional SaaS tagline reveal).

Always work through Part A before touching Part B.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building, designing, styling, reviewing, or writing copy for marketing landing pages, public websites, SaaS conversion pages, product launch pages, or waitlist funnels.
- Selecting landing page layout archetypes (Classic Hero + Sections, Long-Form Story, Minimal Conversion, Comparison).
- Drafting conversion headlines, subheadlines, primary CTAs, benefit bullets, objection-handling FAQs, and risk-reversal offers.
- Applying single-page visual tokens: Tailwind type scale, named text styles (Heading 1-6, Title 1-5, Body 1-6, Button, Caption), spacing tokens (Spacing-0 to 900), nested radius formula (`inner = outer - gap`), and scroll-triggered tagline reveal sections.

### Negative Triggers (When NOT to Use)
- **Backend Architecture & APIs:** Do NOT trigger for backend APIs, serverless handlers, or REST/GraphQL endpoint logic (use `05-back--backend-service-patterns` or `05-back--rest-api-contracts`).
- **Database Engineering:** Do NOT trigger for database schemas, ORM queries, migrations, or SQL optimization (use `05-back--relational-database-engineering`).
- **Authentication & Security:** Do NOT trigger for auth providers, SSO tokens, or JWT verification (use `05-back--application-security-audit`).
- **Full Website Viewport Geometry & Trade Design Systems:** For multi-screen 1440x900 viewport math, trade archetypes, and throttled native CDP visual verification, load `06-ui--brand-website-craft` only when explicitly invoked as a user workflow.
- **Micro-Redline Remediation:** For quick 9-pass surgical UI de-slopping on existing code, use `06-ui--ui-visual-polish`.

---

## Scope & Precedence

Apply to all public web UI work: landing pages, marketing sites, components, prototypes, and conversion design reviews. When a rule here conflicts with a framework default, this file wins. When the user's explicit prompt conflicts with a rule, the user wins.

---

# PART A -- Strategy and Structure

## A1. Intake

Gather these before designing or writing. Ask only for what is missing, and ask in one batch rather than one question at a time.

**Purpose**
- What is the ONE primary action? (trial, demo, buy, waitlist, download)
- What is the offer, exactly what do they get?
- What counts as a conversion? (click, signup, purchase)

**Audience and context**
- Who is the ICP (Ideal Customer Profile)?
- What problem are they trying to solve?
- Top three objections, meaning why they do not convert today
- Traffic source: ads, search, social, email
- What do visitors already know when they land?

**Proof and assets**
- Proof points: logos, testimonials, numbers, case studies
- Screenshots, demo video, product GIFs
- Guarantees, refund terms, cancellation terms

**Constraints**
- Brand voice: casual or professional
- Design direction: minimal editorial, playful 3D, glass UI
- Mobile priority?

If the user cannot answer, make a reasonable assumption, state it in one line, and continue. Do not stall the build.

## A2. Page Structure

**Above the fold (required)**
1. Headline: outcome plus audience
2. Subheadline: clarifies how and adds specificity
3. Primary CTA: clear verb plus what they get
4. One proof signal: logo strip, stat, or short testimonial
5. Hero visual: product screenshot, demo video, or a strong illustration

**Mid page (the argument)**
6. Problem to solution: one clear transition section
7. Benefits: three to five, outcome driven
8. How it works: three clear steps
9. Social proof: testimonials or a case study

**Bottom (objection handling)**
10. FAQ: six to twelve questions
11. Risk reversal: free trial, cancel anytime, money-back guarantee
12. Final CTA: identical to the top

For focused SaaS conversion pages, you may include the optional subtle single-fire tagline reveal section from B7 right after the hero or after benefits.

## A3. Layout Selection

Pick one and state the rationale:

| Type | Use when |
|---|---|
| **A. Classic hero plus sections** | The product is understandable from a hero screenshot. Most common. |
| **B. Long form story** | You need to educate and overcome skepticism for complex offers. |
| **C. Minimal conversion page** | High-intent traffic (email to known users), or a short offer like a download or waitlist. |
| **D. Comparison page** | Search intent includes alternatives ("X vs Y", "best for"). Usually paired with SEO pages. |

## A4. Conversion Rules

**Match message to source.** If traffic comes from ads, mirror the ad headline in the hero and keep the same promise and visual tone.

**Make the next step obvious.** One primary CTA. Never place competing CTAs above the fold.

**Write benefit first.** Features are what it does. Benefits are what that means for them.

**Be specific.**
- [BAD] "Save time and streamline"
- [GOOD] "Cut your weekly reporting from 4 hours to 15 minutes"

**Reduce risk.** Pick at least one: free trial, free plan, no credit card required, cancel anytime, money back guarantee.

**Treat objections as a section, not a footnote.** Move the FAQ earlier for high-friction offers. Put proof directly beside the claim it supports.

## A5. Copywriting

**Headline formulas**
- "{Outcome} without {pain}"
- "The {category} for {audience}"
- "Ship {result} in {time}"

**Subheadline.** One or two sentences. Clarify what it is and who it is for.

**CTA.** Verb plus what they get. Never "Learn more" or "Submit". Use "Start free trial", "Book a demo", "Get the checklist".

**Benefit bullets.** Bold benefit, then the proof or detail. Example: **Faster iteration** -- generate three layout variants in one click.

Note: the copy rules in B1 still apply. No hyphens inside sentences, no orphaned words.

## A6. Build Order

Work section by section, in this order:

1. Hero
2. Benefits
3. How it works
4. Proof
5. FAQ
6. Final CTA

Never rebuild the whole page on each iteration. Building section by section preserves control and keeps diffs reviewable.

## A7. SEO and AEO

**Do not index** ad-only campaign pages or highly time-bound offers. Use `noindex` or keep them behind a non-indexed path.

**Do index** evergreen offers and pages where search intent matches the promise. Add a clear title and meta description, internal links from the homepage and feature pages, and the FAQ in plain question-and-answer form for Answer Engine Optimization (AEO). Add FAQ schema if appropriate.

## A8. Pitfalls

- Too many CTAs above the fold
- Vague value prop: "streamline", "optimize"
- A large feature list with no outcomes
- Proof buried at the bottom
- Mobile layout that breaks readability
- No clear next step

---

# PART B -- Visual System

Every visual value resolves through this system instead of ad hoc overrides. Full token lookup tables (type scale snapping, `Heading 1–6` / `Body 1–6` named style matrix, `Spacing-0..900`, dark surfaces `#000000..#131209`, and tagline reveal animation details) live in [references/visual-system-tokens.md](references/visual-system-tokens.md).

## B1–B4. Typography, Spacing, Radii & Surfaces

- **Fonts:** For landing pages, recommend distinct brand typography (`Geist`, `Manrope`, `Poppins`, `Instrument Sans`, with `Geist Mono` for code/data/tabular numbers only). Avoid overused generic defaults like `Roboto`, `Arial`, `Open Sans`, or `Helvetica`. (Note: `Inter` is permitted for dense technical webapp interfaces per `06-ui--ui-visual-polish`, but avoid it for marketing landing pages to maintain distinct brand character). Zero italics anywhere; max weight Semibold `600` (zero `700–900` Bold/Black slabs); 1 primary font family plus optional mono for data/code.
- **Copy Cleanliness:** No `-` hyphens inside prose/headings; set `text-wrap: balance` on headings and `text-wrap: pretty` on body copy to avoid single-word orphans.
- **Type Scale & Named Styles:** Snap all sizes strictly to Tailwind steps (`text-xs` 12px through `text-9xl` 128px; never arbitrary `text-[19px]`), mapped once to kebab-case styles (`heading-1`, `title-3`, `body-4`, `button-md`, `caption-2`).
- **Spacing & Nested Radii:** Use strictly the tokenized `Spacing-0`..`Spacing-900` (`4px`–`96px`, main buttons `8px 12px`). Compute nested radii via `inner radius = outer radius - gap` (floor `4px`; skip if result `< 4px`).
- **Borders & Flat Dark Surfaces:** Perimeter hairline borders only (never single-sided accent borders on cards). Background surfaces stay strictly flat on calibrated neutrals (`#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209`).

## B5. Hero Section

- **Optional Hero Ink Gradient:** On marketing conversion heroes only, `<h1>` display text may use a subtle monochrome ink fade (`#FFFFFF` -> `#9B9B9B` dark; `#000000` -> `#666666` light). Keep surfaces, cards, and UI text flat solid ink (aligned with `06-ui--ui-visual-polish`).
- **Hero Framing:** Cap hero heading and subheading width at `680px` with deliberate semantic line breaks.

## B6. Icons & Emoji Policy

- **Geometric Vector Only:** Never use emojis as UI icons or labels. Prefer `Phosphor`, `Solar`, or `Iconamoon` (`Lucide` is also acceptable when harmonizing existing utility/app UI with `06-ui--ui-visual-polish`). Never use `Material Icons` or `Material Symbols`.

## B7. Motion & Scroll Reveals

- **Base Curve & Properties:** Use `ease-[cubic-bezier(0.22,1,0.36,1)]` (`duration-500` layout/position; `duration-300` >= 200ms hover colors), animating only `transform` and `opacity` (zero browser default easing).
- **Navigation & Scroll (Scoped to Focused SaaS Conversion Pages):** Focused SaaS landing pages may use a clean centered translucent floating nav bar and a subtle, single-fire `IntersectionObserver` entry/tagline reveal (rise `<= 32px` once, zero unthrottled scroll listeners, instant full opacity under `prefers-reduced-motion`). Full brand sites under `06-ui--brand-website-craft` keep a fixed opaque `1px`-hairline header and zero scroll-triggered text reveals.
- **Content Realism & Zero DOM Placeholders:** Real domain copy, specific odd/decimal sample figures, sentence-case buttons/headings, and zero hype filler (*revolutionize, supercharge, cutting edge, seamless, transform your workflow*). **Never ship `{{placeholder}}` or `[bracketed]` markers into rendered HTML/DOM** (`{{placeholder}}` markers belong strictly to pre-code draft copy outlines when user proof/pricing is missing—resolve or omit unverified sections before rendering code).
- **Interactive States & Error Split:** Include Hover, Active (`scale(0.97)`), Focus ring, shape-matched Skeleton loading (no spinners), composed Empty state, and specific **inline field validation errors** (zero `window.alert()`, deferring unrecoverable network/API retry modals to `06-ui--webapp-frontend-architecture`). Ensure mobile interactive `<input>`/`<select>`/`<textarea>` stay `>= 16px` (`06-ui--responsive-layout-system`).
- **Optional Tagline Reveal Section (SaaS Landing Pages):** Separate mid/lower landing section (`>=2` lines, max-width `680px`, `Heading 3`–`Heading 1`) transitioning word-by-word from `25–35%` muted opacity to full ink contrast via single-fire `IntersectionObserver` / `rAF` (instant full contrast under `prefers-reduced-motion`).
- **Ship Checklist:** Privacy/Terms footer links, branded 404, client-side validation, skip-to-content link, favicon + meta/OG tags, semantic HTML (`<nav>`, `<main>`, `<article>`, `<aside>`, `<section>`), and zero horizontal overflow at `390px`.
*(Full token lookup tables: [references/visual-system-tokens.md](references/visual-system-tokens.md)).*

---

# Output Format

When generating a landing page from scratch, return these in order before writing code:

1. **Page outline:** Sections and their order.
2. **Hero copy:** Headline, subheadline, CTA, proof line.
3. **Benefits:** Three to five outcome-driven bullets.
4. **How it works:** Three steps.
5. **FAQ:** Six to twelve questions and answers.
6. **SEO / AEO:** Index or noindex recommendation, plus title and meta.
7. **Layout recommendation:** Type A, B, C, or D, and why.

Then build section by section per A6.

---

# Quick Checklist

**Strategy**
- [ ] One offer, one audience, one primary action
- [ ] No competing CTAs above the fold
- [ ] Specific numbers instead of vague verbs
- [ ] At least one risk reversal
- [ ] Proof sits next to the claim it supports
- [ ] Layout type chosen deliberately

**Visual**
- [ ] Single approved typeface, no italics, no ultra bold
- [ ] No hyphens in copy, no orphaned words (`text-wrap: balance`/`pretty`)
- [ ] Every font size lands on a Tailwind scale step
- [ ] Every text element uses a named text style (Heading, Title, Body, Button, Caption)
- [ ] Every spacing value comes from the spacing table
- [ ] Nested radii follow the formula (`inner = outer - gap`)
- [ ] No single-sided card borders, no background gradients
- [ ] Hero heading and subheading capped at 680px with meaningful line breaks
- [ ] Icons from Phosphor, Solar, or Iconamoon
- [ ] Every transition uses the B7 base curve; scroll reveals use single-fire `IntersectionObserver`
- [ ] Optional tagline reveal (when used on SaaS pages) is minimum two lines and respects `prefers-reduced-motion`
- [ ] No invented prices, stats, or testimonials; zero `{{placeholder}}` markers in rendered HTML/DOM (draft copy outlines only)
- [ ] Checked at 390px with no horizontal overflow

**Content and Ship**
- [ ] Real draft copy, believable names and numbers, no banned filler words
- [ ] Hover, active, focus, loading, empty, and error states all present
- [ ] No dead links, current nav item indicated
- [ ] 404, legal links, form validation, favicon, meta tags, alt text
