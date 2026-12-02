#!/usr/bin/env bash
# Close one task of a plan execution in a single call: run the task's
# test command, keep its full output in the workspace, print the tail, and --
# only if the command succeeded -- append the completion line to the ledger.
#
# Usage: task-done.sh [-C DIR] PLAN_FILE TASK_NUMBER BASE -- TEST_COMMAND [ARGS...]
# Exit: the test command's exit status.
set -euo pipefail

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: task-done.sh [-C DIR] PLAN_FILE TASK_NUMBER BASE -- TEST_COMMAND [ARGS...]"
  exit 0
fi

if [ "${1:-}" = "-C" ]; then
  [ -d "${2:-}" ] || { echo "bad -C directory: ${2:-}" >&2; exit 2; }
  cd "$2"
  shift 2
fi

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: task-done.sh [-C DIR] PLAN_FILE TASK_NUMBER BASE -- TEST_COMMAND [ARGS...]"
  exit 0
fi

if [ $# -lt 5 ] || [ "$4" != "--" ]; then
  echo "usage: task-done.sh [-C DIR] PLAN_FILE TASK_NUMBER BASE -- TEST_COMMAND [ARGS...]" >&2
  exit 2
fi

plan=$1
n=$2
base=$3
shift 4
here=$(cd "$(dirname "$0")" && pwd)

repo=$("${BASH:-bash}" "$here/plan-repo.sh" --with-commit)
base_sha=$(git -C "$repo" rev-parse --verify --quiet "$base" 2>/dev/null) || { echo "bad BASE: $base" >&2; exit 2; }

dir=$("${BASH:-bash}" "$here/plan-workspace.sh" "$plan")
log="$dir/task-${n}-tests.log"
ledger="$dir/progress.md"

cmd=""
q="'"
rep="'\\''"
for a in "$@"; do
  case "$a" in
    ""|*[[:space:]\"\'\\\;\|\&\$\(\)\*\?\<\>\`\~]*)
      esc=${a//$q/$rep}
      cmd="$cmd '$esc'"
      ;;
    *)
      cmd="$cmd $a"
      ;;
  esac
done
cmd=${cmd# }

rc=0
"$@" > "$log" 2>&1 || rc=$?

tail -n 5 "$log"
if [ "$rc" -ne 0 ]; then
  echo "task-done.sh: test command exited $rc; Task $n NOT recorded (full output: $log)" >&2
  exit "$rc"
fi

head_sha=$(git -C "$repo" rev-parse --verify HEAD)
base7=$(git -C "$repo" rev-parse --short=7 "$base_sha")
head7=$(git -C "$repo" rev-parse --short=7 "$head_sha")
commits=$(git -C "$repo" rev-list --count "${base_sha}..${head_sha}")

wt_dirty=false
if ! git -C "$repo" diff --quiet "$head_sha" -- 2>/dev/null || ! git -C "$repo" diff --cached --quiet "$head_sha" -- 2>/dev/null || [ -n "$(git -C "$repo" ls-files --others --exclude-standard)" ]; then
  wt_dirty=true
fi

if [ "$commits" -gt 0 ] && [ "$wt_dirty" = false ]; then
  state_desc="commits ${base7}..${head7}"
elif [ "$commits" -gt 0 ] && [ "$wt_dirty" = true ]; then
  state_desc="commits ${base7}..${head7} + working tree"
elif [ "$wt_dirty" = true ]; then
  state_desc="working tree vs ${base7}"
else
  state_desc="no changes vs ${base7}"
fi

last=$(grep -v '^[[:space:]]*$' "$log" | tail -n 1) || last="(no output)"
[ -f "$ledger" ] || printf '# Plan ledger -- plan: %s\n' "$plan" > "$ledger"
line="Task $n: complete (${state_desc}, tests: $cmd -> $last)"
printf '%s\n' "$line" >> "$ledger"
echo "ledger: $line"
