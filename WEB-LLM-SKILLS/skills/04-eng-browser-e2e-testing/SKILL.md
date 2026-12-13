---
name: 04-eng-browser-e2e-testing
description: "General browser end-to-end (E2E) testing workflow: risk-prioritized journeys, semantic locators, network-state waits, authenticated storage state, flake quarantine, and trace artifacts (Playwright & browser automation examples)."
metadata:
  invocation: user-workflow
---

# Browser End-to-End (E2E) Testing Workflow

Create, run, and maintain resilient browser E2E suites covering critical user journeys (auth, checkout/payments, CRUD, multi-step uploads) using **Obscura** (Tier-1 headless CLI/CDP) or **Playwright / Chromium** (Tier-2 full browser), plus Cypress, Vitest browser mode, or optional Agent Browser. *(Full Playwright POM, config, CI YAML, cookie auth, and upload templates live in [references/playwright-patterns.md](references/playwright-patterns.md).)*

---

## 1. Execution Workflow & Runner Detection

### Browser Engine Selection (Two-Tier)
- **Tier 1 -- Obscura CLI (`$PATH` or `--resources--/core-tools/obscura`, default when available):** Use `obscura fetch`, `obscura serve --port 9222 --allow-private-network` (via `@playwright/test` / `playwright` `connectOverCDP`), or optional `obscura mcp` (`browser_snapshot`, `browser_markdown`; render-enabled builds also expose `browser_screenshot`/`browser_pdf`, while CDP exposes `LP.getMarkdown`) for fast DOM journeys, auth cookie flows, SSR checks, and lightweight functional testing.
- **Tier 2 -- Real Chromium / Playwright (escalate when required):** Use full Chromium for cross-browser parity (WebKit/Firefox), visual/CSS layout polish, WebGL/Canvas, Service Workers, Lighthouse/CWV timings, `axe-core` WCAG conformance, Playwright `trace`/`video` artifacts, and full `storageState()` `localStorage` fidelity.
*(See [references/obscura-patterns.md](references/obscura-patterns.md) for CLI/CDP commands, fixture wiring, `--storage-dir`/`addCookies()`, `--allow-private-network` boundaries, and V8 `--eval` rules.)*

1. **Prioritize Journeys by Risk:** `HIGH` (auth, billing, mutations, uploads) -> `MEDIUM` (search, nav) -> `LOW` (visual polish).
2. **Author Deterministically:**
   - Use Page Object Model (POM) + `[data-testid]` / semantic ARIA role locators (`page.locator(...).click()`, never raw `page.click()`).
   - Wait on explicit network/state events (`waitForResponse`, auto-wait locators) -- **never** `waitForTimeout()`.
   - Reuse sealed test cookies/storage state across authenticated specs instead of logging in via UI before every test (on Obscura Tier-1, prefer `--storage-dir` or `context.addCookies()` over `storageState()` `localStorage`).
   - Add explicit environment guards refusing destructive mutation/billing tests against `production`.
3. **Detect Package Manager & Run:** Check `command -v obscura` (or the workspace bundle under `--resources--/core-tools/obscura`) first, or infer `pnpm`, `bun`, `yarn`, or `npm` from lockfiles:
   ```bash
   # Tier 1: Obscura CLI fast check ($PATH or bundled core-tools binary)
   command -v obscura >/dev/null 2>&1 && obscura fetch http://localhost:3000 --allow-private-network --dump markdown

   # Tier 2: Playwright standard run (full trace/video support)
   <pm> exec playwright test --trace on && <pm> exec playwright show-report
   ```

---

## 2. Stability, Flake Quarantine & Artifacts

- **Stress-Test New Critical Paths:** Run new tests repeatedly (`--repeat-each=10` or 3-5x locally) before marking stable.
- **Floor Guard Compliance (`04-eng-universal-engineering-standards`):** Never use `.skip()`, `.only()`, or `.fixme()` to mask a regression during feature/bug work. Quarantine only pre-existing tracked CI infra flakes via `test.fixme(true, 'Tracked flake - Issue #...')`.
- **Artifact Capture (Tier-2 Playwright):** Configure `forbidOnly: !!process.env.CI`, `trace: 'on-first-retry'`, `screenshot: 'only-on-failure'`, `video: 'retain-on-failure'`, and upload HTML/JUnit/trace artifacts in CI on `if: always()`. (Note: Playwright `trace` and `video` artifacts require Tier-2 Chromium; Obscura CDP supports raw `Page.startScreencast` only.)
- **E2E Report Output:** Summarize Passed/Failed/Flaky/Skipped counts, exact failing `file:line`, attached screenshot/trace paths, and root fix.
