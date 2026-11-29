# Failure Signatures, Wrapping Policy & Output Format

Companion reference for `06-ui--adversarial-ui-edge-testing`.

---

## 1. Failure Signatures (Check Across Container, 320px, Max Width, 200% Zoom, Dark Mode, RTL)

| What you see | Cause | Fix |
| --- | --- | --- |
| Avatar or icon squished into an oval/pill | Flex child shrinking | `flex-shrink: 0` on avatar/icon/fixed box |
| Text overflows box instead of wrapping/truncating | Flex/grid child `min-width: auto` | `min-width: 0` on text col (`minmax(0, 1fr)`) |
| Email or URL runs past edge | No break opportunities | `overflow-wrap: anywhere` |
| Trailing action (`•••`, button) clipped/pushed off | Middle content took space | `min-width: 0` middle + `flex-shrink: 0` action |
| Badge wraps onto two lines | Badge allowed to shrink | `white-space: nowrap; flex-shrink: 0` |
| Avatar centered against 3-line name | `align-items: center` on variable height | `align-items: flex-start` once text wraps |
| Last row cut mid-glyph | Fixed-height box without affordance | Visible scrollbar or fade mask |
| Long heading word breaks mid-letter | `word-break: break-all` | `overflow-wrap: anywhere` |
| Broken initials (`"CI"`, `""`) | Naive `.split(' ')[0][0]` | `Intl.Segmenter` grapheme clusters, skip suffixes (`Jr`, `III`), fallback icon |
| Orphaned `—` for missing role | Placeholder rendered for null | Omit the line cleanly |
| `"1 members"`, `"0 member"` | Hardcoded plural | `Intl.PluralRules` |
| Numbers jitter / columns misalign | Proportional figures | `font-variant-numeric: tabular-nums` |
| `1284`, `1,284.000000001`, `NaN`, `undefined` | Unformatted / unguarded number | `Intl.NumberFormat` + null guard |
| Long translated button overflows | Fixed `width` | Content width + `min-width` |
| Diacritics / tall scripts clipped | Tight `line-height` + `overflow: hidden` | Looser `line-height` / remove clip |
| Broken-image icon in avatar | No `onError` fallback | Fallback to initials; `object-fit: cover` |
| Truncated text unreadable | `text-overflow: ellipsis` alone | `title`/tooltip + full value in detail view |
| Scrolling 1,000 rows stutters | Full DOM render | Virtualize or paginate |
| Raw `<b>`, `&amp;`, `**text**` visible | Wrong escaping layer | Escape once at render; never `dangerouslySetInnerHTML` user data |

---

## 2. Truncate, Wrap, or Clamp (Per-Field Policy)

- **Wrap:** Names and titles needed in full (`2` lines fine; `4` signals too-narrow column).
- **Truncate at end:** Secondary metadata (role, description, preview) paired with full-value access.
- **Truncate in middle:** Strings differing at the end (`Q3-report…v12-final.pdf`, emails sharing long domains, paths, hashes).
- **Clamp (`line-clamp-2`):** Multi-line card previews so card heights stay uniform.
- **Never truncate:** Numbers, amounts, dates, or comparison values.

---

## 3. Required Output Format

### Part 1 — What broke
Sort worst first: **Broken** (unreadable/unreachable/wrong data), **Ugly** (readable, visibly broken), **Fragile** (no limit/fallback). Cite `file:line` per fix:

| # | Severity | Field | Worst-case value | What happens | Fix |
| --- | --- | --- | --- | --- | --- |
| 1 | Broken | `email` | `bartholomew.fitzgerald@northwind-industries-holdings.example.com` | Pushes `•••` menu unreachable at `400px` | `min-width: 0`, `overflow-wrap: anywhere`, `flex-shrink: 0` (`Row.tsx:42`) |

### Part 2 — Decisions for you
One line per judgment call (truncate vs. wrap, empty role fallback, pagination vs. virtualization) with recommendation and why.

### Part 3 — What held up
Worst cases the component already handles cleanly, followed by the dev toggle path/URL, available states, and `"Say fix all or fix 1, 3 and I'll apply them."`
