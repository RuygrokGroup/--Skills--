---
name: investigate-first
description: Diagnose ambiguous bugs and failures before touching product code. Enforces evidence collection, hypothesis ranking by falsification value, and prohibits premature fixes.
metadata:
  origin: ECC / Caveman
---

# Investigate First Skill

The Investigate First skill prevents premature, speculative code modifications. When a bug, intermittent failure, or unexpected behavior has an ambiguous cause, the agent MUST establish a verifiable mechanism with supporting evidence before altering any production code.

## When to Activate

Trigger this skill whenever:
- A bug report describes symptoms without a known cause
- A test fails intermittently (flaky test) or under specific environment conditions
- Investigating performance regressions, memory leaks, or latency spikes
- Faced with cryptic error messages, crashes, or unhandled promise rejections
- Multiple plausible failure points exist in a complex multi-service architecture

## Negative Triggers (When NOT to Use)

- The root cause is already proven and known (use `surgical-patch`)
- Routine feature implementation from clear specifications (use `lean-build` or `tdd-workflow`)
- Syntactic or typo fixes where the issue is self-evident

---

## Core Invariants

1. **Diagnosis Does Not Authorize Fix:** Identifying the cause concludes the investigation phase. Do not begin modifying product files until the cause is proven and the task authorizes implementation.
2. **Symptom ≠ Cause:** Always distinguish between the observable symptom (e.g., "500 Internal Server Error in UI") and the root mechanism (e.g., "uncaught null dereference in JSON parser").
3. **Rank by Falsification Value:** When multiple hypotheses exist, rank them by how quickly and decisively they can be proven false using read-only checks, logs, or reproduction scripts.
4. **Read-Only Investigation:** Use read-only inspection tools (reading logs, reviewing code paths, querying database state, running reproduction scripts) rather than speculative "trial-and-error" edits.

---

## Step-by-Step Investigation Protocol

### Step 1: Capture & Segregate the Symptom
- Record the exact failure signature: error text, status code, stack trace, and environmental inputs.
- Document what is expected vs. what was observed.

### Step 2: Trace Boundaries & Data Flow
- Trace data entering the system through each layer (HTTP handler $\rightarrow$ controller $\rightarrow$ service $\rightarrow$ database/cache $\rightarrow$ external API).
- Identify which layer first deviates from its contract or invariant.

### Step 3: Formulate & Falsify Hypotheses
List plausible mechanisms and rank them:
1. **Hypothesis A:** Mechanism, expected indicator, fastest test to confirm/falsify.
2. **Hypothesis B:** Mechanism, expected indicator, fastest test to confirm/falsify.

Execute the fastest falsification check first. If a hypothesis is disproven, discard it immediately.

### Step 4: Prove the Winning Mechanism
- Construct a minimal reproduction case or cite definitive code logic/log evidence that accounts for 100% of the observed symptoms.
- Pinpoint the exact file, function, and line where the defect originates.

### Step 5: Deliver Investigation Report & Stop
Stop before making speculative changes. Deliver a structured diagnostic summary:
- **Root Cause Mechanism:** Exactly how and why the failure occurs.
- **Supporting Evidence:** Line citations, stack traces, or reproduction proof.
- **Recommended Remedy:** The exact surgical patch required.

---

## Investigation Report Template

```markdown
### Investigation Report: [Issue Title]
- **Symptom:** [What the user or test observed]
- **Root Cause Mechanism:** [The exact invariant failure and trigger condition]
- **Evidence:**
  - File: `src/path/to/file.ts` (Lines L42-L55)
  - Proof: [Stack trace / log line / reproduction output]
- **Falsified Hypotheses:** [What was checked and ruled out]
- **Proposed Fix (Surgical Patch):** [Description of minimal fix to apply next]
```
