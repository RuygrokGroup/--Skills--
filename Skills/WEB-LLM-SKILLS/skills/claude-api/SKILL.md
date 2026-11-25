---
name: claude-api
description: "Claude API and Anthropic SDK: model IDs, adaptive thinking, streaming, eager input streaming, migration, and prompt audit"
metadata:
  invocation: proactive-model
---

# Claude API & Anthropic SDK Reference

Build production LLM applications using the official Anthropic SDK across TypeScript, Python, and cURL.

## Core Mandates
1. **Adaptive Thinking:** Default to `thinking: {type: "adaptive"}` on Claude 4.6+ models; never use deprecated `budget_tokens`.
2. **Streaming & Eager Input:** Default to streaming for long operations; enable `eager_input_streaming: true` on user-defined tools with client-side schema validation.
3. **Official SDKs:** Always use `@anthropic-ai/sdk` (TypeScript) or `anthropic` (Python). Never reach for unvalidated generic HTTP wrappers.
4. **Prompt & Migration Audits:** Audit dated instructions with `shared/prompt-audit.md` and execute breaking change migrations with `shared/model-migration.md`.

