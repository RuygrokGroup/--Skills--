# Quality Constraints Catalog & Tooling Reference

Companion reference for `04-eng-quality-constraints-contract`. Contains the `CONSTRAINTS.md` template, de facto tool matrix, lifecycle placement, bar-guard rules, sane defaults, and anti-rationalization tables.

---

## 1. Canonical `CONSTRAINTS.md` Template (Repo Root)

```markdown
# Constraints

Last reviewed: YYYY-MM-DD by @owner

## Floor (always enforced, no setup required)

- No new suppression comments (`04-eng-universal-engineering-standards` Floor Guard): `@ts-ignore`, `@ts-nocheck`, `eslint-disable`, `biome-ignore`, `# noqa`, `# type: ignore`, `istanbul ignore`, `nosemgrep`, `gitleaks:allow`, `Stryker disable`
- No unimplemented stubs: `throw new Error("Not implemented")`, empty `catch {}`, `TODO` stubs
- No skipped or deleted tests without a reason in the commit message
- No secrets in source
- This file does not get weakened to make a change pass

## Enforced with numbers

| Dimension | Rule | Checked by | Runs at |
|-----------|------|-----------|---------|
| Types | Zero type errors | `tsc --noEmit` | every edit |
| Lint | Zero errors from our config | `biome check` | every edit |
| Secrets | No secrets in source | `gitleaks dir . --redact` | every edit |
| Coverage | Changed lines >= 80% covered | `vitest run --coverage` + git diff | task end, CI |
| Security: code | Nothing at high or above | `<pm> run check:security` | CI |
| Security: deps | Nothing at high or above | `osv-scanner scan source -r .` | CI |
| Accessibility | Zero critical or serious | `<pm> run check:a11y` | preview deploy |
| Performance | LCP <= 2500ms, CLS <= 0.1 | `lighthouse $PREVIEW_URL --output=json` | preview deploy |

## Measured, not yet enforced

| Metric | Today | Direction |
|--------|-------|-----------|
| Project coverage | 62.4% | must not fall |
| Bundle size (main) | 184 kB | must not grow |

## Exceptions

| ID | Rule | Path | Reason | Owner | Expires |
|----|------|------|--------|-------|---------|
| W1 | `no-explicit-any` | `src/legacy/**` | Rewrite tracked in ENG-441 | @owner | YYYY-MM-DD |
```

Add one line to the repository's primary agent instruction file (if used):
`Read CONSTRAINTS.md before writing code. Do not weaken it to make a change pass.`

---

## 2. De Facto Tool Matrix

| Dimension | Tool | Install | Run | Gate on |
|-----------|------|---------|-----|---------|
| Types (TS) | tsc | already there | `tsc --noEmit` | any error |
| Types (Python) | mypy | `pip install mypy` | `mypy .` | any error |
| Lint | existing config | already there | `eslint .` / `biome check` / `ruff check` | any error |
| Coverage (JS) | Vitest / Jest | `<pm> add -D @vitest/coverage-v8` | `vitest run --coverage` | changed lines |
| Coverage (Python) | pytest-cov | `pip install pytest-cov` | `pytest --cov --cov-report=lcov` | changed lines |
| Security: code | Semgrep (`opengrep` alt) | `pipx install semgrep` | `<pm> run check:security` | high/critical/`ERROR` |
| Security: secrets | gitleaks | `brew install gitleaks` | `gitleaks dir . --redact --no-banner` | any finding |
| Security: deps | osv-scanner | `brew install osv-scanner` | `osv-scanner scan source -r .` | high or above |
| Performance: page | Lighthouse | `<pm> add -D lighthouse` | `lighthouse $URL --output=json --quiet` | LCP, CLS, score |
| Performance: bundle | size-limit | `<pm> add -D size-limit` | `size-limit --json` | per-entry budget |
| Accessibility | axe-core | `<pm> add -D @axe-core/cli` | `<pm> run check:a11y` | serious/critical |
| Architecture | dependency-cruiser | `<pm> add -D dependency-cruiser` | `depcruise src` | any violation |
| Assertion quality | Stryker | `<pm> add -D @stryker-mutator/core` | `stryker run --mutate <changed>` | mutation score |

*(Detect `<pm>` from lockfile; mirror targets in `Makefile` / `pyproject.toml` on non-JS stacks.)*

### Five Critical Pitfalls
1. **`--redact` on gitleaks is mandatory** so matched secrets never land in transcripts or summaries.
2. **Lighthouse and axe require a live URL** -- drop them cleanly on CLIs/libraries with no HTTP target.
3. **Scope slow tools to the diff** (`stryker run --mutate`, Semgrep path lists).
4. **Reuse existing `lcov` output** intersected with `git diff` rather than running tests twice.
5. **Check Semgrep registry license** before redistributing rules (`opengrep` shares the format).

### Reproducible Script Wiring (`package.json` Example)
Copy `scripts/quality-gate.sh` (pure Bash + `jq`/`python3` fallback) into your project's `scripts/` (or use `.claude/scripts/` or `.agents/scripts/` in installed projects):

```json
{
  "scripts": {
    "check:fast": "tsc --noEmit && eslint . && gitleaks dir . --redact --no-banner",
    "check:task": "<pm> run check:fast && vitest run --coverage",
    "check:security": "semgrep scan --config p/default --strict --json > semgrep-results.json && bash scripts/quality-gate.sh semgrep semgrep-results.json",
    "check:a11y": "axe \"$PREVIEW_URL\" --tags wcag2a,wcag2aa,wcag21aa --stdout > axe-results.json && bash scripts/quality-gate.sh axe axe-results.json",
    "check:full": "<pm> run check:task && <pm> run check:security && osv-scanner scan source -r ."
  }
}
```

Test every command against a deliberate violation, a clean control, and a scanner error before calling it enforced (`CONSTRAINTS.md` remains the canonical truth if scripts drift).

---

## 3. Lifecycle Placement & Bar Guard

| Phase | Workflow / Script | What runs | Budget |
|-------|---------|-----------|--------|
| BUILD | `<pm> run check:fast` | Types, lint, secrets, the floor | `< 5s`, changed file only |
| VERIFY | `<pm> run check:task` | Related tests, coverage on changed lines | `< 90s` |
| REVIEW | `04-eng-code-and-pr-review` + `<pm> run check:full` | Full suite + `scripts/floor-guard.sh` | minutes |
| SHIP | `04-eng-pre-completion-verification` + CI | Direction checks, no regressions | CI |

Watch diffs for five bar-lowering moves (enforced by `scripts/floor-guard.sh` & [floor-guard.md](floor-guard.md)):
1. **Threshold moved** downward or rule deleted in `CONSTRAINTS.md`.
2. **Test made easier** (`.skip()`, `.only()`, deleted test files, stripped `expect`/`assert`).
3. **Checker silenced** (`@ts-ignore`, `eslint-disable`, `istanbul ignore`, `Stryker disable`, `nosemgrep`, `gitleaks:allow`, `#[allow]`, `//nolint`).
4. **Unfinished work** (`throw new Error("Not implemented")`, empty `catch {}`, `TODO` stubs in code).
5. **Unapproved exception** added to `CONSTRAINTS.md`.

Rank checks by circularity: **External** (axe-core, osv-scanner, Lighthouse) > **Project** (lint, architecture boundaries) > **Suite** (own tests). Ensure at least one external check exists.

---

## 4. Sane Defaults, Ratchets, Rationalizations & Red Flags

| Constraint | Default | Why this number |
|------------|---------|-----------------|
| Coverage of changed lines | `>= 80%` | Forces tests while allowing thin config lines |
| Project coverage | today's value, must not fall | Zero-argument adoption via ratchet |
| Mutation score (if used) | `>= 60%` to start (`80%` mature) | Realistic baseline on un-mutated suites |
| Dependency vulnerabilities | nothing at high or above | Filters low-severity noise |
| LCP / CLS | `<= 2500 ms` / `<= 0.1` | Core Web Vitals "good" thresholds |
| Accessibility | `0` serious or critical axe findings | Avoids minor/moderate bike-shedding |
| Exception lifetime | `90 days` | Long enough to fix, short enough to track |
| Ratchet tolerance | `0.5%` | Absorbs minor unrelated file drift |

**Ratchets:** Record today's value under `Measured, not yet enforced` with `must not fall` / `must not grow`; update upward when improved, fail when it regresses.

| Common Rationalization | Reality |
|--------|---------|
| *"We'll add constraints once code settles"* | Code settles around whatever was allowed while moving. |
| *"Our tests are the constraints"* | Self-written tests don't cover new-line %, CVEs, or bundle growth. |
| *"We can't hit 80% coverage"* | Ratchet today's number (`must not fall`) instead. |
| *"Slow checks stall the agent"* | Move slow tools out of `check:fast` into CI/VERIFY. |
| *"Constraints block shipping"* | Use a dated, owned Exception -- never delete the rule. |

**Red Flags:** Interview past 4 questions; budget the repo fails today without a ratchet; number with no backing tool; hand-rolled checker instead of de facto tool; `CONSTRAINTS.md` edited in the same commit as failing feature code; exception with no owner or >1 year expiry; passing `--no-verify`.
