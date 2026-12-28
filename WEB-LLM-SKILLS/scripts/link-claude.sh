#!/usr/bin/env bash
# link-claude.sh -- Link WEB-LLM-SKILLS dynamically into any target project under .claude/.
# Creates live symbolic links so edits in WEB-LLM-SKILLS propagate across projects with zero drift.
#
# Usage:
#   bash scripts/link-claude.sh [target-project-dir]
#   bash scripts/link-claude.sh --unlink [target-project-dir]
#   (defaults to the current working directory when omitted)
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
usage: link-claude.sh [OPTIONS] [target-project-dir]

Installs project-root CLAUDE.md guidance and checks Obscura (optional).

Arguments:
  target-project-dir  Target project directory (defaults to current directory '.')

Options:
  --unlink    Remove managed links and the managed CLAUDE.md section
  -h, --help  Show this help message
EOF
}

unlink_mode=0
target_dir=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --unlink) unlink_mode=1; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "link-claude: unknown option: $1" >&2; usage; exit 2 ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "link-claude: unexpected extra argument: $1" >&2
        usage
        exit 2
      fi
      target_dir="$1"
      shift
      ;;
  esac
done

if [[ -z "$target_dir" ]]; then
  target_dir="."
fi

if [[ ! -d "$target_dir" ]]; then
  echo "link-claude: target directory does not exist: $target_dir" >&2
  exit 1
fi

here=$(cd "$(dirname "$0")" && pwd -P)
repo_root=$(cd "$here/.." && pwd -P)
target_abs=$(cd "$target_dir" && pwd -P)
source "$here/lib/install.bash"
install_collection link .claude CLAUDE.md "$unlink_mode"
