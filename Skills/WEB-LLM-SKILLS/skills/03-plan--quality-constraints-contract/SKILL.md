---
name: 03-plan--quality-constraints-contract
description: "Codifies project quality bars as CONSTRAINTS.md contracts with sane numeric defaults, de facto tool wiring, and diff-scoped floor guards (floor-guard.sh / quality-gate.sh) so agents cannot silently weaken standards."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Quality Constraints Contract

## Overview

Other skills describe what good looks like in prose that vanishes at session end. This skill creates a written, mechanically enforced `CONSTRAINTS.md` contract at the repository root—recording chosen thresholds and wiring de facto tools + `scripts/floor-guard.sh` / `scripts/quality-gate.sh` into the edit/verify/CI loop.

All full templates, the 13-tool install matrix, sane numeric defaults, ratchet patterns, and rationalization tables live in [references/constraints-catalog.md](references/constraints-catalog.md) and [references/floor-guard.md](references/floor-guard.md).

---

## When to Use

Apply when:
- Starting a project or major feature with no written quality bar
- User asks to *"set up constraints"*, *"add quality gates"*, or *"define our standards"*
- CI checks exist without clear merge-blocking contracts, or thresholds get debated per-PR
- Before running `03-plan--bounded-autonomous-loops` or unattended multi-step execution

**When NOT to use:**
- `CONSTRAINTS.md` already exists and is not being modified — read and obey it instead
- Throwaway spikes, one-off scripts, or requests strictly asking for a review (`04-eng--code-and-pr-review`)

*(In non-interactive CI or autonomous runs with no `CONSTRAINTS.md`, skip the interview, enforce the Floor from `references/constraints-catalog.md`, and flag numbered dimensions for a human.)*

---

## The Process

### Step 1: Detect Before You Ask
Inspect `package.json` / `pyproject.toml` / `go.mod` / `Cargo.toml`, lockfiles, test scripts, linters (`eslint.config.*`, `biome.json`, `.ruff.toml`), coverage output, `.github/workflows/`, and agent instruction files. Report findings in two lines before asking anything.

### Step 2: Four Questions (Each With a Safe Default)
Follow `02-disc--intent-elicitation`'s one-question-at-a-time rule; stop at four questions:

1. **Dimensions beyond the floor:** *(a) New-code coverage, (b) Security scanning, (c) Performance budgets, (d) Accessibility, (e) Architecture boundaries* — Default: `(a)` and `(b)` if a test runner and input surface exist.
2. **Mid-task failure behavior:** Block or warn? — Default: Block on the floor, warn on other dimensions for two weeks (block in unattended loops).
3. **Target numbers:** Specific numbers or measure-and-hold ratchet? — Default: Measure today's baseline and hold it (`references/constraints-catalog.md`).
4. **Local feedback budget:** Max wait before handback? — Default: `<= 90s` at task end (`< 5s` on edit), unlimited in CI.

### Step 3: Write `CONSTRAINTS.md` & Wire Tools
1. Create `CONSTRAINTS.md` at the repository root using the canonical template in [references/constraints-catalog.md](references/constraints-catalog.md). Every row must name the exact command that enforces it (`Checked by`) and where it runs (`Runs at`).
2. Add `Read CONSTRAINTS.md before writing code. Do not weaken it to make a change pass.` to the project's primary agent instruction file (if present).
3. Wire de facto tools (`tsc`, `mypy`, `eslint`/`biome`/`ruff`, `vitest`/`pytest-cov`, `semgrep`, `gitleaks --redact`, `osv-scanner`, `lighthouse`, `axe-core`) and copy `WEB-LLM-SKILLS/scripts/quality-gate.sh` + `WEB-LLM-SKILLS/scripts/floor-guard.sh` into project checks (`check:fast`, `check:task`, `check:security`, `check:a11y`, `check:full`).
4. Test every enforced command against a deliberate violation, a clean control, and a scanner error before calling it active.

### Step 4: Guard the Bar & Escalate Incrementally
- **Escalation Path:** Start at **Level 1 (Written `CONSTRAINTS.md`)** or **Level 2 (Scripted `check:fast`/`floor-guard.sh`)** — most projects never need custom tooling beyond Level 2, and the Floor Guard works on day one with zero tool installs.
- **External Anchor:** Ensure at least one check is external (`axe-core`, `osv-scanner`, `lighthouse`) rather than relying solely on self-written unit tests.

---

## Verification Checklist

- [ ] `CONSTRAINTS.md` exists at repo root and every number states a reason
- [ ] Floor Guard (`scripts/floor-guard.sh`) passes cleanly on the current branch
- [ ] Every selected dimension has an installed tool and working command tested on a real violation + clean control
- [ ] Fast check stays `< 5s` (`check:task` `<= 90s`), at least one external constraint exists, and all Exceptions have owner + `<= 90`-day expiry

## See Also

- `02-disc--intent-elicitation` · `04-eng--test-driven-development` · `04-eng--review-feedback-triage` · `05-back--application-security-audit` · `05-back--performance-and-profiling`
