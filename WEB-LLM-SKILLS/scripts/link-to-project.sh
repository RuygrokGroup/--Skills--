#!/usr/bin/env bash
# link-to-project.sh — Link WEB-LLM-SKILLS dynamically into any target project under .agents/skills.
# Creates a live symbolic link so edits in WEB-LLM-SKILLS propagate across projects with zero drift.
#
# Usage:
#   bash scripts/link-to-project.sh [--force] [--no-agents-md] <target-project-dir>
#   bash scripts/link-to-project.sh --unlink <target-project-dir>
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
usage: link-to-project.sh [OPTIONS] <target-project-dir>

Options:
  --unlink        Remove the .agents/skills symlink (and untouched pointer) cleanly
  --force         Overwrite an existing .agents/AGENTS.md file if present
  --no-agents-md  Only link .agents/skills; do not create .agents/AGENTS.md
  -h, --help      Show this help message
EOF
}

unlink_mode=0
force_mode=0
copy_agents_md=1
target_dir=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --unlink) unlink_mode=1; shift ;;
    --force) force_mode=1; shift ;;
    --no-agents-md) copy_agents_md=0; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "link-to-project: unknown option: $1" >&2; usage; exit 2 ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "link-to-project: unexpected extra argument: $1" >&2
        usage
        exit 2
      fi
      target_dir="$1"
      shift
      ;;
  esac
done

if [[ -z "$target_dir" ]]; then
  echo "link-to-project: missing <target-project-dir>" >&2
  usage
  exit 2
fi

if [[ ! -d "$target_dir" ]]; then
  echo "link-to-project: target directory does not exist: $target_dir" >&2
  exit 1
fi

here=$(cd "$(dirname "$0")" && pwd)
repo_root=$(cd "$here/.." && pwd)
skills_src="$repo_root/skills"
scripts_src="$repo_root/scripts"
template_agents_md="$repo_root/templates/.agents/AGENTS.md"

if [[ ! -d "$skills_src" ]]; then
  echo "link-to-project: source skills/ directory not found at $skills_src" >&2
  exit 1
fi

target_abs=$(cd "$target_dir" && pwd)
agents_dir="$target_abs/.agents"
skills_link="$agents_dir/skills"
scripts_link="$agents_dir/scripts"
agents_md="$agents_dir/AGENTS.md"

if [[ "$unlink_mode" -eq 1 ]]; then
  if [[ -L "$skills_link" ]]; then
    rm "$skills_link"
    echo "link-to-project: removed symlink $skills_link"
  elif [[ -e "$skills_link" ]]; then
    echo "link-to-project: refusing to remove non-symlink $skills_link" >&2
    exit 1
  else
    echo "link-to-project: no symlink found at $skills_link"
  fi

  if [[ -L "$scripts_link" ]]; then
    rm "$scripts_link"
    echo "link-to-project: removed symlink $scripts_link"
  elif [[ -e "$scripts_link" ]]; then
    echo "link-to-project: refusing to remove non-symlink $scripts_link" >&2
    exit 1
  fi

  if [[ -f "$agents_md" ]] && grep -q "^# WEB-LLM-SKILLS Agent Pointer$" "$agents_md" 2>/dev/null; then
    rm "$agents_md"
    echo "link-to-project: removed generated pointer $agents_md"
  fi

  # Remove .agents/ only if completely empty
  if [[ -d "$agents_dir" ]] && [[ -z "$(ls -A "$agents_dir")" ]]; then
    rmdir "$agents_dir"
  fi
  exit 0
fi

mkdir -p "$agents_dir"

if [[ -L "$skills_link" ]]; then
  rm "$skills_link"
elif [[ -e "$skills_link" ]]; then
  echo "link-to-project: error: $skills_link exists and is not a symlink; refusing to overwrite." >&2
  exit 1
fi

ln -s "$skills_src" "$skills_link"
echo "link-to-project: linked $skills_link -> $skills_src"

if [[ ! -d "$scripts_src" ]]; then
  echo "link-to-project: warning: source scripts/ directory not found at $scripts_src" >&2
else
  if [[ -L "$scripts_link" ]]; then
    rm "$scripts_link"
  elif [[ -e "$scripts_link" ]]; then
    echo "link-to-project: error: $scripts_link exists and is not a symlink; refusing to overwrite." >&2
    exit 1
  fi
  ln -s "$scripts_src" "$scripts_link"
  echo "link-to-project: linked $scripts_link -> $scripts_src"
fi

if [[ "$copy_agents_md" -eq 1 ]]; then
  if [[ ! -f "$template_agents_md" ]]; then
    echo "link-to-project: warning: template not found at $template_agents_md" >&2
  elif [[ ! -e "$agents_md" ]] || [[ "$force_mode" -eq 1 ]]; then
    cp "$template_agents_md" "$agents_md"
    echo "link-to-project: wrote $agents_md"
  else
    echo "link-to-project: kept existing $agents_md (pass --force to overwrite)"
  fi
fi
