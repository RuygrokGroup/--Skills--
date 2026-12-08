# Copy Rules & Structure

Say what the product or place is and what it does in words a stranger understands in five seconds. Every sentence must sound natural spoken aloud to a customer--zero metaphors, poetry, invented terms, or ad fluff (the single brand line of rule 3 aside). Enforce [anti-ai-tells-contract.md](anti-ai-tells-contract.md) and [copy-registers-and-tells.md](copy-registers-and-tells.md) on every draft.

---

## 1. The Five Non-Negotiable Rules

1. **Part 2 hero name:** the product/brand name is the oversized hero title (~92% viewport width). Supporting category claim may sit in the thesis band (Part 3 tip 1), not as an eyebrow or badge pill. Never use a riddle, bare command, or mood line as the hero name. No full stop at the end of headings or titles.
2. **Screen 1 holds sourced corner specs:** real brief numbers pinned to corners (Part 2 step 4) -- never invented statistics; never decorative use of the word "real".
3. **Every heading has a concrete noun** naming the thing. Max 1 brand pun/figure of speech per page (never the hero name), backed by a hard fact underneath. No strings of two-word sentences. No eyebrow labels above headings.
4. **Buttons are a verb + concrete object** (`1-5` words: *Book a room*, *Order a cake*, *Start a free trial*). Never *"Learn more"*, *"Read more"*, *"Discover"*, *"Explore"*, *"More"*, or *"Click here"*. No arrow characters (-> -> >) inside buttons or links unless the brief asks.
5. **Consistent, bounded primary CTA:** One solid primary in the frosted hero dock; the same label on the Part 3 conversion strip and mobile bar when present (hide the mobile bar whenever that CTA is already on screen).

---

## 2. Fact Sheet & Content Budgets

Before drafting copy, extract only real facts from the brief:
- **What it is / For whom & not for whom / What they do today instead / True difference + proof / Customer quotes / Verified numbers (with units) / Real people / Physical odd details / Honest limits / Concrete enemy / Exact offer.**

### Page & Hero Targets
- **Hero sub-line:** `15-30` words (software/product/service: mechanism + main benefit); `<= 80` chars with today's hours on places.
- **Section headings:** `1-6` words, max 2 lines; never a bare command, question (except FAQ entries), or colon reveal. Card titles: verb + object, 1 line.
- **Body & Cards:** `10-40` words under a heading; card body `1-2` sentences (`<= 25` words); max 5 lines at `1440px`. Tech word budget: `60-80` words per screen outside UI mocks/diagrams/code.
- **Shape from reader questions:** Organize sections dynamically around real brief content (*5 full sections beat 8 padded ones*). Counts match real facts (`0` testimonials is valid when none exist).
- **Microcopy:** Form labels name the input (*"Arrival"*, *"Guests"*), errors name the field and fix, confirmations repeat the action + brief-backed reply window, and empty/404 states match the selected voice register.

---

## 3. Move Library by Page Zone

- **Hero `<h1>` forms:** Category + buyer (*"Payroll app for restaurant teams"*), Category + place (*"Bakery on Mill Street, Leith"*), Category + unexpected brief promise (*"Tax app that asks eleven questions"*), Category + scope (*"Card payments for market stalls"*), Name + genre (*"Kelpmoor, a co-op sailing game"*).
- **About & Story:** Open on a dated moment or physical detail from the brief; use anecdotes/timelines/rules with numbers instead of generic value pillars.
- **Features & Proof:** Lead with outcome + concrete mechanism; show real UI fragments (`cards.md`) carrying client nouns and numbers; keep quotes verbatim with name + role/town; never invent logos or stats.
- **Pricing, FAQ & Booking (Plain Zone):** Drop decorative voice here--state perks literally (*"Late checkout until 14:00 for 15 euro"*), admit real limits in FAQ, and include true risk reversals only when supplied.
- **Footer:** Facts only--brand, current year, `Privacy`, `Terms`, brief-only `Imprint`, brief-only social links, and one concise `<details>` credits line (`<= 110` chars: `"Photographs via Unsplash and Wikimedia Commons"`). Never add a pun or sign-off line.

---

## 4. Integrity, Assumptions & Contact Guardrails

- **Assumptions allowed:** Only a coined non-existent brand name (verify via web search when available; never reuse `Kestrel`, `Halcyon`, `Lumen`, `Nimbus`, `Fieldnote`) and plausible local-currency hours/prices on place pages (uneven numbers like `3.60`). Document all assumptions in the handoff report; never drive a live `"open now"` badge from assumed hours.
- **Zero invented proof or placeholders:** No fake reviews, customer counts, portraits, `"sample"` tags, `[NEED]`, `{{tokens}}`, `"lorem ipsum"`, `"coming soon"` (unless in brief), `href="#"`, or captions under visuals.
- **Contacts absent from brief:**
  - **Address:** Street + district only (*"Elmgatan, Malmo-Mollevangen"*), or district/town only if street is absent--never invent house numbers or postcodes.
  - **Maps:** Zero embedded iframes. Link *"Get directions"* to `https://www.openstreetmap.org/search?query=<street>+<district>` (or *"See the area"* for district only; omit if town only). Static OSM SVG allowed only when a real street is given.
  - **Phone / Email / Legal:** Omit phone/`tel:` unless provided; form posts to brief endpoint or `mailto:hello@brand.example` stand-in (never print `.example` emails visibly on page); omit HRB/VAT/company numbers unless provided.

---

## 5. Pre-Ship Copy Verification Checklist

1. **Tell & Budget Audit:** Audit every heading, card, and footer against `copy-registers-and-tells.md` (zero residue, zero banned slop words, and each rhetorical device within its single-page budget).
2. **Rival Swap Test:** Substitute a competitor's name or another town into the `<h1>` and section headings--rewrite any line that still reads true without changing a fact.
3. **Cross-Page Cadence Check:** Ensure multi-page builds vary primary heading cadences.
4. **Read-Aloud & Over-Correction Check:** Cut anything the client would never say aloud, and confirm removing a banned pattern didn't create robotic fragment chains or `"rather than"` repetition.
