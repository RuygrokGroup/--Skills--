# Performance budget

Evaluate performance budgets against the table below using browser DevTools (Lighthouse, Core Web Vitals audit). All pages must pass performance and visual integrity thresholds at both 1440px desktop and 390px mobile viewports.

Evaluating the numbers:

- **Timing uses a median of 3 loads** across runs on an idle machine. One load on a busy CPU is noise; a wide spread indicates host contention.
- **Idle-host discipline:** verify host CPU load is under 50% before trusting timing thresholds; rerun on an idle machine rather than treating host contention as a page regression.
- **CPU-rendered local baselines (FCP/LCP):** Throttled local SwiftShader/CDP captures measure relative regressions under software rendering (`<= 2.5s` / `4.5s` WARN, `<= 4.5s` / `8s` FAIL below) rather than replacing production field CWV targets (`LCP <= 2.5s`, `INP <= 200ms`, `CLS <= 0.1` in `06-ui-technical-seo-and-cwv`).
- **WebGL fallback baseline:** Software WebGL (SwiftShader) runs shaders on the CPU and swamps the main thread, so measure long tasks and blocking time with the still fallback active; profile real GPU shader compilation separately.
- Counts (images, contexts, modules) and byte sizes are exact and independent of host load.

| Check | WARN | FAIL |
|---|---|---|
| Transfer (text gzipped) | above 1500 KiB | above 3000 KiB |
| Images total / largest single image | above 1200 / 350 KiB | above 2400 / 700 KiB |
| JS parsed / CSS | above 450 / 120 KiB | above 900 / 250 KiB |
| Requests | above 60 | above 110 |
| Font families / files / bytes | above 2 / 4 / 160 KiB | above 3 / 6 / 320 KiB |
| `<img>` without width and height (or CSS aspect-ratio) | 1 to 3 | 4 or more |
| `<img>` below the fold and not lazy | 1 to 3 | 4 or more |
| Oversized images, `<img>`, CSS background and SVG (natural over 2.2x the shown width) | 1 to 3 | 4 or more |
| Photos as CSS or SVG background below the fold (cannot be lazy) | 1 to 3 | 4 or more |
| WebGL contexts live (load, bottom, peak) | | above 4 (hard cap) |
| WebGL contexts made over the whole scroll | above 12 | above 24 |
| Long tasks / blocking time, median, WebGL off | above 8 / 1.5 s | above 20 / 4 s |
| FCP / LCP, median | above 2.5 / 4.5 s | above 4.5 / 8 s |
| Layout shift, median | above 0.1 | above 0.25 |
| Unused or unmounted interactive/3D bundle modules | 1 or 2 | 3 or more |
| Broken request, sideways overflow | | any |

Sizes are KiB (1024 bytes). The 2.2x rule already covers a 2x screen; a photo that is also upscaled (natural under 0.75x shown) warrants a warning. "Unmounted modules" flags entry modules (WebGL shaders, 3D models, or interactive UI widgets) imported into the bundle that never mount in the DOM; shared utility helpers do not count. Verify every imported 3D/effect module mounts to an active canvas or renders a static fallback cleanly.

## Every visual renders

A visual that shows only its ground (a blank canvas, a photograph never loaded, a reveal that never fired, a picture caught half drawn) is a fault at every width (house rule 2): every picture slot has a real `src`, `width` and `height`. Verify via CDP screenshot inspection that no canvas or visual container renders blank or broken.

## Usual fixes

- **WebGL cost (tech only; 0 contexts on kind other).** At most 4 live contexts per page (house rule): the one effect plus any active canvas, each showing a poster first, mounted at load or lazily as its section nears the screen. One sample per CSS px or less (0.75 when large), about 1.5 megapixels, pixel ratio 1.5 at most; noise, particles and ray marching at half resolution and 30fps or less. Every WebGL piece keeps its still fallback when its shader fails (`effects-usage.md`).
- **Draw still grounds once.** A ground that does not move is drawn one frame, kept as a picture, its context released.
- **Fonts.** At most four font files (`layout-v4.md` section 5; keep under four): preload the regular and the display weight, `font-display: swap`, request only used weights.
- **Size images.** AVIF or WebP through `srcset` at 2x the shown width, never more (a full-bleed hero 2880w at 1440, 780w at 390), the hero under 400 KiB and every other photograph under 250 KiB (WARN threshold 350 KiB for one image), the page's images under 2,400 KiB at 1440 (FAIL threshold; 1,200 KiB WARN), `width` and `height` (or an `aspect-ratio`) on every one and a `--surface` fill while it loads. Lazy and `decoding="async"` below the first screen, never lazy in it; the hero eager with `fetchpriority="high"`. A photo below the fold is an `<img>`, not a CSS background. A place with 8 to 20 photographs stays fast this way.
- **No shift (CLS under 0.1).** Reserve space for images, nav and counters. Animate transform and opacity (colours too); `background-position` only on small text spans; never height, padding or layout. Import only modules the page mounts.
- **Scripts.** Deferred modules, no scroll listeners (the tech animations follow `motion.md`), no layout reads in move handlers. No entry gate or loader; kind other loads no animation library and no WebGL; a real-time 3D model stays near 2 MB compressed with a poster; video ships separate phone and desktop files.
- **First-Paint Readiness.** Ensure above-the-fold hero copy and primary media paint immediately with no splash screens, blocking pre-loaders, or artificial render delays.
