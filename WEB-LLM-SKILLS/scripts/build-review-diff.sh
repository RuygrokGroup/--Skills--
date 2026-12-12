#!/usr/bin/env bash
# Generate a review package: commit list (if any), working-tree status, stat
# summary, and the net diff with extended context, written to a file the
# reviewer reads in one call. Diffs working-tree/staged changes (plus untracked
# files) against BASE under Zero Auto Git Mutation, and still supports committed
# ranges BASE..HEAD when commits exist.
#
# Usage: build-review-diff.sh [-C DIR] PLAN_FILE BASE HEAD [OUTFILE]
#   HEAD may be a git commit ref (typically HEAD) or WORKING.
# Default OUTFILE: <repo-root>/.agent-plans/<plan-basename>/review-<base7>..<head7|working>.diff
# (named uniquely so a re-review after fixes gets a distinct fresh file).
# The repository is the one plan-repo.sh names; -C DIR runs as if started in DIR,
# as in plan-workspace.sh.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: build-review-diff.sh [-C DIR] PLAN_FILE BASE HEAD [OUTFILE]"
  exit 0
fi

if [ "${1:-}" = "-C" ]; then
  [ -d "${2:-}" ] || { echo "bad -C directory: ${2:-}" >&2; exit 2; }
  cd "$2"
  shift 2
fi

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: build-review-diff.sh [-C DIR] PLAN_FILE BASE HEAD [OUTFILE]"
  exit 0
fi

if [ $# -lt 3 ] || [ $# -gt 4 ]; then
  echo "usage: build-review-diff.sh [-C DIR] PLAN_FILE BASE HEAD [OUTFILE]" >&2
  exit 2
fi

plan=$1
base=$2
head_arg=$3
[ -f "$plan" ] || { echo "no such plan file: $plan" >&2; exit 2; }

# Invoke via bash rather than direct exec: some extractors strip Unix exec bits.
repo=$("${BASH:-bash}" "$here/plan-repo.sh" --with-commit)

base_sha=$(git -C "$repo" rev-parse --verify --quiet "$base" 2>/dev/null) || { echo "bad BASE: $base" >&2; exit 2; }

force_working=false
if [ "$head_arg" = "WORKING" ]; then
  force_working=true
  head_ref="HEAD"
else
  head_ref="$head_arg"
fi

head_sha=$(git -C "$repo" rev-parse --verify --quiet "$head_ref" 2>/dev/null) || { echo "bad HEAD: $head_arg" >&2; exit 2; }
cur_head_sha=$(git -C "$repo" rev-parse --verify HEAD)

# Ancestor guard (exit 3): a wrong-branch HEAD yields an unrelated range.
git -C "$repo" merge-base --is-ancestor "$base_sha" "$head_sha" || { echo "HEAD is not a descendant of BASE: ${base}..${head_arg}" >&2; exit 3; }

commits=$(git -C "$repo" rev-list --count "${base_sha}..${head_sha}")
base7=$(git -C "$repo" rev-parse --short=7 "$base_sha")
head7=$(git -C "$repo" rev-parse --short=7 "$head_sha")

# Inspect working-tree/staged changes + untracked files when targeting HEAD or WORKING.
include_working=false
wt_dirty=false
has_untracked=false
if [ "$force_working" = true ] || [ "$head_sha" = "$cur_head_sha" ]; then
  if ! git -C "$repo" diff --quiet "$head_sha" -- 2>/dev/null || ! git -C "$repo" diff --cached --quiet "$head_sha" -- 2>/dev/null; then
    wt_dirty=true
  fi
  if [ -n "$(git -C "$repo" ls-files --others --exclude-standard)" ]; then
    has_untracked=true
  fi
  if [ "$force_working" = true ] || [ "$wt_dirty" = true ] || [ "$has_untracked" = true ] || [ "$commits" -eq 0 ]; then
    include_working=true
  fi
fi

# Empty-change guard (exit 3): fail only when BOTH commits and working-tree changes are empty.
if [ "$include_working" = false ]; then
  if [ "$commits" -eq 0 ]; then
    echo "empty commit range: ${base}..${head_arg}" >&2
    exit 3
  fi
else
  base_dirty=false
  if ! git -C "$repo" diff --quiet "$base_sha" -- 2>/dev/null || ! git -C "$repo" diff --cached --quiet "$base_sha" -- 2>/dev/null; then
    base_dirty=true
  fi
  if [ "$commits" -eq 0 ] && [ "$base_dirty" = false ] && [ "$has_untracked" = false ]; then
    echo "no commits or working-tree changes since BASE: ${base}..${head_arg}" >&2
    exit 3
  fi
fi

if [ $# -eq 4 ]; then
  out=$4
else
  dir=$("${BASH:-bash}" "$here/plan-workspace.sh" "$plan")
  if [ "$include_working" = true ]; then
    out="$dir/review-${base7}..working.diff"
    if [ -e "$out" ]; then
      n=2
      while [ -e "$dir/review-${base7}..working-${n}.diff" ]; do
        n=$((n + 1))
      done
      out="$dir/review-${base7}..working-${n}.diff"
    fi
  else
    out="$dir/review-${base7}..${head7}.diff"
  fi
fi

if [ "$include_working" = false ]; then
  {
    echo "# Review package: ${base}..${head_arg}"
    echo
    echo "## Commits"
    git -C "$repo" log --oneline "${base_sha}..${head_sha}"
    echo
    echo "## Files changed"
    git -C "$repo" diff --stat "${base_sha}..${head_sha}"
    echo
    echo "## Diff"
    git -C "$repo" diff -U10 "${base_sha}..${head_sha}"
  } > "$out"
  echo "wrote ${out}: ${commits} commit(s), $(wc -c < "$out" | tr -d ' ') bytes"
else
  {
    echo "# Review package: ${base}..working-tree"
    echo
    echo "## Commits"
    if [ "$commits" -gt 0 ]; then
      git -C "$repo" log --oneline "${base_sha}..${head_sha}"
    else
      echo "(0 commits -- reviewing working-tree/staged changes against ${base7})"
    fi
    echo
    echo "## Working tree status"
    git -C "$repo" status --short || true
    echo
    echo "## Files changed (tracked/staged vs ${base7})"
    git -C "$repo" diff --stat "$base_sha"
    staged_diff_needed=false
    if ! git -C "$repo" diff --quiet -- 2>/dev/null && ! git -C "$repo" diff --cached --quiet "$base_sha" -- 2>/dev/null; then
      staged_diff_needed=true
      echo
      echo "## Files changed (staged index vs ${base7} -- differs from working tree)"
      git -C "$repo" diff --cached --stat "$base_sha"
    fi
    if [ "$has_untracked" = true ]; then
      echo
      echo "## Untracked files"
      git -C "$repo" ls-files --others --exclude-standard
    fi
    echo
    echo "## Diff (tracked/staged vs ${base7})"
    git -C "$repo" diff -U10 "$base_sha"
    if [ "$staged_diff_needed" = true ]; then
      echo
      echo "## Diff (staged index vs ${base7} -- differs from working tree)"
      git -C "$repo" diff --cached -U10 "$base_sha"
    fi
    if [ "$has_untracked" = true ]; then
      echo
      echo "## Untracked file diffs"
      while IFS= read -r -d '' f; do
        if [ -L "$repo/$f" ] && [ -d "$repo/$f" ]; then
          echo "diff --git a/$f b/$f"
          echo "new file mode 120000"
          echo "--- /dev/null"
          echo "+++ b/$f"
          echo "@@ -0,0 +1 @@"
          printf '+%s\n' "$(readlink "$repo/$f")"
          continue
        elif [ -d "$repo/$f" ]; then
          echo "diff --git a/$f b/$f"
          echo "(untracked directory / nested repository -- skipped inline diff)"
          continue
        fi
        # git diff --no-index exits 1 whenever files differ; ignore that non-error exit.
        rc=0
        git -C "$repo" diff --no-index --no-ext-diff -U10 -- /dev/null "$f" || rc=$?
        if [ "$rc" -gt 1 ]; then
          exit "$rc"
        fi
      done < <(git -C "$repo" ls-files -z --others --exclude-standard)
    fi
  } > "$out"
  if [ "$wt_dirty" = false ] && [ "$has_untracked" = false ]; then
    echo "wrote ${out}: ${commits} commit(s) (working tree clean), $(wc -c < "$out" | tr -d ' ') bytes"
  else
    echo "wrote ${out}: ${commits} commit(s) + working tree changes, $(wc -c < "$out" | tr -d ' ') bytes"
  fi
fi
