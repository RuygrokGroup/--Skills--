#!/usr/bin/env bash
# Warn the agent when the local branch is behind its remote upstream.
# Used by sessionStart and beforeSubmitPrompt hooks.
#
# Fail-open: any error returns empty/allow JSON so work is never blocked by this check.

set -u

# Consume hook stdin (JSON). We don't need fields for this check.
cat >/dev/null

ok_empty() {
  echo '{}'
  exit 0
}

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || ok_empty
cd "$ROOT" || ok_empty

# Refresh remote-tracking refs. Quiet + short timeout so offline work still works.
GIT_TERMINAL_PROMPT=0 git -c http.lowSpeedLimit=1000 -c http.lowSpeedTime=5 \
  fetch --quiet --no-tags 2>/dev/null || true

# No upstream configured (common for new local branches) → nothing to compare.
if ! git rev-parse --abbrev-ref '@{upstream}' >/dev/null 2>&1; then
  ok_empty
fi

BEHIND="$(git rev-list --count 'HEAD..@{upstream}' 2>/dev/null || echo 0)"
AHEAD="$(git rev-list --count '@{upstream}..HEAD' 2>/dev/null || echo 0)"
BRANCH="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown)"
UPSTREAM="$(git rev-parse --abbrev-ref '@{upstream}' 2>/dev/null || echo unknown)"

BEHIND=$((BEHIND + 0))
AHEAD=$((AHEAD + 0))

if [[ "$BEHIND" -le 0 ]]; then
  ok_empty
fi

# sessionStart uses additional_context.
# beforeSubmitPrompt: continue=true keeps chat usable; additional_context reaches the agent.
# To hard-block instead, set continue=False and add user_message.
BEHIND="$BEHIND" AHEAD="$AHEAD" BRANCH="$BRANCH" UPSTREAM="$UPSTREAM" python3 - <<'PY'
import json, os

behind = os.environ["BEHIND"]
ahead = os.environ["AHEAD"]
branch = os.environ["BRANCH"]
upstream = os.environ["UPSTREAM"]

msg = (
    f"GIT FRESHNESS WARNING: Local branch '{branch}' is {behind} commit(s) behind "
    f"'{upstream}' (ahead: {ahead}). The working tree is NOT the latest version. "
    "Before making edits, stop and tell the user to pull/rebase "
    "(e.g. git pull --rebase) and re-apply changes only after they are up to date. "
    "Do not silently proceed with file edits on a stale branch unless the user "
    "explicitly overrides this warning."
)

print(json.dumps({
    "continue": True,
    "additional_context": msg,
}))
PY

exit 0
