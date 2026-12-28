#!/usr/bin/env bash
# Resolve and ensure the working-tree directory used for one plan's
# short-lived artifacts: task briefs, implementer reports, review packages,
# and the progress ledger. Print the plan directory's absolute path.
#
# One directory per plan (.agent-plans/<plan-basename>/) so a follow-up
# plan in the same working tree can never read or overwrite another plan's
# artifacts. A stale ledger misread as current progress makes controllers
# skip whole task sequences -- plan-scoping removes that failure structurally.
#
# Basename slugs collide when two plans share a filename (docs/alpha/plan.md
# vs docs/beta/plan.md), so each workspace records its owning plan's path in
# a plan-path marker (repo-relative in-repo, absolute outside). A workspace
# owned by a different plan is skipped and the slug disambiguated with the
# plan's parent-directory name, then a counter. A workspace with no marker
# predates the marker scheme and is adopted for the current plan so in-flight
# workspaces keep resolving -- which means the first collision on such a
# legacy workspace adopts instead of detecting; acceptable, marker-less
# workspaces age out as plans finish.
#
# The workspace lives in the working tree (not under .git/) because many
# harnesses treat .git/ as a protected path and deny agent writes there --
# which blocks an implementer subagent from writing its report file. A
# self-ignoring .gitignore at .agent-plans/ keeps every plan's workspace out
# of `git status` and out of accidental commits without modifying any tracked
# file.
#
# Single source of truth for the workspace location, so extract-task-brief.sh
# and build-review-diff.sh cannot drift to different directories.
#
# The repository is the current directory's (see plan-repo.sh). -C DIR runs as
# if started in DIR, the way git -C does: a caller working on another
# checkout or worktree needs no `cd DIR ;` prefix, a compound that harnesses
# cannot allowlist because DIR differs on every run.
#
# Usage: plan-workspace.sh [-C DIR] PLAN_FILE
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: plan-workspace.sh [-C DIR] PLAN_FILE"
  exit 0
fi

if [ "${1:-}" = "-C" ]; then
  [ -d "${2:-}" ] || { echo "bad -C directory: ${2:-}" >&2; exit 2; }
  cd "$2"
  shift 2
fi

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: plan-workspace.sh [-C DIR] PLAN_FILE"
  exit 0
fi

if [ $# -ne 1 ]; then
  echo "usage: plan-workspace.sh [-C DIR] PLAN_FILE" >&2
  exit 2
fi

plan=$1
[ -f "$plan" ] || { echo "no such plan file: $plan" >&2; exit 2; }

slug=$(basename "$plan" .md)
[ -n "$slug" ] && [ "$slug" != "." ] && [ "$slug" != ".." ] \
  || { echo "cannot derive a workspace name from: $plan" >&2; exit 2; }

# Physical path, spelled the way pwd -P spells the plan path below: on Git
# Bash, rev-parse prints C:/Users/... while pwd prints /c/Users/..., and the
# repo-relative marker check needs both in the same form. Two steps, so a
# failing plan-repo.sh stops the script instead of handing cd an empty path.
# Invoke via bash rather than direct exec: some extractors strip Unix exec
# bits when unpacking archives.
toplevel=$("${BASH:-bash}" "$here/plan-repo.sh")
root=$(CDPATH='' cd -- "$toplevel" && pwd -P)
base="$root/.agent-plans"

# Normalize the plan path (physical directory, so relative/absolute/../
# spellings of one plan compare equal) and express it as the marker value:
# repo-relative when the plan lives under the repo root, absolute otherwise.
plan_dir=$(CDPATH='' cd -- "$(dirname "$plan")" && pwd -P)
plan_abs="$plan_dir/$(basename "$plan")"
case "$plan_abs" in
  "$root"/*) plan_id=${plan_abs#"$root"/} ;;
  *)         plan_id=$plan_abs ;;
esac

# Only an existing, readable marker for another plan is a collision.
# Stop immediately on filesystem errors instead of retrying new names.
workspace_error() {
  echo "plan-workspace: $1" >&2
  exit 2
}
[[ ! -L $base ]] || workspace_error "refusing linked workspace $base"
mkdir -p "$base" || workspace_error "cannot create $base"
parent=$(basename "$plan_dir")
for ((n=0; n<100; n++)); do
  case $n in
    0) dir="$base/$slug" ;;
    1) dir="$base/$slug-$parent" ;;
    *) dir="$base/$slug-$parent-$n" ;;
  esac
  marker="$dir/plan-path"
  [[ ! -L $dir && ! -L $marker ]] || workspace_error "refusing linked workspace or marker in $dir"
  mkdir -p "$dir" || workspace_error "cannot create $dir"
  if [[ -e $marker ]]; then
    [[ -f $marker ]] || workspace_error "invalid marker $marker"
    owner=$(cat "$marker") || workspace_error "cannot read $marker"
    [[ $owner == "$plan_id" ]] || continue
  else
    printf '%s\n' "$plan_id" > "$marker" || workspace_error "cannot write $marker"
  fi
  break
done
((n < 100)) || workspace_error "too many workspace collisions for $slug"

# Create-only inside the target repository: a repo may commit its own
# .gitignore here (e.g. to version progress.md ledgers); overwriting it
# would revert that on every run.
[[ -e $base/.gitignore || -L $base/.gitignore ]] || printf '*\n' > "$base/.gitignore" || workspace_error "cannot write .gitignore"

# On Windows (Git Bash, MSYS2, Cygwin) print C:/Users/... rather than
# /c/Users/... or /tmp/...: the caller may be PowerShell or another native
# tool, which can't resolve MSYS paths, and bash accepts this form too.
# Only the printed path changes; the plan-path markers above keep pwd -P's
# spelling, so existing workspaces still match their plans.
CDPATH='' cd -- "$dir"
if command -v cygpath >/dev/null 2>&1; then cygpath -m "$PWD"; else pwd; fi
