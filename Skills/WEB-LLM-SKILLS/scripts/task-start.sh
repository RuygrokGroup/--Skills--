#!/usr/bin/env bash
# Begin one task of an inline plan execution in a single call: extract the
# task's brief (via extract-task-brief.sh, so inline and subagent workflows
# share one workspace) and record BASE, the baseline commit the task's
# working-tree diff (or commit range) is measured from. One tool call instead
# of two, because every call in an inline session is a turn that re-reads the
# whole context.
#
# Usage: task-start.sh PLAN_FILE TASK_NUMBER
# Prints:
#   brief: <path to the task's brief file>
#   base:  <full SHA of HEAD>
set -euo pipefail

if [ $# -ne 2 ]; then
  echo "usage: task-start.sh PLAN_FILE TASK_NUMBER" >&2
  exit 2
fi

plan=$1
n=$2
here=$(cd "$(dirname "$0")" && pwd)

# BASE comes from the same repository the brief is written into (plan-repo.sh
# also refuses one with no commit yet), not from the bare cwd.
repo=$("${BASH:-bash}" "$here/plan-repo.sh" --with-commit)
out=$("${BASH:-bash}" "$here/extract-task-brief.sh" "$plan" "$n")
brief=$(printf '%s\n' "$out" | sed -n 's/^wrote \(.*\): [0-9][0-9]* lines$/\1/p')
[ -n "$brief" ] || { echo "extract-task-brief.sh did not report a path: $out" >&2; exit 1; }
base=$(git -C "$repo" rev-parse --verify HEAD)

echo "brief: $brief"
echo "base: $base"
