#!/usr/bin/env bash
# copy-agents.sh -- Copy WEB-LLM-SKILLS directly into any target project under .agents/.
# Creates standalone local copies (no symlinks) for Antigravity and Codex, skipping .DS_Store,
# and generates a project-local .agents/skills.json manifest for reliable Antigravity discovery.
# Re-running cleanly refreshes .agents/skills, .agents/scripts, and .agents/skills.json.
#
# Usage:
#   bash scripts/copy-agents.sh [target-project-dir]
#   bash scripts/copy-agents.sh --uninstall [target-project-dir]
#   (defaults to the current working directory when omitted)
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
usage: copy-agents.sh [OPTIONS] [target-project-dir]

Arguments:
  target-project-dir  Target project directory (defaults to current directory '.')

Options:
  --uninstall  Remove copied .agents/skills, .agents/scripts, and .agents/skills.json cleanly
  -h, --help   Show this help message
EOF
}

uninstall_mode=0
target_dir=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --uninstall) uninstall_mode=1; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "copy-agents: unknown option: $1" >&2; usage; exit 2 ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "copy-agents: unexpected extra argument: $1" >&2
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
  echo "copy-agents: target directory does not exist: $target_dir" >&2
  exit 1
fi

here=$(cd "$(dirname "$0")" && pwd -P)
repo_root=$(cd "$here/.." && pwd -P)
skills_src="$repo_root/skills"
scripts_src="$repo_root/scripts"

target_abs=$(cd "$target_dir" && pwd -P)
if [[ "$target_abs" == "$repo_root" || "$target_abs" == "$repo_root/"* ]]; then
  echo "copy-agents: refusing to copy inside WEB-LLM-SKILLS repository: $target_abs" >&2
  exit 1
fi

if [[ ! -d "$skills_src" ]]; then
  echo "copy-agents: source skills/ directory not found at $skills_src" >&2
  exit 1
fi

agents_dir="$target_abs/.agents"
skills_dst="$agents_dir/skills"
scripts_dst="$agents_dir/scripts"
manifest_dst="$agents_dir/skills.json"

if [[ "$uninstall_mode" -eq 1 ]]; then
  if [[ -L "$skills_dst" ]]; then
    echo "copy-agents: refusing to remove symlink $skills_dst" >&2
    exit 1
  elif [[ -d "$skills_dst" ]]; then
    rm -rf "$skills_dst"
    echo "copy-agents: removed $skills_dst"
  elif [[ -e "$skills_dst" ]]; then
    echo "copy-agents: refusing to remove non-directory $skills_dst" >&2
    exit 1
  else
    echo "copy-agents: no directory found at $skills_dst"
  fi

  if [[ -L "$scripts_dst" ]]; then
    echo "copy-agents: refusing to remove symlink $scripts_dst" >&2
    exit 1
  elif [[ -d "$scripts_dst" ]]; then
    rm -rf "$scripts_dst"
    echo "copy-agents: removed $scripts_dst"
  elif [[ -e "$scripts_dst" ]]; then
    echo "copy-agents: refusing to remove non-directory $scripts_dst" >&2
    exit 1
  fi

  if [[ -L "$manifest_dst" ]]; then
    echo "copy-agents: refusing to remove symlink $manifest_dst" >&2
    exit 1
  elif [[ -f "$manifest_dst" ]]; then
    rm "$manifest_dst"
    echo "copy-agents: removed $manifest_dst"
  elif [[ -e "$manifest_dst" ]]; then
    echo "copy-agents: refusing to remove non-file $manifest_dst" >&2
    exit 1
  fi

  # Remove .agents/ only if completely empty
  if [[ -d "$agents_dir" ]] && [[ -z "$(ls -A "$agents_dir")" ]]; then
    rmdir "$agents_dir"
  fi
  exit 0
fi

mkdir -p "$agents_dir"

stage_root=""
cleanup() {
  if [[ -n "$stage_root" && -d "$stage_root" ]]; then
    rm -rf "$stage_root"
  fi
}
trap cleanup EXIT
stage_root=$(mktemp -d "$agents_dir/.copy-agents.XXXXXX")

copy_dir() {
  local src="$1"
  local dst="$2"
  local name="$3"
  local staged="$stage_root/$name"

  cp -RLp "$src" "$staged"
  find "$staged" -name '.DS_Store' -exec rm -f {} +

  if [[ -L "$dst" ]]; then
    rm "$dst"
  elif [[ -e "$dst" ]]; then
    rm -rf "$dst"
  fi

  mv "$staged" "$dst"
}

write_skills_manifest() {
  local skills_dir="$1"
  local manifest_dst="$2"
  local staged="$stage_root/skills.json"
  local entry name escaped first=1

  {
    printf '{\n'
    printf '  "entries": [\n'
    printf '    {\n'
    printf '      "path": ".agents/skills",\n'
    printf '      "include_only": ['
    while IFS= read -r name; do
      [[ -n "$name" ]] || continue
      escaped="${name//\\/\\\\}"
      escaped="${escaped//\"/\\\"}"
      if [[ "$first" -eq 1 ]]; then
        printf '\n        "%s"' "$escaped"
        first=0
      else
        printf ',\n        "%s"' "$escaped"
      fi
    done < <(
      for entry in "$skills_dir"/*; do
        if [[ -d "$entry" && -f "$entry/SKILL.md" ]]; then
          basename "$entry"
        fi
      done | LC_ALL=C sort
    )
    if [[ "$first" -eq 0 ]]; then
      printf '\n      ]\n'
    else
      printf ']\n'
    fi
    printf '    }\n'
    printf '  ]\n'
    printf '}\n'
  } > "$staged"

  if [[ -L "$manifest_dst" ]]; then
    rm "$manifest_dst"
  elif [[ -e "$manifest_dst" ]]; then
    rm -rf "$manifest_dst"
  fi

  mv "$staged" "$manifest_dst"
}

copy_dir "$skills_src" "$skills_dst" "skills"
echo "copy-agents: copied $skills_src -> $skills_dst"

if [[ ! -d "$scripts_src" ]]; then
  echo "copy-agents: warning: source scripts/ directory not found at $scripts_src" >&2
else
  copy_dir "$scripts_src" "$scripts_dst" "scripts"
  echo "copy-agents: copied $scripts_src -> $scripts_dst"
fi

write_skills_manifest "$skills_dst" "$manifest_dst"
echo "copy-agents: generated $manifest_dst"

# Prefer $PATH; fall back to the workspace-bundled binary under --resources--/core-tools/obscura.
bundled_obscura="${OBSCURA_BUNDLED_PATH:-$(cd "$repo_root/.." && pwd -P)/--resources--/core-tools/obscura/obscura}"
if obscura_path=$(command -v obscura 2>/dev/null); then
  echo "copy-agents: obscura detected at $obscura_path (Tier-1 headless browser ready)."
elif [[ -x "$bundled_obscura" ]]; then
  echo "copy-agents: obscura detected at $bundled_obscura (bundled core-tools fallback; Tier-1 ready)."
  echo "copy-agents: tip: keep that directory on \$PATH (e.g. ~/.zshrc) so shells and agents resolve 'obscura' without an absolute path."
else
  echo "copy-agents: note: optional Tier-1 browser 'obscura' not found on \$PATH or in --resources--/core-tools/obscura (skills fall back to Playwright/curl)."
  echo "copy-agents: install via prebuilt release (https://github.com/h4ckf0r0day/obscura/releases) or: cargo install --git https://github.com/h4ckf0r0day/obscura.git -p obscura-cli --bins"
fi
