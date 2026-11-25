---
name: claude-api
description: "Claude API and Anthropic SDK best practices: model selection, adaptive thinking, prompt caching, streaming, eager tool input streaming, prompt auditing, and SDK migrations in TypeScript and Python."
metadata:
  invocation: proactive-model
---

# Claude API & Anthropic SDK Patterns

Author reliable LLM integrations using official Anthropic SDKs, adaptive thinking, prompt caching, and strict tool boundaries.

## Core Rules

1. **Official SDKs Only:** Use `@anthropic-ai/sdk` (TypeScript) or `anthropic` (`Anthropic` / `AsyncAnthropic` in Python). Never reach for unvalidated ad-hoc HTTP wrappers without retry, rate-limit backoff, and typed stream parsing.
2. **Adaptive Thinking:** Default to `thinking: { type: "adaptive" }` on Claude 4.6+ models. Never ship deprecated `budget_tokens` workarounds in new integrations.
3. **Streaming & Eager Tool Input:** Default to `client.messages.stream(...)` for long operations; enable `eager_input_streaming: true` on large structured tool definitions with schema validation on final parameters.
4. **Prompt Caching Discipline:** Keep invariant system prompts, rubrics, and tool definitions at the prefix with `cache_control: { type: "ephemeral" }`, placing variable user inputs after the breakpoint.
5. **Typed Block & Stop-Reason Handling:** Dispatch across `message.content` block types (`text`, `thinking`, `tool_use`) rather than assuming `message.content[0].text`, and inspect `stop_reason` explicitly (`end_turn`, `tool_use`, `max_tokens`, `refusal`).
6. **Untrusted Data Delimiters:** Wrap external documents, diffs, and user text in explicit tags (e.g., `<untrusted_input>...</untrusted_input>`) so model instructions never mix with user data.

## Reference Guides

- **Prompt Auditing Checklist:** [references/prompt-audit.md](references/prompt-audit.md)
- **Model & SDK Migrations:** [references/model-migration.md](references/model-migration.md)
