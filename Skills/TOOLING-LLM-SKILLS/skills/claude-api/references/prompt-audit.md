# Prompt Audit Guide (Claude API)

Use this checklist when auditing existing prompts, system instructions, or tool schemas targeting Claude 4.x models.

## 1. Model IDs & Thinking Config
- Verify concrete, current model identifiers (never stale Claude 2/3 strings or deprecated aliases).
- Replace legacy `thinking: { type: "enabled", budget_tokens: N }` with `thinking: { type: "adaptive" }` on Claude 4.6+ models where supported.
- Remove workarounds targeting older model compliance bugs (e.g., redundant uppercase `CRITICAL MUST OBEY` wrappers when clear constraints suffice).

## 2. Untrusted Input Boundaries
- Separate trusted system instructions from untrusted user/repository content using explicit XML delimiters (`<user_input>`, `<document>`, `<diff>`).
- Never interpolate unsanitized user content directly into system prompts.

## 3. Tool Definitions & Strict Schemas
- Give every tool an unambiguous name, description, and strict JSON Schema (`additionalProperties: false` where appropriate).
- Enable `eager_input_streaming: true` for long structured tool arguments paired with incremental client validation.
- Fail closed on tool argument validation errors rather than coercing malformed fields silently.

## 4. Prompt Caching & Cost Efficiency
- Place static instructions, large schemas, and shared context prefixes at the top of the prompt with `cache_control: { type: "ephemeral" }` so cache hits reuse across turns.
- Keep dynamic per-request variables strictly at the bottom of the message list.
