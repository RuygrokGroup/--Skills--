---
name: promote
description: Promote project-scoped instincts to global scope
command: true
---

# Promote Command

Promote instincts from project scope to global scope in continuous-learning-v2.

## Implementation

Preflight check for the continuous-learning CLI with graceful fallback:

```bash
INSTINCT_CLI="${CLAUDE_PLUGIN_ROOT}/skills/continuous-learning-v2/scripts/instinct-cli.py"
[ ! -f "$INSTINCT_CLI" ] && INSTINCT_CLI="$HOME/.claude/skills/continuous-learning-v2/scripts/instinct-cli.py"

if [ -f "$INSTINCT_CLI" ]; then
  python3 "$INSTINCT_CLI" promote "$@"
else
  echo "[Notice] The continuous-learning-v2 subsystem was pruned during intake to keep the skill collection lean and zero-overhead."
  echo "Instinct promotion is disabled in this environment."
fi
```

## Usage

```bash
/promote                      # Auto-detect promotion candidates
/promote --dry-run            # Preview auto-promotion candidates
/promote --force              # Promote all qualified candidates without prompt
/promote grep-before-edit     # Promote one specific instinct from current project
```

## What to Do

1. Detect current project
2. If `instinct-id` is provided, promote only that instinct (if present in current project)
3. Otherwise, find cross-project candidates that:
   - Appear in at least 2 projects
   - Meet confidence threshold
4. Write promoted instincts to `~/.claude/homunculus/instincts/personal/` with `scope: global`
