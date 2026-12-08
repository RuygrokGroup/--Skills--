# Landing Page Intake, Output Format & Ship Checklists

Companion reference for `06-ui-conversion-landing-pages`.

---

## 1. A1 Campaign Intake Fields (Ask Missing Items Only)

- **Purpose:** Primary action (`trial`, `demo`, `buy`, `waitlist`, `download`), exact offer, what counts as a conversion.
- **Audience & Context:** ICP, core pain, top 3 objections, traffic source (`ads`, `search`, `social`, `email`), visitor awareness level.
- **Proof & Assets:** Real logos, testimonials, brief figures, case studies, product screenshots/video, guarantees/refund terms.
- **Constraints:** Brand voice (`casual` / `professional`), design direction, mobile priority.

*(If unknown, state one-line reasonable assumptions and proceed--never stall.)*

---

## 2. Common Strategy Pitfalls

- Multiple competing CTAs above the fold
- Vague value props (*"streamline"*, *"optimize"*) or feature lists without outcomes
- Proof buried at the bottom instead of beside the claim it supports
- Broken mobile readability or missing next step

---

## 3. Required Output Format (From-Scratch Builds)

Return these before writing code, then build **Part 2 hero -> Part 3 sections** (map strategy content into those bands -- no 3-up icon-card how-it-works):
1. **Page outline:** Part 2 + Part 3 order from [product-page-default.md](product-page-default.md).
2. **Hero:** Product name, cutout subject, corner specs (sourced), dock CTA/price/finish.
3. **Thesis + sticky chapters:** One-sentence thesis; three short chapters with sourced facts.
4. **Proof inventory:** Macro subject, asymmetric metrics (one each), Swiss specs with footnotes, one pull-quote.
5. **FAQ / objections:** `6-12` real Q&As woven as open copy where needed (not bordered cards).
6. **SEO / AEO:** `index` vs `noindex`, title, meta description, FAQ schema decision.
7. **Conversion archetype:** `A`, `B`, `C`, or `D` messaging density -- chrome still Part 2-3.

---

## 4. Pre-Ship Checklist

- **Strategy:** `1:1:1` offer/audience/CTA, zero competing above-fold CTAs, sourced numbers only, risk reversal, proof beside claim.
- **Shared anti-AI / product-page gate:** Complete the unified pre-ship gate in [anti-ai-tells-contract.md](anti-ai-tells-contract.md) (all Set A rules, all Set B Part 1 signs, all Part 2 steps, all Part 3 tips) and fix anything that slipped in.
- **Visual:** One type family; two text colours + one accent; heading tracking `0`..`-0.02em`; solid buttons radius `8-16px`; flat/photo ground; no fade-up-every-section; no opacity text tints; `Phosphor`/`Solar`/`Iconamoon`/`Lucide`; `prefers-reduced-motion`; zero `{{placeholder}}`; zero `390px` horizontal overflow.
- **Content & Ship:** Domain copy without decorative quiet/calm/real, all interactive states (hover, active `scale(0.97)`, focus, skeleton, empty, inline error), Privacy/Terms under wordmark (no link-column footer by default), skip-to-content, favicon + OG tags, semantic landmarks.
