# Claude Model & SDK Migration Guide

Use this reference when upgrading applications from legacy Anthropic SDK versions or migrating across Claude model generations.

## 1. Official SDK Usage
- **TypeScript / Node.js:** Install `@anthropic-ai/sdk` and instantiate `new Anthropic()` reading `ANTHROPIC_API_KEY` from environment variables.
- **Python:** Install `anthropic` and use `Anthropic()` / `AsyncAnthropic()` rather than hand-rolled HTTP `requests`/`fetch` wrappers lacking retry/backoff and streaming helpers.

## 2. Thinking & Reasoning Migration
- **Legacy (`Claude 3.7 / early 4.x`):**
  ```json
  { "thinking": { "type": "enabled", "budget_tokens": 4096 } }
  ```
- **Current (`Claude 4.6+`):**
  ```json
  { "thinking": { "type": "adaptive" } }
  ```
- Remove manual temperature overrides incompatible with extended/adaptive thinking unless explicitly documented by the target model release notes.

## 3. Breaking Response & Streaming Handling
- Iterate message content blocks explicitly by `block.type` (`"text"`, `"thinking"`, `"tool_use"`) instead of assuming `content[0].text`.
- Always check `stop_reason` (`"end_turn"`, `"tool_use"`, `"max_tokens"`, `"refusal"`) cleanly before returning output.
- Default to streaming (`client.messages.stream(...)`) for long-running code generation, tool use, or large output payloads to prevent HTTP gateway timeouts.
