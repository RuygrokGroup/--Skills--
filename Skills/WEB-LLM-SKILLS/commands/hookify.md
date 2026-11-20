---
description: Unified hook management to inspect, create, and configure behavioral triggers and guardrails
argument-hint: "[list | configure | help | <description of behavior to prevent>]"
---

# Hookify Command

Create, inspect, and configure hook rules to prevent unwanted LLM behaviors or enforce repository invariants.

## Usage

```text
/hookify [description of behavior to prevent]
/hookify list
/hookify configure <rule-name>
/hookify help
```

## Subcommands & Actions

### 1. Create a New Guard Hook (`/hookify <description>`)
Parse the user's description of the unwanted behavior or invariant.
1. Determine the appropriate trigger event (`pre-tool`, `post-tool`, `bash`, `file`, `stop`, `prompt`).
2. Draft a regex matcher pattern and action (`block` or `warn`).
3. Create the rule file at `.claude/hookify.{name}.local.md`:

```yaml
---
name: rule-name
enabled: true
event: bash|file|stop|prompt|all
action: block|warn
pattern: "regex pattern"
---
Message displayed when the guardrail triggers.
```

### 2. List Active Hooks (`/hookify list`)
Inspect active rules in `hooks/hooks.json` and `.claude/hookify.*.local.md`, summarizing name, event trigger, action, and active state.

### 3. Configure a Rule (`/hookify configure <rule-name>`)
Enable, disable, or adjust regex patterns for an existing hook rule.

### 4. Help & Syntax (`/hookify help`)
Display configuration reference, supported event triggers, and exit codes.
