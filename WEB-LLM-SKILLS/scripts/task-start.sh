#!/usr/bin/env bash
# Begin one task of a plan execution in a single call: extract the
# task's brief (via extract-task-brief.sh, so single-session and delegated
# workflows share one workspace) and record BASE, the baseline commit the task's
# working-tree diff (or commit range) is measured from.
#
# Usage: task-start.sh [-C DIR] PLAN_FILE TASK_NUMBER
# Prints:
#   brief: <path to the task's brief file>
#   base:  <full SHA of HEAD>
set -euo pipefail

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: task-start.sh [-C DIR] PLAN_FILE TASK_NUMBER"
  exit 0
fi

if [ "${1:-}" = "-C" ]; then
  [ -d "${2:-}" ] || { echo "bad -C directory: ${2:-}" >&2; exit 2; }
  cd "$2"
  shift 2
fi

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: task-start.sh [-C DIR] PLAN_FILE TASK_NUMBER"
  exit 0
fi

if [ $# -ne 2 ]; then
  echo "usage: task-start.sh [-C DIR] PLAN_FILE TASK_NUMBER" >&2
  exit 2
fi

plan=$1
n=$2
here=$(cd "$(dirname "$0")" && pwd)

repo=$("${BASH:-bash}" "$here/plan-repo.sh" --with-commit)
out=$("${BASH:-bash}" "$here/extract-task-brief.sh" "$plan" "$n")
brief=$(printf '%s\n' "$out" | sed -n 's/^wrote \(.*\): [0-9][0-9]* lines$/\1/p')
[ -n "$brief" ] || { echo "extract-task-brief.sh did not report a path: $out" >&2; exit 1; }
base=$(git -C "$repo" rev-parse --verify HEAD)

echo "brief: $brief"
echo "base: $base"
