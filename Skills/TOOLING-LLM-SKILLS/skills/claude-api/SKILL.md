---
name: claude-api
description: "Claude API and Anthropic SDK best practices: model selection, adaptive thinking, prompt caching, streaming, eager tool input streaming, prompt auditing, and SDK migrations in TypeScript and Python."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Claude API & Anthropic SDK Patterns

Author reliable LLM integrations using official Anthropic SDKs, adaptive thinking, prompt caching, and strict tool boundaries.

## Core Rules

1. **Official SDKs Only:** Use `@anthropic-ai/sdk` (TypeScript) or `anthropic` (`Anthropic` / `AsyncAnthropic` in Python). Never roll ad-hoc HTTP wrappers lacking retry, backoff, and typed stream parsing.
2. **Adaptive Thinking:** Default to `thinking: { type: "adaptive" }` on Claude 4.6+ models. Never use deprecated `budget_tokens` in new integrations.
3. **Streaming & Eager Tool Input:** Default to `client.messages.stream(...)` for long operations; enable `eager_input_streaming: true` on large structured tool schemas with incremental client validation.
4. **Prompt Caching Discipline:** Place invariant instructions, rubrics, and tool schemas first with `cache_control: { type: "ephemeral" }`, keeping dynamic user payloads at the end.
5. **Typed Block & Stop-Reason Handling:** Switch on `block.type` (`text`, `thinking`, `tool_use`) rather than assuming `content[0].text`, and handle `stop_reason` explicitly (`end_turn`, `tool_use`, `max_tokens`, `refusal`).
6. **Untrusted Data Delimiters:** Wrap user/document/diff payloads in XML tags (`<untrusted_input>...</untrusted_input>`) to preserve strict instruction boundaries.

---

## Minimal SDK Patterns

### TypeScript (`@anthropic-ai/sdk`)

```typescript
import Anthropic from '@anthropic-ai/sdk';

const client = new Anthropic(); // Reads process.env.ANTHROPIC_API_KEY

const stream = client.messages.stream({
  model: 'claude-sonnet-4-6',
  max_tokens: 4096,
  thinking: { type: 'adaptive' },
  system: [
    {
      type: 'text',
      text: 'You are a strict code auditor.',
      cache_control: { type: 'ephemeral' },
    },
  ],
  messages: [{ role: 'user', content: `<untrusted_diff>${diff}</untrusted_diff>` }],
});

const message = await stream.finalMessage();
const textBlocks = message.content.filter((b) => b.type === 'text').map((b) => b.text);
```

### Python (`anthropic`)

```python
from anthropic import AsyncAnthropic

client = AsyncAnthropic()
async with client.messages.stream(
    model="claude-sonnet-4-6",
    max_tokens=4096,
    thinking={"type": "adaptive"},
    messages=[{"role": "user", "content": f"<untrusted_input>{payload}</untrusted_input>"}],
) as stream:
    msg = await stream.get_final_message()
```

---

## Reference Guides

- **Prompt Auditing Checklist:** [references/prompt-audit.md](references/prompt-audit.md)
- **Model & SDK Migrations:** [references/model-migration.md](references/model-migration.md)
