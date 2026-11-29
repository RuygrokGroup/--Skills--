---
name: 01-gov--agent-harness-audit
description: "Audit and optimize AI agent harness configurations (skills, context efficiency, verification gates, security guardrails, and model complexity tiering) across Cursor, Claude Code, and Antigravity."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Agent Harness Audit & Model Routing

Inspect any repository's AI setup (skills, rules, MCP configs, verification workflows) and compute a concrete improvement scorecard without breaking cross-tool portability.

---

## 1. Seven-Axis Deterministic Audit Rubric (`0–10` per applicable axis)

Inspect actual workspace files rather than guessing scores:

1. **Tool & Skill Coverage:** Relevant project workflows documented clearly without redundant overlapping triggers.
2. **Context Efficiency:** Lean entrypoint prompts (`SKILL.md`), progressive disclosure (`references/`), zero bloated static instructions or stray mirror directories.
3. **Quality Gates:** Explicit lint, typecheck, build, and test verification loops before completion (`04-eng--pre-completion-verification`, `04-eng--universal-engineering-standards`).
4. **Session & Memory Continuity:** Clear plans/handoffs (`03-plan--implementation-planning`, `07-ops--session-state-handoff`) preserving failure history across restarts.
5. **Evaluation & Regression Guards:** Reproducible checks, edge-case testing, and factual evidence contracts.
6. **Security Guardrails:** Zero hardcoded secrets, untrusted-input boundaries, audited MCP permissions (`05-back--application-security-audit`).
7. **Cost & Model Routing Efficiency:** Appropriate model tiers matched to task complexity (see Matrix below).

*(Add deployment-target checks when `wrangler.toml`, `vercel.json`, `netlify.toml`, or `fly.toml` exist.)*

---

## 2. Model Tier Routing Heuristic

Recommend the most cost-effective reasoning tier without losing correctness:

| Tier | Capacity Class | Best Fit |
| :--- | :--- | :--- |
| **Fast / Lightweight** | Small / fast / flash tier | Deterministic mechanical edits, formatting, simple boilerplate, read-only lookups |
| **Standard Coding** | Mid / balanced tier | Feature implementation, bounded refactors, unit tests, standard PR prep |
| **Deep Reasoning** | Frontier / high-thinking tier | System architecture, ambiguous root-cause debugging, security audits, complex reviews |

State: `Recommended Tier` + `Confidence` + `Why` + `Fallback escalation trigger` if first attempt stalls.

---

## 3. Safe Optimization Workflow

1. Audit repo configs and emit concrete baseline findings (`Score / Max`, failing checks with `file:line`, Top 3 high-leverage fixes).
2. Propose **minimal, reversible** config improvements (never introduce brittle shell quoting or platform-locked daemons).
3. Keep compatibility intact across Cursor IDE, Claude Code, and Google Antigravity.
4. Apply approved fixes, verify with read-only checks, and report before/after deltas.
