---
name: eng-browser-e2e-testing
description: "Use when checking DOM state, SSR or login flows, or writing and running browser E2E tests. Prefer Obscura for functional checks. Use Chromium or Playwright for visual fidelity, traces or cross-browser coverage."
metadata:
  invocation: user-workflow
---

# Browser End-to-End (E2E) Testing Workflow

Create, run, and maintain resilient browser E2E suites covering critical user journeys (auth, checkout/payments, CRUD, multi-step uploads) using **Obscura** (Tier-1 headless CLI/CDP) or **Playwright / Chromium** (Tier-2 full browser), plus Cypress, Vitest browser mode, or optional Agent Browser. *(Full Playwright POM, config, CI YAML, cookie auth, and upload templates live in [references/playwright-patterns.md](references/playwright-patterns.md).)*

---

## 1. Execution Workflow & Runner Detection

### Browser Engine Selection (Two-Tier)
Start with Obscura for supported checks. If unavailable or the task needs a full browser, go directly to Tier 2. Playwright can control Obscura via CDP. Keep the project's required test suite intact regardless of engine.
- **Tier 1 -- Obscura CLI:** Use `obscura fetch`, `obscura serve --port 9222 --allow-private-network` (via `@playwright/test` / `playwright` `connectOverCDP`), or optional `obscura mcp` (`browser_snapshot`, `browser_markdown`; render-enabled builds also expose `browser_screenshot`/`browser_pdf`, while CDP exposes `LP.getMarkdown`) for fast DOM journeys, auth cookie flows, SSR checks, and lightweight functional testing.
- **Tier 2 -- Real Chromium / Playwright (escalate when required):** Run the relevant browsers for parity (Chromium, WebKit, Firefox). Use Chromium for visual/CSS layout polish, WebGL/Canvas, Service Workers, Lighthouse/CWV timings, `axe-core` WCAG conformance, Playwright `trace`/`video` artifacts, and full `storageState()` `localStorage` fidelity.
*(See [references/obscura-patterns.md](references/obscura-patterns.md) for CLI/CDP commands, fixture wiring, `--storage-dir`/`addCookies()`, `--allow-private-network` boundaries, and V8 `--eval` rules.)*

1. **Prioritize Journeys by Risk:** `HIGH` (auth, billing, mutations, uploads) -> `MEDIUM` (search, nav) -> `LOW` (visual polish).
2. **Author Deterministically:**
   - Use Page Object Model (POM) + `[data-testid]` / semantic ARIA role locators (`page.locator(...).click()`, never raw `page.click()`).
   - Wait on explicit network/state events (`waitForResponse`, auto-wait locators) -- **never** `waitForTimeout()`.
   - Reuse sealed test cookies/storage state across authenticated specs instead of logging in via UI before every test (on Obscura Tier-1, prefer `--storage-dir` or `context.addCookies()` over `storageState()` `localStorage`).
   - Add explicit environment guards refusing destructive mutation/billing tests against `production`.
3. **Detect Package Manager & Run:** Run the resolver from the active installation (`.agents/scripts` below, `.claude/scripts` for Claude, or `scripts` in the collection). For the project suite, infer `pnpm`, `bun`, `yarn`, or `npm` from lockfiles:
   ```bash
   # Tier 1: Obscura CLI fast check ($PATH or bundled core-tools binary)
   if OBSCURA=$(bash .agents/scripts/resolve-obscura.sh); then
     "$OBSCURA" fetch http://localhost:3000 --allow-private-network --dump markdown
   fi

   # Tier 2: Playwright standard run (full trace/video support)
   <pm> exec playwright test --trace on && <pm> exec playwright show-report
   ```

---

## 2. Stability, Flake Quarantine & Artifacts

- **Stress-Test New Critical Paths:** Run new tests repeatedly (`--repeat-each=10` or 3-5x locally) before marking stable.
- **Floor Guard Compliance (`eng-universal-engineering-standards`):** Never use `.skip()`, `.only()`, or `.fixme()` to mask a regression during feature/bug work. Quarantine only pre-existing tracked CI infra flakes via `test.fixme(true, 'Tracked flake - Issue #...')`.
- **Artifact Capture (Tier-2 Playwright):** Configure `forbidOnly: !!process.env.CI`, `trace: 'on-first-retry'`, `screenshot: 'only-on-failure'`, `video: 'retain-on-failure'`, and upload HTML/JUnit/trace artifacts in CI on `if: always()`. (Note: Playwright `trace` and `video` artifacts require Tier-2 Chromium; Obscura CDP supports raw `Page.startScreencast` only.)
- **E2E Report Output:** Summarize Passed/Failed/Flaky/Skipped counts, exact failing `file:line`, attached screenshot/trace paths, and root fix.
