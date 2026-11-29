# Running & Evaluating Skill Test Cases (Eval Loop & Viewer)

> **Parent Skill:** [skill-creator](../SKILL.md)

Complete sequence for running paired with-skill vs. baseline subagents, capturing execution telemetry, grading assertions programmatically, aggregating benchmarks, and collecting human feedback in `eval-viewer/generate_review.py`.

---

## Step 1: Spawn Paired Runs in the Same Turn

Store outputs in `<skill-name>-workspace/iteration-<N>/<eval-name>/` (create directories as needed):
- **With-skill run:** Point subagent at `<path-to-skill>`, save outputs to `with_skill/outputs/`.
- **Baseline run:** If creating a new skill -> no skill (`without_skill/outputs/`). If improving an existing skill -> snapshot prior skill (`cp -r <skill-path> <workspace>/skill-snapshot/`) -> `old_skill/outputs/`.

Write `eval_metadata.json` per test case (`eval_name` descriptive, not `eval-0`):
```json
{
  "eval_id": 0,
  "eval_name": "descriptive-name-here",
  "prompt": "The user's task prompt",
  "assertions": []
}
```

## Step 2: Draft Assertions While Runs Execute

Draft objectively verifiable assertions (`eval_metadata.json` + `evals/evals.json`) and explain them to the user. Subjective style/design skills are better evaluated qualitatively than forced into brittle regex assertions.

## Step 3: Capture Timing Telemetry Immediately

Save `total_tokens` and `duration_ms` from each subagent completion notification to `timing.json`:
```json
{
  "total_tokens": 84852,
  "duration_ms": 23332,
  "total_duration_seconds": 23.3
}
```

## Step 4: Grade, Aggregate & Launch Viewer

1. **Grade:** Run `agents/grader.md` (plus deterministic scripts for objective checks) writing `grading.json` with exact keys `text`, `passed`, and `evidence`.
2. **Aggregate Benchmark:**
   ```bash
   python3 -B -m scripts.aggregate_benchmark <workspace>/iteration-N --skill-name <name>
   ```
   (See `references/schemas.md` for `benchmark.json` / `benchmark.md` structure; run analyst pass per `agents/analyzer.md`).
3. **Launch Review Viewer (Always before agent self-revising):**
   ```bash
   nohup python3 -B <skill-creator-path>/eval-viewer/generate_review.py \
     <workspace>/iteration-N \
     --skill-name "my-skill" \
     --benchmark <workspace>/iteration-N/benchmark.json \
     > /dev/null 2>&1 &
   VIEWER_PID=$!
   ```
   Pass `--previous-workspace <workspace>/iteration-<N-1>` on iteration 2+. In headless/remote environments without a display, pass `--static <output_path>` so reviews export as `feedback.json`.

## Step 5: Process `feedback.json` & Clean Up

Empty feedback indicates satisfaction; prioritize fixes where the user flagged concrete complaints, then `kill $VIEWER_PID 2>/dev/null`.
