---
name: 08-work--engineering-status-comms
description: "Internal communications: 3P team progress reports, incident updates, leadership memos, and company newsletters"
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Internal Communications Protocols

Draft concise, high-signal internal updates for engineering teams, incident channels, and leadership stakeholders.

## Core Mandates

1. **Executive Brevity (BLUF):** Lead with the bottom line and explicit ask/decision in the first 2 lines; keep leadership updates `< 300` words.
2. **Evidence Over Fluff:** Cite concrete metrics, PRs/tickets, dates, and owners; never pad with vague reassurance.
3. **Audience Calibration:** Match detail to audience (technical specifics for engineering syncs; impact, ETA, and decisions needed for execs).

---

## Standard Templates

### 1. 3P Weekly / Sprint Update
```markdown
**Team / Period:** [Area — YYYY-MM-DD]
**Headline:** [1-line outcome + current status: On Track | At Risk | Blocked]

- **Progress (Shipped):**
  - [Shipped item + measurable outcome/link]
- **Plans (Next):**
  - [Top 1–3 priorities + target dates]
- **Problems (Risks / Blockers):**
  - [Blocker, impact, owner, and explicit ask]
```

### 2. Incident Update / Post-Incident Blast
```markdown
**[SEV-X | Status: Investigating / Mitigated / Resolved] — [Service Name]**
- **Customer Impact:** [Who/what is affected, error rate, start time UTC]
- **Current Mitigation:** [Exact action taken + next update ETA]
- **Root Cause (Once Confirmed):** [Factual trigger + link to follow-up remediation issue]
```

### 3. Leadership Decision Memo
```markdown
- **Decision Needed:** [Exact choice + deadline]
- **Context:** [2–3 bullets max]
- **Options:** (A) [Recommended + pros/cons/cost] vs. (B) [Alternative + pros/cons]
- **Next Step on Approval:** [Immediate owner + milestone]
```
