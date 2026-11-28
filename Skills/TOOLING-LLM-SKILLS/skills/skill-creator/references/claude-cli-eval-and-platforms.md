# Description Optimization & Harness-Specific Execution Notes

> **Parent Skill:** [skill-creator](../SKILL.md)

Use this guide when optimizing `SKILL.md` frontmatter trigger accuracy with the bundled Claude CLI scripts (`run_eval.py` / `run_loop.py`) or adapting evaluation workflows across host environments without local subagent/browser tooling.

---

## 1. Automated Description Optimization (Claude Code CLI Only)

Because `scripts/run_eval.py` and `scripts/improve_description.py` invoke `claude -p` via subprocess against `.claude/commands/`, this automated pipeline applies **only** when running inside an environment with the Claude Code CLI installed and authenticated. On web/IDE harnesses without `claude -p`, review trigger descriptions manually using realistic negative near-miss prompts instead.

### Workflow

1. **Generate 20 Trigger Eval Queries:**
   - Save JSON (`[{"query": "...", "should_trigger": true/false}]`): 8–10 realistic, detailed should-trigger prompts + 8–10 nuanced near-miss should-not-trigger prompts (share surface keywords but belong to another domain). Simple 1-step prompts ("read file X") fail to discriminate triggering.
2. **Interactive User Review:**
   - Inject queries into `assets/eval_review.html` (`__EVAL_DATA_PLACEHOLDER__`, `__SKILL_NAME_PLACEHOLDER__`, `__SKILL_DESCRIPTION_PLACEHOLDER__`), write `/tmp/eval_review_<skill>.html`, open in browser, and export `~/Downloads/eval_set.json`.
3. **Run Optimization Loop:**
   ```bash
   python3 -B -m scripts.run_loop \
     --eval-set <path-to-trigger-eval.json> \
     --skill-path <path-to-skill> \
     --model <session-model-id> \
     --max-iterations 5 \
     --verbose
   ```
   *(Pass `-B` to Python invocations inside clean skill repos to prevent creating `__pycache__/*.pyc` artifacts.)*
4. **Update Frontmatter:** Apply `best_description` from the JSON report (selected on held-out test split) and verify `scripts/quick_validate.py` still passes (no `<`/`>` characters in `description`).

---

## 2. Environment Adaptations (No Subagents / No Display)

- **No Subagent Tool (e.g., Web Chat Interfaces):** Run the 2–3 test prompts sequentially inline reading the drafted `SKILL.md`, skip automated baseline benchmarking and blind A/B comparison (`comparator.md`), present generated artifacts directly for user review, and skip `claude -p` CLI optimization.
- **No Local Browser / Display (Headless Remote VMs):** Pass `--static <output_path>` to `eval-viewer/generate_review.py` so feedback exports as a downloadable `feedback.json` rather than binding a localhost server.
- **Read-Only Installed Skill Directories:** Copy existing skills to `/tmp/<skill-name>/` before editing or packaging via `python3 -B -m scripts.package_skill`.
