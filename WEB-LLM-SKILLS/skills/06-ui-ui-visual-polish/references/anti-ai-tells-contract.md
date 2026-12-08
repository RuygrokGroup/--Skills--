<!-- Mirror of 06-ui-brand-website-craft/references/anti-ai-tells-contract.md. Keep in sync with that skill. -->

# Anti-AI Tells Contract (Set A + Set B Part 1)

Shared hard defaults for every marketing, brand, and conversion page under `06-ui-brand-website-craft`, `06-ui-ui-visual-polish`, and `06-ui-conversion-landing-pages`.

**Precedence:** (1) Explicit brief requirements win. (2) This contract wins over older trade exceptions. (3) Skill-specific craft follows.

**Override rule:** Items marked brief-override may ship **only when the brief explicitly requests them**. Never invent them as AI defaults.

---

## Set A -- 20 rules (avoid AI-generated look)

1. No purple, violet or pink gradients and no glowing blur blobs. Use one flat background colour or a real photograph.
2. No decorative badge pills ("New", "AI-powered", "Beta"). If something is new, say it in a sentence.
3. No eyebrow labels above headings, and no sparkle emoji or sparkle characters.
4. Do not italicise words in headings for emphasis.
5. Do not use Instrument Serif (or any serif) for headlines unless the brand asks for it. Use one type family for the whole page.
6. Keep letter-spacing between 0 and -0.02em on headings. Never tighter.
7. No full stop at the end of headings or titles.
8. No all caps, letter-spaced subtitles. Use sentence case.
9. One plain sentence per idea. Ban: revolutionary, next-generation, seamless, cutting-edge, leverage, supercharge, unlock, elevate, effortless.
10. Buttons are solid, one colour, radius 8-16px, no glow. No gradient icon tiles.
11. Do not number sections ("01 --", "02 /").
12. No fake code comments, file paths or terminal prompts as decoration.
13. Monospace only for real code. No SNAKE_CASE or ALL_CAPS labels.
14. Do not outline every card. Group with spacing first; a border must have a job.
15. No divider lines inside cards. Use spacing.
16. Use exactly two text colours: one ink and one grey. No opacity tints on text.
17. No architecture diagrams or node graphs on marketing pages. Show the actual product UI.
18. No dithering, halftone or 1-bit filters on photos.
19. No ASCII art, spinning globes or terminal art as decoration.
20. Never show more than three metrics in a marketing visual. Lead with the one number that matters.

**Set A closing mantra:** Then: use one type family, two text colours (ink and one grey) and one accent colour. Show the real product (screens and real photos) instead of decoration. Before you finish, check the page against all 20 rules and fix anything that slipped in.

---

## Set B Part 1 -- 20 signs (product web page)

1. No arrow characters (Unicode arrows / "->" / guillemet chevrons) inside buttons or links.
2. No interpuncts (middot separators) used as separators. Write normal sentences.
3. No small uppercase eyebrow labels above headings.
4. No cream or beige page backgrounds (#F4F1EA and friends).
5. Do not italicise a single word in a headline for emphasis.
6. No sparkle emoji or sparkle icons anywhere.
7. Do not wrap every item in a bordered card. Group with spacing and alignment.
8. Do not use the word "quiet" (or "calm", "effortless") as decoration.
9. No 01 / 02 / 03 numbering on sections or features.
10. No pulsing green "live" status dots.
11. No blurred glow blobs or gradient orbs behind content.
12. Do not use Instrument Serif for headlines. Use one type family across the page.
13. No coloured left-border bars on quotes or callouts.
14. No row of three icon cards. Show the real product instead.
15. No badge pills above the headline.
16. Do not use the word "real" for emphasis. Use a specific fact.
17. No invented statistics. Only numbers you can source.
18. No strings of two-word sentences in headings or copy.
19. No fade-up-on-scroll animation on every section.
20. No dithered or halftone effects on photos.

---

## Deduped must-not-ship list (defaults)

| Ban | Brief override allowed? |
|---|---|
| Purple / violet / pink gradients; glowing blur blobs; gradient orbs | Yes (brand mark / brief ask only) |
| Cream / beige page backgrounds (`#F4F1EA` and friends) | Yes |
| Decorative badge pills above headlines or as chrome (`New`, `Beta`, `AI-powered`) | No (say it in a sentence) |
| Eyebrow labels (including small uppercase) above headings | No |
| Sparkle characters / icons | No |
| Italic emphasis inside headings | No |
| Instrument Serif or any serif for headlines; more than one type family | Yes (serif / second family only if brief asks) |
| Heading letter-spacing tighter than `-0.02em` | No |
| Full stop at end of headings / titles | No |
| All-caps letter-spaced subtitles | No |
| Hype words: revolutionary, next-generation, seamless, cutting-edge, leverage, supercharge, unlock, elevate, effortless; decorative quiet / calm / real | No (`effortless`/`quiet`/`calm`/`real` as decor); trade-literal uses exempt |
| Non-solid / glow / gradient buttons; button radius outside 8-16px; gradient icon tiles; arrow chars in buttons/links | Yes (arrow family only if brief asks) |
| Section numbering `01 --` / `02 /` / `01 / 02 / 03` | No |
| Fake code comments, file paths, terminal prompts as decoration; ASCII art; spinning globes; terminal art as decoration | No |
| Monospace for non-code chrome; SNAKE_CASE or ALL_CAPS labels | No (mono for real code / tabular specs only) |
| Outlining every card; borders without a job; divider lines inside cards; bordered stat cards; 3-up icon card rows | No |
| Coloured left-border bars on quotes or callouts | No |
| More than two text colours for copy; opacity tints on text | No (ink + one muted grey + one accent for chrome only) |
| Architecture / node diagrams on marketing pages | Yes |
| Dither / halftone / 1-bit filters on photos; dithered grounds as default craft | Yes |
| Pulsing green "live" status dots | Yes |
| Fade-up-on-scroll on every section | No |
| Interpuncts (middot separators) | No |
| Invented statistics; more than three metrics in one marketing visual without leading with the one that matters | No |
| Strings of two-word sentences in headings or copy | No |

---

## Unified pre-ship gate

Before finishing any marketing / brand / conversion page:

1. Check the page against **all Set A rules (1-20)** and the Set A closing mantra; fix anything that slipped in.
2. Check the page against **all Set B Part 1 signs (1-20)**; fix anything that slipped in.
3. Check the page against **all Set B Part 2 hero steps (1-6)** in [product-page-default.md](product-page-default.md); fix anything that slipped in.
4. Check the page against **all Set B Part 3 shared constraints and tips (1-6)** in [product-page-default.md](product-page-default.md); fix anything that slipped in.
5. Confirm one type family, two text colours (ink + one grey), one accent colour, and the real product (screens / real photos) instead of decoration--unless the brief explicitly overrides.
