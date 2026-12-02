---
name: 02-disc-solution-design-discovery
description: "Structured divergent/convergent brainstorming and idea refinement for creative and engineering work: sharpening raw prompts (HMW, SCAMPER, 12-month pre-mortem), Socratic design discovery, evaluating concrete approaches, and writing approved design docs before planning."
metadata:
  invocation: on-demand
---

# Solution Design Discovery

Find out what the user actually wants, stress-test raw ideas, evaluate concrete approaches, and lock an approved design document (`docs/specs/YYYY-MM-DD-<topic>-design.md`) before planning or implementation begins. *(Use `02-disc-intent-elicitation` for targeted requirements clarification + `### Task N:` planning, and `02-disc-specification-authoring` for formal capability maps and delta specs.)*

---

## First: What Do You Actually Know?

Before replying, ask yourself: what do I know about what the user wants, and why?

- **Everything that matters is in the request** (*"make the icon cornflower blue"*): quick, clear task -- execute it and report what changed.
- **Raw / vague concept needing sharpening:** Run the **Structured Divergence & Pre-Mortem** pass below first.
- **Non-trivial feature or system with open choices:** Run the Socratic discovery and written design flow below in order:
  1. Lay out viable approaches in a dedicated message and let the user pick one.
  2. Write the design doc (short or full).
  3. Get explicit user approval of that doc.
  4. Invoke `02-disc-intent-elicitation`.

*(Exceptions: an approved throwaway spike, or the user explicitly opting out of discovery questions.)*

---

## Look Before You Ask

In an existing project, or when given context (a spec, plan, handoff, or files), read the referenced files and connected code **before** your first message until you can explain how the relevant parts work today and what this change touches. Never ask what the repository or context already answers, or reopen settled decisions.

---

## Structured Divergence & Pre-Mortem (For Raw / Early-Stage Ideas)

When a prompt is raw, ambiguous, or untested (e.g., *"what if we built X?"*):

1. **HMW Reframing:** Restate the raw idea as `"How Might We help [target user] achieve [outcome] without [friction]?"`
2. **Sharpening Questions (3-5 max):** Target user/ICP, concrete success metric, hard constraints (time, budget, stack), and why current alternatives fail.
3. **Guided Divergence (5-8 Variants):** Explore distinct variations via:
   - **Inversion:** What if the user did zero manual configuration?
   - **Constraint Removal:** What if cost or latency were 10x lower?
   - **SCAMPER (Combine / Simplify / Eliminate):** Strip to the single highest-leverage wedge.
4. **Converge & 12-Month Pre-Mortem:**
   - Rank variants on **Feasibility x Impact**.
   - Run a **12-Month Pre-Mortem:** *"Imagine this shipped and failed completely 12 months from now -- list the top 3 reasons why."* Convert each reason into a testable assumption.
   - Recommend one MVP wedge (optionally saving a one-pager to `docs/ideas/<idea-name>.md` covering HMW, direction, top 3 fatal assumptions, MVP scope in/out, and next step: `02-disc-specification-authoring` or `02-disc-intent-elicitation`).

---

## Your First Message (Feature / Project Discovery)

Move the work forward with one of these:

- **They've already said what they want** (spec, plan, detailed request): in ~200 words, echo back what they want, who it's for, and why; add what you observed in the repo (constraints, conflicts, or simpler paths); end with one line inviting corrections. Ask one open question only if a crucial "why" or architectural choice remains open. If nothing is open and there is one sensible path, end with the short design and ask for approval.
- **They haven't:** ask one open question, in plain terms, about the biggest unsettled point--and explain what the answer changes about what gets built.

If the user did not explicitly request brainstorming, end with a light one-line opt-out (*"Or if you'd rather I just dive in, say so."*).

---

## The Conversation

Ask a question only when the answer changes what gets built and neither the request nor the repo answers it. Ask **one question at a time** in plain language without process jargon.

- **Get them describing first:** Ask open questions without steering menus until you know *why* they want it. Once you know why, sketch concrete named options with trade-offs and your recommendation.
- **How it gets made:** Match existing repo tools and stack. Make routine technical calls and state them in one line; surface trade-offs when the user asks about or owns the "how".
- **Ground to cover (territory, not a script):** what makes this distinct; why now and success criteria; goals, non-goals, and anti-goals; prior art; current state; details they care about.
- **Show, don't tell:** Use crisp terminal ASCII / Markdown sketches, tables, or flow diagrams whenever layout, sequence, or structure is easier to see than read. For live UI visual inspection after building or prototyping, use the environment's native browser / Chrome DevTools (CDP) tools.
- **Spike to feel things out:** Offer a small throwaway spike when empirical proof is cheaper than guessing. Spikes stay explicitly labeled throwaway; turning a spike into production work comes back through the design gate.

### Lay Out the Approaches
Once you understand what they want and before writing a design doc, present 2-3 viable architectural approaches in a dedicated message (dropping weak options), with concrete trade-offs and your recommended pick, and ask which way to proceed.

### Play It Back
Play back settled parts as you go (~200-300 words per chunk), clearly separating user requirements from your proposed defaults (with reasons), and ask what's wrong or missing. Include a concise ASCII/Markdown sketch whenever describing a screen, layout, or flow.

---

## Size the Work & Write the Design Doc

| Size | Design Doc |
|---|---|
| **Small change** | Short summary (2-3 lines per section), sent directly to the user for approval (skip builder check) |
| **Project** | Full written design covering intent/why, goals/non-goals/anti-goals, constraints, approaches considered, user decisions, and what's left to the builder |

**Where it goes:** In a software repo, save to `docs/specs/YYYY-MM-DD-<topic>-design.md`. Present the file for the user to review and commit manually (**never auto-commit**).

**Builder check (for a project):** Dispatch a fresh subagent with [references/builder-check-prompt.md](references/builder-check-prompt.md) (or review as a fresh builder yourself if no subagent tool exists). Resolve answered/minor items directly and bring only material "theirs" questions to the user in one concise message before finalizing.

<HARD-GATE>
Nothing gets built (no product code, scaffolding, installs, or implementation skills) until the user approves the design doc (short or full). Exceptions: user opted out of discovery, or approved a throwaway spike. After design approval, invoke `02-disc-intent-elicitation` and no other skill.
</HARD-GATE>

---

## Red Flags

| Thought | Reality |
|---|---|
| *"I'll offer a menu of what they might want."* | Options steer; ask them to describe intent first. |
| *"I'll fill in silent defaults."* | State every default out loud so the user can reject it. |
| *"They said 'sounds good' to the idea."* | Approval covers the written design doc, not an unwritten idea. |
| *"The spike works, I'll keep building on it."* | Keeping spike code is a new request--back through the gate. |
