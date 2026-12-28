# Obscura Browser Reference Patterns

Companion reference for `eng-browser-e2e-testing`. Provides Tier-1 headless CLI and CDP patterns using `obscura` (`h4ckf0r0day/obscura`) when available on `$PATH` or via the workspace bundle at `--resources--/core-tools/obscura/`, with automatic fallback to Playwright / Chromium when absent.

---

## 1. Availability Check & CLI Basics

From the project root, use the same resolver as installation. Substitute `.claude/scripts` for Claude or `scripts` in the source collection. It checks PATH, any explicit `OBSCURA_BUNDLED_PATH`, then the project-local executable. Diagnostics go to stderr. Use the returned path only after successful resolution. Otherwise use the full browser.

```bash
OBSCURA=$(bash .agents/scripts/resolve-obscura.sh)
```

Common `obscura fetch` flags:
```bash
# Extract LLM-ready Markdown from a JS-rendered external page (NO --allow-private-network)
"$OBSCURA" fetch https://example.com/docs --dump markdown

# Compare raw SSR HTML vs. post-hydration DOM on local dev server
"$OBSCURA" fetch http://localhost:3000 --allow-private-network --dump original
"$OBSCURA" fetch http://localhost:3000 --allow-private-network --dump html

# Wait for a SPA selector or collect hydrated assets (keep adaptive settle enabled)
"$OBSCURA" fetch http://localhost:3000 --allow-private-network --selector "[data-testid='app']"
"$OBSCURA" fetch http://localhost:3000 --allow-private-network --dump assets

# Persistent auth cookies/storage directory for authenticated local journeys
"$OBSCURA" fetch http://localhost:3000/dashboard --allow-private-network --storage-dir /tmp/obscura-auth --dump html
```

---

## 2. Local CDP Server (`obscura serve` + Playwright)

Start Obscura as a local CDP target (track PID for cleanup, use a free port if `9222` is occupied):
```bash
PORT="${OBSCURA_PORT:-9222}"
"$OBSCURA" serve --port "$PORT" --allow-private-network &
OBSCURA_PID=$!
trap 'kill "$OBSCURA_PID" 2>/dev/null || true' EXIT
```

Import `{ chromium }` from `'@playwright/test'` or `'playwright'` (avoid direct `'playwright-core'` imports under strict `pnpm` workspaces), and always close the CDP connection in `finally`:
```typescript
import { chromium } from '@playwright/test'; // or 'playwright'

const browser = await chromium.connectOverCDP(`http://127.0.0.1:${process.env.OBSCURA_PORT || '9222'}`);
try {
  const context = browser.contexts()[0] ?? await browser.newContext();
  await context.addCookies([{ name: 'session', value: 'test-token', url: 'http://localhost:3000' }]);
  const page = await context.newPage();
  await page.goto('http://localhost:3000');
} finally {
  await browser.close();
}
```

- **`@playwright/test` Fixture Wiring:** Playwright's `use.connectOptions` speaks Playwright RPC rather than raw CDP. To run `@playwright/test` specs against Obscura, override the `browser` worker fixture to return `await chromium.connectOverCDP(cdpUrl)` instead of using `connectOptions`.
- **Optional `obscura mcp` (`stdio`):** Exposes `browser_navigate`, `browser_snapshot`, `browser_markdown`, `browser_click`, `browser_fill`, and `browser_evaluate` (plus `browser_screenshot`/`browser_pdf` on render-enabled builds; `LP.getMarkdown` is the underlying CDP method).

---

## 3. Guardrails & Known Limitations

- **Session-Wide SSRF Boundary (`--allow-private-network`):** Obscura blocks loopback/RFC1918/metadata addresses by default. Pass `--allow-private-network` **only** against trusted local dev/staging servers; **never** navigate untrusted external URLs inside an `--allow-private-network` `obscura serve` session, and **never** set `OBSCURA_ALLOW_PRIVATE_NETWORK=1` globally in persistent IDE `obscura mcp` config.
- **Playwright Parity Limits:** Playwright `trace`, `page.video()`, cross-browser WebKit/Firefox, and origin-scoped `storageState()` `localStorage` fidelity are limited/unsupported on Obscura CDP--use `--storage-dir` or `context.addCookies()` for auth, and escalate to Tier-2 Chromium when those features are needed.
- **V8 `--eval` `const` Gotcha:** Multi-statement `--eval` snippets starting with `const` can return `null` in V8. Wrap multi-statement expressions in an IIFE:
  ```bash
  "$OBSCURA" fetch http://localhost:3000 --allow-private-network --eval "(function(){ const h = document.querySelector('h1'); return h ? h.textContent : null; })()"
  ```
- **Render-Only Flags:** `--font-dir <path>` and `browser_screenshot`/`browser_pdf` require a render-enabled Obscura build (`--features render`, default on `obscura-cli`).
- **When to Escalate to Tier-2 (Real Chromium):** Always use real Chromium + Playwright / Lighthouse / `axe-core` for visual CSS/layout sign-off (`scrollWidth === clientWidth`, layout parity), WebGL/Canvas shaders, Service Workers, Core Web Vitals timings, and WCAG accessibility audits.
