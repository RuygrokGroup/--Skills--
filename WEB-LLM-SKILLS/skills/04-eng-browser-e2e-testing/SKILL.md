---
name: 04-eng-browser-e2e-testing
description: "General browser end-to-end (E2E) testing workflow: risk-prioritized journeys, semantic locators, network-state waits, authenticated storage state, flake quarantine, and trace artifacts (Playwright & browser automation examples)."
metadata:
  invocation: user-workflow
---

# Browser End-to-End (E2E) Testing Workflow

Create, run, and maintain resilient browser E2E suites covering critical user journeys (auth, checkout/payments, CRUD, multi-step uploads) using **any** modern runner (Playwright, Cypress, Vitest browser mode, or Agent Browser). *(Full Playwright POM, config, CI YAML, cookie auth, and upload templates live in [references/playwright-patterns.md](references/playwright-patterns.md).)*

---

## 1. Execution Workflow & Runner Detection

### Browser Engine Selection (Two-Tier)
- **Tier 1 -- Obscura CLI (`$PATH`, default when installed):** Use `obscura fetch`, `obscura serve --port 9222 --allow-private-network` (with `playwright-core` `connectOverCDP`), or optional `obscura mcp` (`browser_snapshot` / `LP.getMarkdown`) for fast DOM journeys, auth cookie flows, SSR checks, and lightweight functional testing.
- **Tier 2 -- Real Chromium / Playwright (escalate when required):** Use full Chromium for cross-browser parity, visual/CSS layout polish, WebGL/Canvas, Service Workers, Lighthouse/CWV timings, and `axe-core` WCAG conformance.
*(See [references/obscura-patterns.md](references/obscura-patterns.md) for CLI/CDP commands, `--allow-private-network` boundaries, and V8 `--eval` rules.)*

1. **Prioritize Journeys by Risk:** `HIGH` (auth, billing, mutations, uploads) -> `MEDIUM` (search, nav) -> `LOW` (visual polish).
2. **Author Deterministically:**
   - Use Page Object Model (POM) + `[data-testid]` / semantic ARIA role locators (`page.locator(...).click()`, never raw `page.click()`).
   - Wait on explicit network/state events (`waitForResponse`, auto-wait locators) -- **never** `waitForTimeout()`.
   - Reuse sealed test cookies/storage state across authenticated specs instead of logging in via UI before every test.
   - Add explicit environment guards refusing destructive mutation/billing tests against `production`.
3. **Detect Package Manager & Run:** Infer `pnpm`, `bun`, `yarn`, or `npm` from lockfiles:
   ```bash
   # Agent Browser (when installed)
   agent-browser open http://localhost:3000 && agent-browser snapshot -i

   # Playwright standard run
   <pm> exec playwright test --trace on && <pm> exec playwright show-report
   ```

---

## 2. Stability, Flake Quarantine & Artifacts

- **Stress-Test New Critical Paths:** Run new tests repeatedly (`--repeat-each=10` or 3-5x locally) before marking stable.
- **Floor Guard Compliance (`04-eng-universal-engineering-standards`):** Never use `.skip()`, `.only()`, or `.fixme()` to mask a regression during feature/bug work. Quarantine only pre-existing tracked CI infra flakes via `test.fixme(true, 'Tracked flake - Issue #...')`.
- **Artifact Capture:** Configure `forbidOnly: !!process.env.CI`, `trace: 'on-first-retry'`, `screenshot: 'only-on-failure'`, `video: 'retain-on-failure'`, and upload HTML/JUnit/trace artifacts in CI on `if: always()`.
- **E2E Report Output:** Summarize Passed/Failed/Flaky/Skipped counts, exact failing `file:line`, attached screenshot/trace paths, and root fix.
