---
name: landing-page-design
description: >-
  Complete system for building high-converting landing pages: customer intake questions, conversion page structure, layout archetype selection, conversion copywriting formulas, SEO/AEO, and strict visual rules for typography, spacing, corner radius, dark backgrounds, hero layout, and motion. Use whenever building, styling, or writing copy for marketing landing pages, public websites, or conversion funnels. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas (Neon Postgres, Drizzle ORM), or authentication (WorkOS).
metadata:
  invocation: proactive-model
  origin: ai-design-skills-main (elayadesign)
---

# Landing Page Design

A landing page is not a homepage. A homepage serves multiple intents. A landing page wins one intent:

**one offer -> one audience -> one primary action.**

This skill has two halves:
- **Part A:** Decides what the page says and how it is structured (strategy, intake, layout, conversion copy, build order).
- **Part B:** Non-negotiable visual system (Tailwind typography scale, named text styles, strict spacing tokens, nested corner radius, dark mode surfaces, hero gradient, motion curves, tagline reveal).

Always work through Part A before touching Part B.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building, designing, styling, reviewing, or writing copy for marketing landing pages, public websites, SaaS conversion pages, product launch pages, or waitlist funnels.
- Selecting landing page layout archetypes (Classic Hero + Sections, Long-Form Story, Minimal Conversion, Comparison).
- Drafting conversion headlines, subheadlines, primary CTAs, benefit bullets, objection-handling FAQs, and risk-reversal offers.
- Applying single-page visual tokens: Tailwind type scale, named text styles (Heading 1-6, Title 1-5, Body 1-6, Button, Caption), spacing tokens (Spacing-0 to 900), nested radius formula (`inner = outer - gap`), and scroll-triggered tagline reveal sections.

### Negative Triggers (When NOT to Use)
- **Backend Architecture & APIs:** Do NOT trigger for NestJS controllers, Fastify plugins, AWS Lambda serverless handlers, or REST API endpoint logic (use `backend-patterns` or `api-design`).
- **Database Engineering:** Do NOT trigger for Neon Postgres schemas, Drizzle ORM queries, migrations, or SQL optimization (use `database-reviewer` or `database-migrations`).
- **Authentication & Security:** Do NOT trigger for WorkOS AuthKit, Enterprise SSO tokens, or JWT verification (use `security-reviewer`).
- **Full Website Viewport Geometry & Headless Chrome Audits:** For multi-screen 1440x900 viewport math, trade archetypes, and headless Chrome CDP finish gates, use `design-taste-frontend`.
- **Micro-Redline Remediation:** For quick 9-pass surgical UI de-slopping on existing code, use `unslop`.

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

Include the mandatory tagline reveal section from B11 somewhere in the mid-page argument, typically right after the hero or after benefits.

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

Every visual value must resolve through these rules instead of being invented ad hoc.

## B1. Typography

### Fonts
- **Use:** Geist, Manrope, Geist Mono, Poppins.
- **Never use:** Inter, Roboto, Arial, Open Sans, Helvetica.
- **Never use italic fonts** anywhere in the interface.
- **One typeface per site.** Do not pair two fonts unless the prompt explicitly asks for it. Geist Mono is allowed alongside a primary font only for code, data, or numeric UI where a monospace is functionally required.
- **Never use ultra bold weights** (900 / black). Cap at semibold or bold.

### Copy rules
- **No hyphens in text.** Do not use `-` inside body copy, headings, or labels. Rewrite the phrase instead.
- **No orphaned words.** A single word must never sit alone on the last line. Apply `text-wrap: balance` for headings and `text-wrap: pretty` for body copy.

### Type scale

Always resolve font sizes to Tailwind's default type scale. Never leave arbitrary values in place, including `text-[19px]`, `font-size: 22px`, or `1.4rem`.

If an existing size does not land exactly on a step, snap it to the **closest step below**, taking both the size and its paired line height.

| Class | Size | Line height |
|---|---|---|
| `text-xs` | 12px (0.75rem) | 16px |
| `text-sm` | 14px (0.875rem) | 20px |
| `text-base` | 16px (1rem) | 24px |
| `text-lg` | 18px (1.125rem) | 28px |
| `text-xl` | 20px (1.25rem) | 28px |
| `text-2xl` | 24px (1.5rem) | 32px |
| `text-3xl` | 30px (1.875rem) | 36px |
| `text-4xl` | 36px (2.25rem) | 40px |
| `text-5xl` | 48px (3rem) | 1 |
| `text-6xl` | 60px (3.75rem) | 1 |
| `text-7xl` | 72px (4.5rem) | 1 |
| `text-8xl` | 96px (6rem) | 1 |
| `text-9xl` | 128px (8rem) | 1 |

Do not combine scale snapping with independently set custom line heights. Tracking and line height may only be adjusted **within** the value the matched step already provides.

### Text styles

Every piece of text uses one of these named styles. Never style text with a loose size and weight. Use the names exactly as written:

| Style | Scale step | Size / line height | Weight |
|---|---|---|---|
| Heading 1 | `text-6xl` | 60 / 60 | Semibold |
| Heading 2 | `text-5xl` | 48 / 48 | Semibold |
| Heading 3 | `text-4xl` | 36 / 40 | Semibold |
| Heading 4 | `text-3xl` | 30 / 36 | Semibold |
| Heading 5 | `text-2xl` | 24 / 32 | Semibold |
| Heading 6 | `text-xl` | 20 / 28 | Semibold |
| Title 1 | `text-xl` | 20 / 28 | Medium |
| Title 2 | `text-lg` | 18 / 28 | Medium |
| Title 3 | `text-base` | 16 / 24 | Medium |
| Title 4 | `text-sm` | 14 / 20 | Medium |
| Title 5 | `text-xs` | 12 / 16 | Medium |
| Body 1 | `text-base` | 16 / 24 | Semibold |
| Body 2 | `text-base` | 16 / 24 | Medium |
| Body 3 | `text-base` | 16 / 24 | Regular |
| Body 4 | `text-sm` | 14 / 20 | Semibold |
| Body 5 | `text-sm` | 14 / 20 | Medium |
| Body 6 | `text-sm` | 14 / 20 | Regular |
| Button-lg | `text-lg` | 18 / 28 | Semibold |
| Button-md | `text-base` | 16 / 24 | Semibold |
| Button-sm | `text-sm` | 14 / 20 | Semibold |
| Button-Xsm | `text-xs` | 12 / 16 | Semibold |
| Caption 1 | `text-sm` | 14 / 20 | Medium |
| Caption 2 | `text-sm` | 14 / 20 | Regular |
| Caption 3 | `text-xs` | 12 / 16 | Semibold |
| Caption 4 | `text-xs` | 12 / 16 | Medium |
| Caption 5 | `text-xs` | 12 / 16 | Regular |

**How the groups work:**
- **Heading:** for page and section headings, largest to smallest. Heading 1 is the hero.
- **Title:** for card titles, list item titles, labels that lead a block, and nav items.
- **Body:** for running text. Within each size, 1 is the strongest weight and the last is regular.
- **Button:** for text inside buttons only. Main buttons use `Button-md`, small header buttons use `Button-sm`.
- **Caption:** for metadata, helper text, badges, timestamps, and fine print.

In code, define each style once as a reusable class or token in kebab-case (`heading-1`, `body-4`, `button-md`, `caption-2`) and apply that, rather than repeating size and weight utilities on every element.

## B2. Spacing

Only use these spacing tokens. Nothing between them, nothing outside them:

| Token | Value |
|---|---|
| Spacing-0 | 0 |
| Spacing-25 | 2px |
| Spacing-50 | 4px |
| Spacing-75 | 8px |
| Spacing-100 | 12px |
| Spacing-200 | 16px |
| Spacing-300 | 24px |
| Spacing-400 | 32px |
| Spacing-500 | 40px |
| Spacing-600 | 48px |
| Spacing-700 | 64px |
| Spacing-800 | 80px |
| Spacing-900 | 96px |

**Main buttons:** 8px vertical padding (`Spacing-75`), 12px horizontal padding (`Spacing-100`).

## B3. Corner Radius

Only use Tailwind's default radius values (`rounded-none`, `rounded-sm`, `rounded`, `rounded-md`, `rounded-lg`, `rounded-xl`, `rounded-2xl`, `rounded-3xl`, `rounded-full`).

**Nested radius formula:** When a shape sits inside another shape and the gap between them is **less than 32px**:
```
inner radius = outer radius - gap
```

Apply this only when the result is **greater than 2**. Below that, leave the inner shape square or unchanged.

*Example:* An outer card at `rounded-2xl` (16px) with 8px of internal padding gives an inner element an 8px radius (`rounded-lg`).

## B4. Borders and Backgrounds

- **Never apply a border to only one side of a card.** Borders go all the way around or not at all.
- **Never use gradients in backgrounds.** Background surfaces are strictly flat.

### Dark mode background colors
Use only these calibrated neutral values:
`#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209`.

## B5. Hero Section

### Heading color
- **Dark theme:** Left-to-right gradient on heading text: `#FFFFFF` -> `#9B9B9B`.
- **Light theme:** Left-to-right gradient on heading text: `#000000` -> `#666666`.

This is the one place gradients are used, and strictly on text, never on background surfaces.

### Layout
- Heading and subheading both get a **max width of 680px**.
- Read the heading copy and insert line breaks at **meaningful points**. Break where the thought breaks, never cutting a phrase awkwardly.

## B6. Icons

- **Use:** Phosphor, Solar, or Iconamoon.
- **Never use:** Material Icons, Material Symbols.

## B7. Motion

Motion should feel weighted and decelerate into place. Never ship browser default curves (`ease`, `linear`, `ease-in-out`).

- **Base curve:** `ease-[cubic-bezier(0.22,1,0.36,1)]` with `duration-500` for layout and position changes.
- **Color/opacity shifts on hover:** `duration-300`, never shorter than 200ms.
- **Property restriction:** Animate only `transform` and `opacity`. Never animate `top`, `left`, `width`, or `height`.
- **Accessibility:** Respect `prefers-reduced-motion` by replacing movement with a plain opacity fade.

### Navigation
- **Resting state:** A compact bar floating off the top edge rather than sitting flush, centered and sized to content. Translucent surface with background blur (`backdrop-blur`).
- **Menu toggle:** The open/close icon transforms smoothly between states using the base curve.
- **Mobile menu:** Opens as a full-height panel, not a small dropdown. Uses the theme's base surface at high opacity with strong blur.
- **Link entrance:** Links enter in reading order moving up 24px (`Spacing-300`) while fading in. Stagger each item 60ms after the previous one and cap the sequence at 400ms.

### Scroll reveals
Sections entering the viewport rise 32px (`Spacing-400`) and fade from 0 to full opacity over 600 to 800ms on the base curve. Reveal each section once; do not replay on scroll back up. Trigger with `IntersectionObserver` or Framer Motion's `whileInView`. Never attach work to an unthrottled `window.addEventListener('scroll')`.

---

## B8. Content Realism

Every piece of sample content should read like it came from a real product with real users:
- **Write real copy:** No placeholder Latin, no "Your headline here". Draft real sentences in the product's voice.
- **People:** Full, believable names fitting the product's audience and geography. Never reuse one face for two people.
- **Brands and logos:** Names that sound like they belong in the product's specific vertical.
- **Never invent facts:** On real product pages, prices, guarantees, statistics, customer counts, and testimonials must come from the user. When missing, use marked placeholders like `{{price}}` or `{{testimonial}}`.
- **Sample numbers:** In fictional demos, avoid suspiciously round figures. Use odd digits or decimals.
- **Banned filler words:** Do not write "revolutionize", "supercharge", "cutting edge", "effortless", "transform your workflow", "take it to the next level", "harness the power", or "world class". Say what the product does in plain, direct terms.
- **Sentence case:** Required for headings and buttons.
- **System messages:** Confirmations are calm and specific ("Invoice sent to Dana"). Errors state what failed and what to do next ("Upload failed. The file is over 20 MB."). No exclamation marks.

## B9. States

Every interactive element ships with its full state set:
- **Hover:** Background shift, slight scale, or translate.
- **Active:** `scale(0.98)` or `translateY(1px)` for tactile physical feedback.
- **Focus:** Visible focus ring. Accessibility requirement, not optional.
- **Loading:** Skeleton loaders shaped like the real layout, never circular spinners.
- **Empty:** A composed "getting started" view, never a blank white/dark panel.
- **Error:** Inline and specific. Never `window.alert()`.

No dead links: A button pointing at `#` is either linked to an anchor or visually disabled. Active nav section must be visually indicated.

## B10. Ship Requirements

- Privacy policy and terms links in footer.
- Custom, branded 404 page.
- Client-side form validation for email format and required fields.
- Skip-to-content link for keyboard users.
- Cookie consent where jurisdiction requires it.
- Branded favicon.
- `<title>`, meta description, `og:image`, and social sharing tags.
- Alt text on every meaningful image.
- Semantic HTML: `<nav>`, `<main>`, `<article>`, `<aside>`, `<section>`.
- A way back from every page.
- Check at 390px wide: No horizontal overflow, buttons keep text inside, primary action visible in first screen.

## B11. Tagline Reveal Section (Mandatory)

Every landing page includes one large-type section stating the core benefit or tagline, separate from the hero. It sits further down the page as its own focal moment, not stacked directly under the hero.

**Copy:**
- Minimum two lines of text.
- A benefit statement or tagline written in the voice of A5, not a generic section heading.

**Typography:**
- Use Heading 3 to Heading 1 from the B1 text styles.
- Max width capped at 680px so lines break at meaningful points per B5.

**Animation:**
- Text starts in a muted tone (25% to 35% opacity of base text color).
- As the section scrolls into view, each word transitions individually from muted tone to full text color in reading order.
- Words activate one at a time as they cross the trigger line. Transition uses the B7 base curve.
- Implemented with `IntersectionObserver` per word or throttled through `requestAnimationFrame`. Never an unthrottled scroll listener.
- Under `prefers-reduced-motion`, display full color immediately with no per-word animation.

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
- [ ] Every transition uses the B7 base curve; scroll reveals use `IntersectionObserver`
- [ ] Tagline reveal section present, minimum two lines, words activate on scroll
- [ ] No invented prices, stats, or testimonials; missing facts use marked placeholders
- [ ] Checked at 390px with no horizontal overflow

**Content and Ship**
- [ ] Real draft copy, believable names and numbers, no banned filler words
- [ ] Hover, active, focus, loading, empty, and error states all present
- [ ] No dead links, current nav item indicated
- [ ] 404, legal links, form validation, favicon, meta tags, alt text

---

## Credits & Attribution

Adapted from `ai-design-skills` by `@elayadesign` (MIT License). Contains content realism and motion foundations informed by `taste-skill` by Leon Lin ([@LexnLin](https://x.com/LexnLin), MIT License). Reduced motion support and placeholder facts suggested by `@allen-baler`.
