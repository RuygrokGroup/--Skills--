# Floor guard: reference contract & shell implementation

Every numbered dimension in `CONSTRAINTS.md` maps to a de facto tool (Step 4). The **floor** does not: it is a diff-scoped check for the five moves in Step 6, and without a shipped reference every agent invents its own, so two runs (or a Python repo and a Go one) produce two different guards. That is the exact non-determinism this skill exists to remove.

The canonical implementation lives in `scripts/floor-guard.sh` (`.agents/scripts/floor-guard.sh` in linked projects) — pure Bash + `git` + `awk` with zero Node.js or external runtime dependencies.

## Contract

- **Input:** the diff between the merge base (`--base <ref>`, default `origin/main`) and the working tree (added *and* removed lines, plus untracked files). A guard that reads only `git diff` misses new files and staged-but-uncommitted work.
- **Detects the five Step 6 moves:**
  1. Weakened or removed thresholds/rules in `CONSTRAINTS.md` (direction-aware pairing for minimum `>=`/at least vs maximum `<=`/at most; any undirected numeric change is flagged).
  2. Test made easier (`.skip`, `.todo`, `xit`, `xdescribe`, `@pytest.mark.skip`, `t.Skip`, a deleted test file, or an `expect`/`assert`/`should` removed from a test file that stayed).
  3. Silenced checker (`@ts-ignore`, `@ts-nocheck`, `eslint-disable`, `biome-ignore`, `# noqa`, `# type: ignore`, `istanbul ignore`, `nosemgrep`, `gitleaks:allow`, `Stryker disable`).
  4. Unfinished work (`throw new Error/NotImplemented`, empty `catch {}`, `TODO`, `pass # stub`).
  5. New Exceptions row (`| W<N> |` or `| E<N> |`) added to `CONSTRAINTS.md`.
- **Exit codes:** `0` clean, `1` at least one floor violation (block the change), `2` the guard could not run (no merge base, not a git repo). Never let a `2` read as a `0`.
- **Reports the rule and the location, never the matched secret value.** Redaction is not optional (Step 4).
- **Tightening is silent, loosening is loud:** only surfaces moves that lower the bar (dropping an Exception row or tightening a numeric threshold passes cleanly).

## Usage

```bash
bash scripts/floor-guard.sh [--base <ref>]
```

Or copy `scripts/floor-guard.sh` into your project's `scripts/` directory (or invoke `bash .agents/scripts/floor-guard.sh --base origin/main` in linked projects) in `check:fast` / CI.

## Adapting it

- **Patterns are the only stack-specific part.** Add your language's suppression and stub forms to the three POSIX ERE regexes in `floor-guard.sh`; the diff plumbing, the `CONSTRAINTS.md` checks, and the exit codes stay as-is.
- **A `.constraintsignore`** (one glob per line) can optionally be added if you need to exempt a generated or vendored path before flagging, keeping genuine exemptions tracked in git rather than loosening rules.
- **Escalation:** This is deliberately regex-shallow: it catches cheap-road-to-green shortcuts on every diff. Once you outgrow it, move to a dedicated runner (Escalation Path level 3).
