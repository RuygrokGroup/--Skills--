---
name: planning
description: Unified 70% confidence planning engine with deep internal interview-me questions, predictive answering, upfront gating for low-confidence uncertainties, feedback propagation, and execution mode recommendation.
metadata:
  version: "1.0.0"
---

# Unified 70% Confidence Planning Engine

## Overview

This skill defines the canonical planning engine across all harnesses and workflows. It replaces unstructured question-dumping and back-and-forth questionnaires with a disciplined, gated 70% confidence predictive protocol.

## Dual-Mode Operation

### 1. Planning Mode Flow
When operating in Planning Mode (creating implementation plans, PRDs, or architecture specs):

1. **Step 1 (Deep Internal Interview-Me Sequence):**
   The agent runs the full internal `interview-me` sequence across architecture, technical trade-offs, UX, data models, edge cases, and constraints. Identify every clarification question that could influence the plan.

2. **Step 2 (Predictive Answering & Confidence Scoring):**
   For every question, the agent evaluates codebase context and past patterns to predict the most likely answer, assigning an explicit confidence score (0–100%).
   - Never ask what the codebase already answers.
   - Never reopen decisions the repository or spec already settled.

3. **Step 3 (The 70% Confidence Gate):**
   - **$\ge$ 70% Confidence:** The agent auto-determines the answer and logs it under a dedicated plan section: `Clarifications & Presumed Decisions (Confidence >= 70%)`. Include question, presumed answer, confidence percentage, reasoning, and planning decision.
   - **< 70% Confidence:** The question is intrinsic. The agent **MUST pause and ask the user these specific questions upfront before drafting the plan**.

4. **Step 4 (Feedback Propagation Loop):**
   When the user provides answers, the agent re-evaluates all previously predicted answers to ensure consistency with the new user feedback. If any predicted answer drops below 70% confidence, the agent prompts for clarification. This loop continues until 100% of questions have an explicit user answer or a predicted answer with $\ge$ 70% confidence.

5. **Step 5 (Implementation Mode Recommendation):**
   The finalized plan must conclude with an evaluation of Complexity, Dependencies, File Overlap, and Parallelisation potential, recommending either:
   - **Build:** A single agent implements the plan sequentially.
   - **Build in Parallel (MultiTask):** Multiple agents implement independent workstreams concurrently.

### 2. Agent / Direct Execution Mode (Non-Planning)
When executing code, fixing bugs, or running tasks directly:
- The predictive answering model is **disabled**.
- Follow standard interactive `interview-me`: whenever ambiguity arises during implementation, directly ask the user for clarification one question at a time with an attached guess.

## Plan Document Structure

Every plan created using this engine must include:

### Header
```markdown
# [Feature Name] Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use subagent-driven-development (recommended) or executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** [One sentence describing what this builds]
**Architecture:** [2-3 sentences about approach]
**Tech Stack:** [Key technologies/libraries]
**Spec:** [Path to spec/PRD]

## Clarifications & Presumed Decisions (Confidence >= 70%)

### Q1. [Clarification Question]
- **Confidence:** [>= 70%, e.g., 85%]
- **Presumed Answer:** [Predicted response/working decision]
- **Reasoning:** [Brief justification based on codebase patterns or conventions]
- **Planning Decision:** [How this influences the implementation tasks]
```

### Final Section: Recommended Implementation Mode
```markdown
## Recommended Implementation Mode
- **Mode:** [Build (Single Agent Sequential) / Build in Parallel (MultiTask)]
- **Reasoning:** [Brief justification based on complexity, dependencies, file overlap, and parallelisation potential]
- **Implementation Approach:** [How the work should be structured and executed]
```

## Safety Guard
If missing information materially affects security, financial transactions, legal compliance, or irreversible/destructive operations, explicitly flag the decision as requiring verification before the affected action is executed. Do not treat assumed answers as authorization for destructive operations.
