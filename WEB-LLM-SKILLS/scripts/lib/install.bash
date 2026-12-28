# Shared by copy-agents.sh and link-claude.sh (Bash 3.2+).
# Prepare the root edit before changing any project files. Keep surrounding
# bytes, including trailing newlines, so removal reverses the installation.
prepare_instructions() {
  local dir=$1 name=$2 remove=$3
  local begin='<!-- WEB-LLM-SKILLS:begin -->' end='<!-- WEB-LLM-SKILLS:end -->'
  local joined='<!-- WEB-LLM-SKILLS:begin joined -->'
  local before='' after='' marker='' line='' nl=$'\n' eol state=before body
  instructions_path="$target_abs/$name"
  instructions_old=''
  if [[ -L "$dir" || -L "$instructions_path" || ( -e "$instructions_path" && ! -f "$instructions_path" ) ]]; then
    echo "Refusing a symlinked install directory or unsafe $name target." >&2
    return 1
  fi
  if [[ -f "$instructions_path" ]]; then
    instructions_old=$(cat "$instructions_path" && printf .)
    instructions_old=${instructions_old%.}
    # Bash strips NUL bytes in command substitutions. Never rewrite binary files.
    if [[ $(LC_ALL=C printf %s "$instructions_old" | wc -c) -ne $(wc -c < "$instructions_path") ]]; then
      echo "Refusing to rewrite binary $name." >&2
      return 1
    fi
    while IFS= read -r line || [[ -n $line ]]; do
      eol=$'\n'
      if [[ $line == *$'\r' ]]; then
        line=${line%$'\r'}
        eol=$'\r\n'
      fi
      if [[ $line == "$begin" || $line == "$joined" ]]; then
        if [[ $state != before ]]; then state=invalid; break; fi
        marker=$line
        nl=$eol
        state=inside
      elif [[ $line == "$end" ]]; then
        if [[ $state != inside ]]; then state=invalid; break; fi
        state=after
      elif [[ $line == *'<!-- WEB-LLM-SKILLS:'* ]]; then
        state=invalid
        break
      elif [[ $state == before ]]; then
        before+="$line$eol"
        nl=$eol
      elif [[ $state == after ]]; then
        after+="$line$eol"
      fi
    done < "$instructions_path"
    if [[ $state == invalid || $state == inside ]]; then
      echo "Conflicting or malformed WEB-LLM-SKILLS markers in $name. File preserved." >&2
      return 1
    fi
    if [[ $state == before ]]; then
      before=$instructions_old
    elif [[ $instructions_old != *$'\n' ]]; then
      after=${after%$'\n'}
    fi
  fi

  if [[ $remove == 1 ]]; then
    # Only the joined marker owns the newline added after an unterminated file.
    if [[ $marker == "$joined" && -z $after ]]; then before=${before%"$nl"}; fi
    instructions_new="$before$after"
    return
  fi
  if [[ -z $marker ]]; then
    marker=$begin
    if [[ -n $before && $before != *$'\n' ]]; then
      marker=$joined
      before+=$nl
    fi
  fi
  body=$(cat "$repo_root/templates/$name")
  if [[ -z $body ]]; then echo "Empty instruction template: $name" >&2; return 1; fi
  body=${body//$'\n'/"$nl"}
  instructions_new="$before$marker$nl$body$nl$end$nl$after"
}

apply_instructions() (
  local path=$instructions_path tmp
  if [[ $instructions_new == "$instructions_old" ]]; then
    echo "Root instructions unchanged: $path"
    return
  fi
  # Avoid overwriting changes made while the skills were being installed.
  if [[ -L $path || ( -e $path && ! -f $path ) ]] ||
     { [[ -f $path ]] && ! printf %s "$instructions_old" | cmp -s - "$path"; } ||
     [[ ! -e $path && -n $instructions_old ]]; then
    echo "Root instructions changed during installation. Preserved $path." >&2
    return 1
  fi
  if [[ -z $instructions_new ]]; then
    rm "$path"
  else
    tmp=$(mktemp "$path.XXXXXX")
    trap 'rm -f "$tmp"' EXIT
    if [[ -f $path ]]; then cp -p "$path" "$tmp"; else chmod 644 "$tmp"; fi
    printf %s "$instructions_new" > "$tmp"
    mv -f "$tmp" "$path"
  fi
  echo "Updated root instructions: $path"
)

# Operations are journaled in reverse order. Backups live on the target
# filesystem. A failed rollback retains them for manual recovery.
finish_install() {
  local rc=$? i path failed=0
  trap - EXIT HUP INT TERM
  set +e
  if [[ $rc != 0 ]]; then
    for ((i=count-1; i>=0; i--)); do
      path=${changed[i]}
      if [[ ${actions[i]} == mkdir ]]; then
        rmdir "$path" || failed=1
      elif [[ ${actions[i]} == backup ]]; then
        mv "$stage/old/$i" "$path" || failed=1
      else
        rm -f "$path" || failed=1
      fi
    done
  fi
  if [[ $failed == 0 ]]; then
    rm -rf "$stage"
  else
    echo "Rollback incomplete. Backups retained at $stage" >&2
  fi
  exit "$rc"
}

make_install_dir() {
  local directory=$1
  if [[ ! -d $directory ]]; then
    make_install_dir "${directory%/*}"
    mkdir "$directory"
    changed[count]=$directory actions[count]=mkdir
    count=$((count+1))
  fi
}

replace_resource() {
  local dest=$1 src=$2
  if [[ -L $dest || -e $dest ]]; then
    mv "$dest" "$stage/old/$count"
    changed[count]=$dest actions[count]=backup
    count=$((count+1))
  fi
  if [[ -n $src ]]; then
    make_install_dir "${dest%/*}"
    mv "$src" "$dest"
    changed[count]=$dest actions[count]=create
    count=$((count+1))
  fi
}

# Validate manifest entries and every ancestor before using a relative path.
check_resource() {
  local rel=$1 parent=$1 dest="$base/$1"
  local skill='^skills/[a-z0-9-]+/([A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+[.][A-Za-z0-9._-]+$'
  local script='^scripts/(lib/)?[a-z0-9-]+[.](sh|bash)$'
  if [[ $kind == link ]]; then skill='^skills/[a-z0-9-]+$'; fi
  # Accept the old managed hint solely so refresh and uninstall can retire it.
  local runtime='^[.]web-llm-skills-local/([.]gitignore|obscura|obscura-worker|standalone)$'
  local local_file=0
  if [[ $rel =~ $runtime || $rel == .web-llm-skills.obscura ]]; then local_file=1; fi
  if [[ ! $rel =~ $skill && ! $rel =~ $script && $local_file == 0 ]]; then
    echo "Invalid Web installation manifest entry: $rel" >&2
    return 1
  fi
  while [[ $parent == */* ]]; do
    parent=${parent%/*}
    if [[ -L "$base/$parent" || ( -e "$base/$parent" && ! -d "$base/$parent" ) ]]; then
      echo "Unsafe parent directory: $base/$parent" >&2
      return 1
    fi
  done
  if [[ ! -e $dest && ! -L $dest ]]; then return 0; fi
  if [[ $kind == copy && ${adopt:-0} == 1 && $local_file == 0 && -f $dest && ! -L $dest ]]; then
    return 0
  fi
  if [[ $owned == *$'\n'"$rel"$'\n'* ]]; then
    if [[ $kind == link && $local_file == 0 ]]; then
      if [[ -L $dest && $(readlink "$dest") == "$repo_root/$rel" ]]; then return 0; fi
    elif [[ -f $dest && ! -L $dest ]]; then
      return 0
    fi
  fi
  echo "Refusing to replace or remove an unowned or redirected resource: $dest" >&2
  return 1
}

# A link to a host binary still needs access to its target. Clone regular
# files on APFS when possible and fall back to a normal copy elsewhere.
copy_browser_binary() {
  if [[ $OSTYPE == darwin* ]] && cp -cL "$1" "$2" 2>/dev/null; then return 0; fi
  cp -L "$1" "$2"
}

stage_browser() {
  local selected=$1 dir=$2 worker
  worker="$(dirname "$selected")/obscura-worker"
  mkdir "$dir" || return 1
  printf '*\n' > "$dir/.gitignore" || return 1
  copy_browser_binary "$selected" "$dir/obscura" || return 1
  if [[ -f $worker && -x $worker ]]; then
    copy_browser_binary "$worker" "$dir/obscura-worker" || return 1
  else
    : > "$dir/standalone" || return 1
  fi
  bash "$here/resolve-obscura.sh" --check-copy "$dir" >/dev/null
}

install_collection() (
  local kind=$1 base="$target_abs/$2" name=$3 remove=$4
  local stage="$target_abs/.web-llm-skills.install" manifest="$base/.web-llm-skills.manifest"
  local count=0 changed=() actions=() rel dir src owned new selected
  local header="WEB-LLM-SKILLS v1 $kind"
  local bundle="${OBSCURA_BUNDLED_PATH:-${repo_root%/*}/--resources--/core-tools/obscura/obscura}"
  if [[ $target_abs == "$repo_root" || $target_abs == "$repo_root/"* || ! -d "$repo_root/skills" ]]; then
    echo "Refusing invalid source or target inside the collection." >&2
    exit 1
  fi
  if [[ ${adopt:-0} == 1 && ( $remove == 1 || -e $manifest || ! -f $base/skills/plan-execution/SKILL.md || ! -f $base/scripts/copy-agents.sh ) ]]; then
    echo "Use --adopt-legacy only to upgrade a pre-manifest Web skills copy." >&2
    exit 1
  fi
  prepare_instructions "$base" "$name" "$remove"
  if [[ -L $manifest || ( -e $manifest && ! -f $manifest ) ]]; then
    echo "Unsafe manifest: $manifest" >&2
    exit 1
  fi
  mkdir -m 700 "$stage" || { echo "Check for an unfinished installation at $stage" >&2; exit 1; }
  trap finish_install EXIT
  trap 'exit 1' HUP INT TERM
  mkdir "$stage/old" "$stage/new"
  : > "$stage/previous"
  if [[ -f $manifest ]]; then
    if [[ $(head -n 1 "$manifest") != "$header" ]]; then
      echo "Unrecognized installation manifest: $manifest" >&2
      exit 1
    fi
    tail -n +2 "$manifest" > "$stage/previous"
  fi
  owned=$'\n'$(cat "$stage/previous")$'\n'

  # Migrate only the previous installer's exact directory links. Never follow
  # them when enumerating, copying or removing resources in the project.
  for dir in skills scripts; do
    if [[ -L $base/$dir ]]; then
      if [[ -f $manifest || $(readlink "$base/$dir") != "$repo_root/$dir" || ( $remove == 1 && $kind == copy ) ]]; then
        echo "Refusing foreign directory link: $base/$dir" >&2
        exit 1
      fi
      replace_resource "$base/$dir" ""
    elif [[ -e $base/$dir && ! -d $base/$dir ]]; then
      echo "Expected directory: $base/$dir" >&2
      exit 1
    fi
  done

  : > "$stage/current"
  if [[ $remove == 0 ]]; then
    if [[ $kind == copy ]]; then
      cp -RPp "$repo_root/skills" "$repo_root/scripts" "$stage/new/"
      if [[ -n $(find "$stage/new" -type l -print -quit) ]]; then
        echo "Refusing linked source in standalone copy." >&2
        exit 1
      fi
    else
      mkdir -p "$stage/new/skills" "$stage/new/scripts/lib"
      for src in "$repo_root"/skills/* "$repo_root"/scripts/*.sh "$repo_root"/scripts/lib/*.bash; do
        ln -s "$src" "$stage/new/${src#"$repo_root/"}"
      done
    fi
    if selected=$(OBSCURA_BUNDLED_PATH="$bundle" bash "$here/resolve-obscura.sh"); then
      if stage_browser "$selected" "$stage/browser"; then
        mv "$stage/browser" "$stage/new/.web-llm-skills-local"
      else
        echo "Warning: could not prepare a project-local Obscura copy." >&2
      fi
    fi
    (cd "$stage/new" && find . -name .DS_Store -prune -o ! -type d -print | sed 's|^\./||') > "$stage/current"
  fi
  # A refresh without a usable source should leave the previous local copy intact.
  if [[ $remove == 0 && ! -d $stage/new/.web-llm-skills-local ]]; then
    sed -n '/^[.]web-llm-skills-local\//p' "$stage/previous" >> "$stage/current"
  fi
  new=$'\n'$(cat "$stage/current")$'\n'
  LC_ALL=C sort -u "$stage/previous" "$stage/current" > "$stage/all"
  while IFS= read -r rel; do
    check_resource "$rel"
  done < "$stage/all"

  while IFS= read -r rel; do
    src=''
    if [[ $new == *$'\n'"$rel"$'\n'* ]]; then src="$stage/new/$rel"; fi
    if [[ $src == "$stage/new/.web-llm-skills-local/"* && ! -d $stage/new/.web-llm-skills-local ]]; then continue; fi
    if [[ -n $src && -L $src && -L $base/$rel ]]; then continue; fi
    replace_resource "$base/$rel" "$src"
  done < "$stage/all"
  src=''
  if [[ $remove == 0 ]]; then
    src="$stage/manifest"
    { echo "$header"; LC_ALL=C sort "$stage/current"; } > "$src"
  fi
  replace_resource "$manifest" "$src"
  apply_instructions
  trap - EXIT HUP INT TERM
  # Remove stale empty parents only. Project files in these directories survive.
  while IFS= read -r rel; do
    if [[ $new == *$'\n'"$rel"$'\n'* ]]; then continue; fi
    while [[ $rel == */* ]]; do
      rel=${rel%/*}
      rmdir "$base/$rel" 2>/dev/null || break
    done
  done < "$stage/previous"
  if [[ $remove == 1 ]]; then rmdir "$base" 2>/dev/null || :; fi
  rm -rf "$stage"
  if [[ $remove == 0 && $kind == copy && -e "$base/skills.json" ]]; then
    echo "Legacy skills.json is no longer needed for Web skills. Preserved existing file."
  fi
  if [[ $remove == 1 ]]; then
    echo "Removed managed Web skills from $base."
  else
    echo "Installation complete: $base/skills and $base/scripts ($kind)."
  fi
)
