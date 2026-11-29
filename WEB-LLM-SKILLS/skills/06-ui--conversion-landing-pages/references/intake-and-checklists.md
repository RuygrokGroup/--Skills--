# Landing Page Intake, Output Format & Ship Checklists

Companion reference for `06-ui--conversion-landing-pages`.

---

## 1. A1 Campaign Intake Fields (Ask Missing Items Only)

- **Purpose:** Primary action (`trial`, `demo`, `buy`, `waitlist`, `download`), exact offer, what counts as a conversion.
- **Audience & Context:** ICP, core pain, top 3 objections, traffic source (`ads`, `search`, `social`, `email`), visitor awareness level.
- **Proof & Assets:** Real logos, testimonials, brief figures, case studies, product screenshots/video, guarantees/refund terms.
- **Constraints:** Brand voice (`casual` / `professional`), design direction, mobile priority.

*(If unknown, state one-line reasonable assumptions and proceed—never stall.)*

---

## 2. Common Strategy Pitfalls

- Multiple competing CTAs above the fold
- Vague value props (*"streamline"*, *"optimize"*) or feature lists without outcomes
- Proof buried at the bottom instead of beside the claim it supports
- Broken mobile readability or missing next step

---

## 3. Required Output Format (From-Scratch Builds)

Return these before writing code, then build section-by-section (Hero $\to$ Benefits $\to$ How it works $\to$ Proof $\to$ FAQ $\to$ Final CTA):
1. **Page outline:** Section list and order.
2. **Hero copy:** Headline, subheadline, primary CTA, proof line.
3. **Benefits:** `3–5` outcome-driven bullets.
4. **How it works:** `3` concrete steps.
5. **FAQ:** `6–12` real objection Q&As.
6. **SEO / AEO:** `index` vs `noindex` call, title, meta description, FAQ schema decision.
7. **Layout archetype:** `A`, `B`, `C`, or `D` with rationale.

---

## 4. Pre-Ship Checklist

- **Strategy:** `1:1:1` offer/audience/CTA, zero competing above-fold CTAs, specific numbers, risk reversal, proof beside claim, deliberate layout archetype.
- **Visual:** Single approved typeface (no italics, max `600` weight), no hyphens/orphans (`text-wrap: balance`/`pretty`), Tailwind scale steps, named text styles, tokenized spacing, nested radius formula (`inner = outer - gap`), perimeter hairlines, flat neutral surfaces, `680px` hero cap, `Phosphor`/`Solar`/`Iconamoon` (`Lucide` when matching existing app UI), `B7` easing curve + `prefers-reduced-motion`, zero `{{placeholder}}` DOM residue, zero `390px` horizontal overflow.
- **Content & Ship:** Real domain copy, all interactive states (hover, active `scale(0.97)`, focus, skeleton, empty, inline error), Privacy/Terms footer, branded 404, skip-to-content link, favicon + OG tags, semantic landmarks.
