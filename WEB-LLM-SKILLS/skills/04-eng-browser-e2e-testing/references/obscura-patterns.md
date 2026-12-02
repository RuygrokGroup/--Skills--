# Obscura Browser Reference Patterns

Companion reference for `04-eng-browser-e2e-testing`. Provides Tier-1 headless CLI and CDP patterns using `obscura` (`h4ckf0r0day/obscura`) when installed on `$PATH`, with automatic fallback to Playwright / Chromium when absent.

---

## 1. Availability Check & CLI Basics

Check availability before invoking:
```bash
command -v obscura >/dev/null 2>&1
```

Common `obscura fetch` flags:
```bash
# Extract LLM-ready Markdown from a JS-rendered page
obscura fetch https://example.com/docs --dump markdown

# Compare raw SSR HTML vs. post-hydration DOM
obscura fetch http://localhost:3000 --allow-private-network --dump original
obscura fetch http://localhost:3000 --allow-private-network --dump html

# Wait for a selector or skip settle delay for fast checks
obscura fetch http://localhost:3000 --allow-private-network --selector "[data-testid='app']"
obscura fetch http://localhost:3000 --allow-private-network --wait 0 --dump assets
```

---

## 2. Local CDP Server (`obscura serve` + `playwright-core`)

Start Obscura as a lightweight local CDP target for `playwright-core` (`connectOverCDP`):
```bash
obscura serve --port 9222 --allow-private-network
```

```typescript
import { chromium } from 'playwright-core';

const browser = await chromium.connectOverCDP('http://127.0.0.1:9222');
const context = browser.contexts()[0] ?? await browser.newContext();
const page = await context.newPage();
await page.goto('http://localhost:3000');
```

*(If `obscura mcp` is optionally configured in your IDE/CLI, `browser_navigate`, `browser_snapshot`, `browser_markdown`, `browser_click`, `browser_fill`, and `browser_evaluate` expose the same engine over local `stdio`.)*

---

## 3. Guardrails & Known Limitations

- **SSRF Boundary (`--allow-private-network`):** Obscura blocks loopback/RFC1918 addresses by default. Pass `--allow-private-network` **only** for explicit local dev/staging servers; **never** pass it when fetching external or untrusted URLs.
- **V8 `--eval` `const` Gotcha:** Multi-statement `--eval` snippets starting with `const` can return `null` in V8. Always wrap multi-statement expressions in an IIFE:
  ```bash
  obscura fetch http://localhost:3000 --allow-private-network --eval "(function(){ const h = document.querySelector('h1'); return h ? h.textContent : null; })()"
  ```
- **Custom Fonts:** Pass `--font-dir <path>` when testing custom local font rendering.
- **When to Escalate to Tier-2 (Real Chromium):** Always use real Chromium + Playwright / Lighthouse / `axe-core` for visual CSS/layout sign-off, WebGL/Canvas shaders, Service Workers, Core Web Vitals timings, and WCAG accessibility audits.
