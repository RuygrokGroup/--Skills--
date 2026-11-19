---
name: prune
description: Delete pending instincts older than 30 days that were never promoted
command: true
---

# Prune Pending Instincts

Remove expired pending instincts that were auto-generated but never reviewed or promoted.

## Implementation

Preflight check for the continuous-learning CLI with graceful fallback:

```bash
INSTINCT_CLI="${CLAUDE_PLUGIN_ROOT}/skills/continuous-learning-v2/scripts/instinct-cli.py"
[ ! -f "$INSTINCT_CLI" ] && INSTINCT_CLI="$HOME/.claude/skills/continuous-learning-v2/scripts/instinct-cli.py"

if [ -f "$INSTINCT_CLI" ]; then
  python3 "$INSTINCT_CLI" prune "$@"
else
  echo "[Notice] The continuous-learning-v2 subsystem was pruned during intake to keep the skill collection lean and zero-overhead."
  echo "Instinct pruning is disabled in this environment."
fi
```

## Usage

```
/prune                    # Delete instincts older than 30 days
/prune --max-age 60      # Custom age threshold (days)
/prune --dry-run         # Preview without deleting
```
