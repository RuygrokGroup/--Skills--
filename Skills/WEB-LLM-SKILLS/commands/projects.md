---
name: projects
description: List known projects and their instinct statistics
command: true
---

# Projects Command

List project registry entries and per-project instinct/observation counts for continuous-learning-v2.

## Implementation

Preflight check for the continuous-learning CLI with graceful fallback:

```bash
INSTINCT_CLI="${CLAUDE_PLUGIN_ROOT}/skills/continuous-learning-v2/scripts/instinct-cli.py"
[ ! -f "$INSTINCT_CLI" ] && INSTINCT_CLI="$HOME/.claude/skills/continuous-learning-v2/scripts/instinct-cli.py"

if [ -f "$INSTINCT_CLI" ]; then
  python3 "$INSTINCT_CLI" projects "$@"
else
  echo "[Notice] The continuous-learning-v2 subsystem was pruned during intake to keep the skill collection lean and zero-overhead."
  echo "Project instinct isolation is disabled in this environment."
fi
```

## Usage

```bash
/projects
```

## What to Do

1. Read `~/.claude/homunculus/projects.json`
2. For each project, display:
   - Project name, id, root, remote
   - Personal and inherited instinct counts
   - Observation event count
   - Last seen timestamp
3. Also display global instinct totals
