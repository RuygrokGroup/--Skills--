# Signs of slop

Go through every group and note each sign you find with where it lives. Each line pairs the sign with its fix. For marketing pages, also enforce the shared contract: [anti-ai-tells-contract.md](anti-ai-tells-contract.md).

## Surfaces and color

- Purple to blue or violet to pink gradients on backgrounds, cards, buttons or the active nav item -> one flat neutral surface or a real photograph; accent only where it means something
- Cream or beige page backgrounds (`#F4F1EA` and friends) as AI defaults -> non-cream neutral unless the brief asks
- Gradient text in headings, numbers or the logo -> solid ink (no opacity tints on marketing text)
- Colored glows, glowing blur blobs, gradient orbs, `shadow-[0_0_20px_rgba(139,92,246,0.5)]`, `drop-shadow` on emoji or glowing pills -> remove; depth from surface steps and hairlines (brief-only if retained)
- Radial color washes or blurred blobs behind content -> remove
- Neon or high contrast colored borders; coloured left-border bars on quotes/callouts -> remove or full-perimeter hairline with a job
- Many near identical tints of the same hue for text -> marketing: exactly two text colours (ink + one grey)
- Every element highlighted, so nothing stands out -> one accent used once or twice per screen
- Glass cards with a white inner highlight and a colored shadow -> plain raised surface; frosted glass only for Part 2 hero dock on marketing pages
- Outlining every card; divider lines inside cards; bordered stat cards; row of three icon cards -> group with spacing; show the real product

## Type

- Headings at weight 800 or 900 -> 400 to 500 and size for hierarchy
- Instrument Serif / any serif headlines or multi-family marketing pages -> one sans family unless the brief asks
- Heading tracking tighter than `-0.02em` -> clamp to `0` .. `-0.02em`
- Full stop at the end of headings or titles -> remove
- Uppercase labels with wide tracking, like `NAVIGATION` or `PAID THIS MONTH`; SNAKE_CASE / ALL_CAPS chrome labels -> sentence case
- Monospace used for decorative labels -> monospace only for real code (or Swiss spec labels on marketing Part 3 tables)
- Too many sizes and weights on one screen -> a few sizes from the scale, weights 400 and 500
- Numbers in mixed formats, like `$48,210` next to `$124,860.40`, or `07` -> one format, tabular figures
- Negative letter spacing on small text -> zero or slightly positive
- Italic used for emphasis in headlines -> color or weight instead

## Icons

- Emoji as nav icons, label decoration or status, like [house] [inbox] [rocket] [money] [warning] [chart] [fire] [grimace] -> one line icon set or nothing
- Emoji inside pills and counts, like `18 [user]` -> plain number
- Icons in many sizes and colors -> one size, one stroke, text role color
- Icons nudged off the column -> same icon box width in every row
- A sparkle [sparkle] for anything AI -> remove or use a plain icon only where it explains something

## Spacing

- Arbitrary values, like `mt-[13px]`, `ml-[7px]`, `h-[31px]` -> steps on the 4px scale
- Rows in one list with different heights or gaps -> one height, one gap
- Groups that sit closer to their neighbours than to their own items -> smaller gaps inside groups, bigger between them
- Uneven padding inside sibling cards -> one padding
- Big empty gaps above a section and cramped space below it -> balanced rhythm

## Copy

- Greeting headlines, like `Welcome back, Damir! [wave]` -> the page or period as the title
- Exclamation marks and `!!` -> plain statement
- Changes without a reference, like `+12%!!` or `3 less!!` -> `+12% vs last month`, `3 fewer vs last month`
- Wordy placeholders, like `Search anything...` -> `Search`
- Hype words, like supercharge, seamless, unlock, magic, revolutionize, elevate, effortless, cutting-edge, next-generation, leverage; decorative quiet / calm / real -> what the thing actually does, with a specific sourced fact
- Interpuncts (`*`) as separators; arrow characters (-> -> >) inside buttons or links -> normal sentences; solid CTAs without arrows unless brief asks
- Strings of two-word sentences; invented statistics; more than three metrics without leading with the one that matters -> one plain sentence per idea; sourced numbers only
- Trailing periods on labels, buttons, and headings/titles -> none
- Fake looking data, like `$123,456` or `[X]` -> plausible sourced numbers

## Components

- Glowing pills for counts, plans, shortcuts or status; badge pills above headlines (`New`, `AI-powered`, `Beta`) -> remove; say news in a sentence
- Small uppercase eyebrow labels above headings; [sparkle] / [sparkle] sparkles anywhere -> remove
- Pulsing green "live" status dots -> remove unless the brief asks
- Every element a full pill, from search to buttons to cards -> buttons solid, one colour, radius 8-16px, no glow
- Charts with rainbow bars, glowing bars, pill shaped bars or uppercase day labels -> one or two series, muted grid, one highlight color
- Every chart or stack in several shades of the accent, so nothing leads -> neutral steps with the accent only on the one thing that matters
- Sparklines, tallies or mini bars added to every stat card; bordered every-item cards -> spacing-first; lead with the one number that matters (max three metrics in a marketing visual)
- Equal cards side by side, each with the same chart or layout; `01 / 02 / 03` section numbering -> one main chart, varied rhythm, no numbered section chrome
- Logo as a gradient tile with a sparkle and a gradient wordmark -> product name as text plus a simple flat mark
- Logo mark as a glossy orb, a gradient ball or a glowing dot -> a flat glyph in one solid color, or the wordmark alone
- Fake code comments, file paths, terminal prompts, ASCII art, spinning globes, or terminal art as decoration -> remove; show the real product

## Landing pages and heroes

- A pill badge or eyebrow above the headline -> remove; say news in a sentence
- A headline that could fit any product, like `Supercharge your workflow with AI` -> say what the product does for whom
- Gradient or shimmer / opacity fades on the headline -> solid ink
- Floating blobs, orbs, grids and glowing lines behind the hero -> flat background or one real product cutout (marketing default: Part 2 hero in product-page-default.md)
- Everything stacked and centered, headline, text, buttons and a picture below -> Part 2 cutout-over-type / Part 3 asymmetric 7/5 and 4/8 splits
- Three or more buttons, or chips and avatars stacked under the buttons -> one solid primary in the frosted dock
- `Trusted by 10,000+ teams`, invented stats, unsourced stars -> sourced numbers only or remove
- Fade-up-on-scroll on every section; parallax -> static sections; marketing hero motion = slow float + one light sweep only
- Feature cards with an emoji, a bold title and a vague line each; architecture/node diagrams as the hero -> real product UI / subject

## Visuals

- Glossy 3D blobs, orbs, liquid chrome shapes or a purple nebula as the hero visual -> the product itself
- Stock robots, glowing brains, circuit lines or holograms for anything AI -> remove, or show what the AI actually produces
- Dithering, halftone, or 1-bit filters on photos -> remove (brief-only technique elsewhere, never on photos)
- Architecture diagrams or node graphs on marketing pages -> show the actual product UI unless the brief asks
- Text, fake buttons or a fake logo baked into an image -> real text in the page, a clean image without text
- An image that does not blend into the page, with a hard edge and a different black -> background matched to the page
- A visual on every section -> follow Part 3 order on marketing pages

## Motion

- `animate-pulse`, `animate-ping`, pulsing green live dots, or breathing glows on things that are not live -> static unless brief asks
- `transition-all` and `hover:scale` on cards and buttons -> color or surface step on hover, a tiny scale down on press
- Bouncy springs and overshoot on simple UI -> one ease-out curve
- Everything flying in on load from different directions; fade-up-on-scroll every section -> marketing: Part 2 step 6 only
- Parallax, floating loops and elements that move on scroll -> static layout
- Animating width, height, top or left -> transform and opacity

## Right to left

The fixes are explained in [rtl.md](rtl.md).

- Arabic or Hebrew text aligned left, or a page without `dir="rtl"` and `lang` -> set both on the root and align to the start
- The sidebar, logo and back arrow still on the left of an Arabic screen -> mirror the layout with logical properties
- `ml-*`, `mr-*`, `left-*` and `text-left` in an RTL screen -> `ms-*`, `me-*`, `start-*` and `text-start`
- Next and back arrows or chevrons pointing the left to right way -> mirror directional icons only, keep media controls and objects as they are
- Progress bars filling from the left -> fill from the right
- Letter spacing or `tracking-*` on Arabic, often from uppercase label styles -> 0
- Fake italic or fake bold on Arabic, or a Latin font falling back to a system Arabic font -> a family drawn for Arabic with real weights
- Cairo or Tajawal on everything with nobody choosing it -> a family picked for the character
- Western and Arabic-Indic digits mixed on one screen, like `٣` next to `3` -> one digit system
- Latin words or numbers pushing punctuation to the wrong side, or a sign jumping to the end, like `12%+` -> `<bdi>` or `unicode-bidi: isolate`, `<bdi dir="ltr">` for signed numbers
- Tight Latin line height clipping dots and vowel marks -> 1.6 to 1.8 for body, 1.3 to 1.4 for headings
- Latin punctuation in Arabic, like `,` and `?` -> `،` and `؟`
- Arabic hype and greetings, like `تجربة ثورية!` or `أهلاً بعودتك! [wave]` -> what the product does, the page name as the title
- Gradient text, glow or animation on Quranic or other quoted text -> plain text in a reading face, exact from a verified source

## Template look

These are not slop, but they are what a cleaned up screen falls back to when nobody made a decision. Watch for them after the passes.

- Pure grey #161616 page, Inter, white text and the old brand color on one button, on a product whose world is warm or bright -> a ramp tinted toward the world and an accent from it
- A headline that would fit another product if you swapped the name -> say what this product does, with its own nouns
- A hero visual that is an empty box or a generic picture -> a product preview in code or an image from the world
- Every product getting the same layout, type and palette -> let the direction choose

---

Part of unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Keep this credit in copies and adaptations.
