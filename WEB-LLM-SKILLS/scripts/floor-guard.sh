#!/usr/bin/env bash
# floor-guard.sh -- diff-scoped enforcement of the CONSTRAINTS.md quality floor.
# Pure Bash + git + awk (zero Node.js).
# Usage: floor-guard.sh [-C DIR] [--base <ref>]   (default auto-detects: origin/main, main, master, origin/master)
# Exit codes: 0 clean; 1 floor violation(s); 2 guard could not run.
set -euo pipefail

target_dir=""
base=""
explicit_base=false
while [ $# -gt 0 ]; do
  case "$1" in
    -C)
      [ $# -ge 2 ] || { echo "floor-guard: -C requires a directory" >&2; exit 2; }
      target_dir=$2
      shift 2
      ;;
    --base)
      [ $# -ge 2 ] || { echo "floor-guard: --base requires a ref" >&2; exit 2; }
      base=$2
      explicit_base=true
      shift 2
      ;;
    --base=*)
      base=${1#--base=}
      [ -n "$base" ] || { echo "floor-guard: --base requires a ref" >&2; exit 2; }
      explicit_base=true
      shift
      ;;
    -h|--help)
      echo "usage: floor-guard.sh [-C DIR] [--base <ref>]"
      exit 0
      ;;
    *)
      echo "floor-guard: unknown argument: $1" >&2
      exit 2
      ;;
  esac
done

bail() {
  echo "floor-guard: $1" >&2
  exit 2
}

if [ -n "$target_dir" ]; then
  cd "$target_dir" 2>/dev/null || bail "cannot cd to $target_dir"
fi

top=$(git rev-parse --show-toplevel 2>/dev/null) || top=""
[ -n "$top" ] || bail "not inside a git work tree"
cd "$top"

merge_base=""
if [ "$explicit_base" = true ]; then
  merge_base=$(git merge-base "$base" HEAD 2>/dev/null) || merge_base=""
  [ -n "$merge_base" ] || bail "no merge base against $base"
else
  for candidate in origin/main main master origin/master; do
    if merge_base=$(git merge-base "$candidate" HEAD 2>/dev/null) && [ -n "$merge_base" ]; then
      base=$candidate
      break
    fi
  done
  [ -n "$merge_base" ] || bail "no merge base against origin/main, main, master, or origin/master (pass --base <ref>)"
fi

diff_file=$(mktemp)
cleanup() {
  rm -f "$diff_file"
}
trap cleanup EXIT

if ! git -c core.quotePath=false diff --unified=0 "$merge_base" -- > "$diff_file"; then
  bail "could not diff against $merge_base"
fi

while IFS= read -r -d '' f; do
  [ -n "$f" ] || continue
  if [ -d "$f" ] && [ ! -L "$f" ]; then
    continue
  fi
  rc=0
  git -c core.quotePath=false diff --no-index --no-ext-diff --unified=0 -- /dev/null "$f" >> "$diff_file" || rc=$?
  if [ "$rc" -gt 1 ]; then
    bail "could not diff untracked file $f"
  fi
done < <(git -c core.quotePath=false ls-files -z --others --exclude-standard)

ignore_file=""
if [ -f ".constraintsignore" ]; then
  ignore_file=".constraintsignore"
fi

awk -v ignore_file="$ignore_file" '
function trim(s) {
  sub(/^[[:space:]]+/, "", s)
  sub(/[[:space:]]+$/, "", s)
  return s
}

function path_of(s) {
  sub(/^[ab]\//, "", s)
  return s
}

function glob_to_ere(g,    i, c, nextc, out, has_slash) {
  g = trim(g)
  sub(/^\.\//, "", g)
  sub(/^\//, "", g)
  if (g == "") return ""
  if (substr(g, length(g), 1) == "/") g = g "*"
  has_slash = (index(g, "/") > 0)
  out = ""
  for (i = 1; i <= length(g); i++) {
    c = substr(g, i, 1)
    if (c == "*") {
      nextc = substr(g, i + 1, 1)
      if (nextc == "*") {
        if (substr(g, i + 2, 1) == "/") {
          out = out "(.*/)?"
          i += 2
        } else {
          out = out ".*"
          i++
        }
      } else {
        out = out "[^/]*"
      }
    } else if (c == "?") {
      out = out "[^/]"
    } else if (c ~ /[.+()\[\]{}^$|\\]/) {
      out = out "\\" c
    } else {
      out = out c
    }
  }
  if (has_slash) return "^" out "$"
  return "(^|/)" out "$"
}

function is_constraints_ignored(f,    k) {
  for (k = 1; k <= ign_cnt; k++) {
    if (f ~ ign_re[k]) return 1
  }
  return 0
}

function is_test(f) {
  return (f ~ /\.(test|spec)\.|_test\.|test_|Tests?\.(java|cs)$|(^|\/)tests?\/.*\.(py|ts|tsx|js|jsx|go|rs)$/)
}

function is_doc(f) {
  return (tolower(f) ~ /\.(md|mdx|txt|rst)$/)
}

function is_ignored_asset(f,   base) {
  if (is_constraints_ignored(f)) return 1
  base = tolower(f)
  sub(/^.*\//, "", base)
  if (base == "package-lock.json" || base == "pnpm-lock.yaml" || base == "yarn.lock" || base == "bun.lock") {
    return 1
  }
  return (base ~ /\.(min\.js|min\.css|map|svg)$/)
}

function is_constraints(f) {
  return (f ~ /(^|\/)CONSTRAINTS\.md$/)
}

function is_exception(t, s) {
  s = trim(t)
  return (s ~ /^\|[[:space:]]*(W|E)[0-9]+[[:space:]]*\|/)
}

function exception_id(t, s) {
  s = trim(t)
  if (match(s, /^\|[[:space:]]*(W|E)[0-9]+[[:space:]]*\|/)) {
    s = substr(s, 2, RLENGTH - 2)
    return trim(s)
  }
  return ""
}

function rule_key(t, s, n, parts, i, cell) {
  s = trim(t)
  if (substr(s, 1, 1) == "|") {
    if (s ~ /^\|([[:space:]]*:?-+:?[[:space:]]*\|)+$/) {
      return "__NOT_RULE__"
    }
    n = split(s, parts, "|")
    for (i = 1; i <= n; i++) {
      cell = trim(parts[i])
      if (cell != "") return cell
    }
    return ""
  }
  if (s ~ /^[-*] /) {
    s = substr(s, 3)
    sub(/:.*$/, "", s)
    return trim(s)
  }
  return "__NOT_RULE__"
}

function flag(rule, f, text, t) {
  t = trim(text)
  if (length(t) > 120) t = substr(t, 1, 120)
  f_count++
  f_rule[f_count] = rule
  f_file[f_count] = f
  f_text[f_count] = t
}

function version_gt(a, b,    pa, pb, na, nb, m, i, va, vb) {
  na = split(a, pa, ".")
  nb = split(b, pb, ".")
  m = (na > nb ? na : nb)
  for (i = 1; i <= m; i++) {
    va = (i <= na ? pa[i] + 0 : 0)
    vb = (i <= nb ? pb[i] + 0 : 0)
    if (va > vb) return 1
    if (va < vb) return 0
  }
  return 0
}

function parse_thresholds(t, prefix,    rest, offset, num_start, num_len, num_val, b_start, before, after, dir, std_ver) {
  th_cnt[prefix, "min"] = 0
  th_cnt[prefix, "max"] = 0
  th_cnt[prefix, "none"] = 0
  rest = t
  offset = 0
  while (match(rest, /[0-9]+(\.[0-9]+)?/)) {
    num_start = offset + RSTART
    num_len = RLENGTH
    num_val = substr(t, num_start, num_len)

    b_start = num_start - 24
    if (b_start < 1) b_start = 1
    before = tolower(substr(t, b_start, num_start - b_start))
    after = tolower(substr(t, num_start + num_len, 40))

    std_ver = 0
    if (before ~ /(>=|>|\342\211\245|at least|minimum|(^|[^[:alnum:]_])min([^[:alnum:]_]|$)|no less than|not fall|not drop)[[:space:]]*$/ ||
        after ~ /^[[:space:]]*[^[:space:]]*[[:space:]]*(\|[[:space:]]*)?(or more|or higher|must not fall|must not drop)/) {
      dir = "min"
    } else if (before ~ /(<=|<|\342\211\244|at most|maximum|(^|[^[:alnum:]_])max([^[:alnum:]_]|$)|no more than|under|below|not grow|not exceed)[[:space:]]*$/ ||
               after ~ /^[[:space:]]*[^[:space:]]*[[:space:]]*(\|[[:space:]]*)?(or less|or lower|must not grow|must not exceed)/) {
      dir = "max"
    } else {
      dir = "none"
      if (before ~ /(^|[^[:alnum:]_])(wcag|tls|http|es|ecmascript|owasp|pci|iso|soc|node|python|go|rust|java|standard|version|v)[[:space:]]*$/) {
        std_ver = 1
      }
    }

    th_cnt[prefix, dir]++
    th_val[prefix, dir, th_cnt[prefix, dir]] = num_val + 0
    th_raw[prefix, dir, th_cnt[prefix, dir]] = num_val
    th_std[prefix, dir, th_cnt[prefix, dir]] = std_ver

    offset = num_start + num_len - 1
    rest = substr(t, offset + 1)
  }
}

BEGIN {
  in_header = 0
  file = ""
  old_file = ""
  add_cnt = 0
  rem_cnt = 0
  f_count = 0
  ign_cnt = 0
  if (ignore_file != "") {
    while ((getline ign_line < ignore_file) > 0) {
      sub(/#.*$/, "", ign_line)
      ign_line = trim(ign_line)
      if (ign_line != "") {
        re = glob_to_ere(ign_line)
        if (re != "") {
          ign_cnt++
          ign_re[ign_cnt] = re
        }
      }
    }
    close(ignore_file)
  }
}

/^diff / {
  in_header = 1
  next
}

/^@@/ {
  in_header = 0
  next
}

in_header && /^--- / {
  old_file = path_of(substr($0, 5))
  next
}

in_header && /^\+\+\+ / {
  new_file = path_of(substr($0, 5))
  if (new_file == "/dev/null") {
    file = old_file
    deleted[file] = 1
  } else {
    file = new_file
  }
  next
}

!in_header && /^\+/ {
  add_cnt++
  add_file[add_cnt] = file
  add_text[add_cnt] = substr($0, 2)
  next
}

!in_header && /^-/ {
  rem_cnt++
  rem_file[rem_cnt] = file
  rem_text[rem_cnt] = substr($0, 2)
  next
}

END {
  for (i = 1; i <= rem_cnt; i++) {
    f = rem_file[i]
    t = rem_text[i]
    if (is_constraints(f) && is_exception(t)) {
      eid = exception_id(t)
      if (eid != "") rem_exc_id[f, eid] = 1
    }
  }

  for (i = 1; i <= add_cnt; i++) {
    f = add_file[i]
    t = add_text[i]
    if (!is_doc(f) && !is_ignored_asset(f)) {
      if (t ~ /(@ts-ignore|@ts-expect-error|@ts-nocheck|eslint-disable|biome-ignore|#[[:space:]]*noqa|#[[:space:]]*type:[[:space:]]*ignore|istanbul ignore|(v8|c8) ignore|nosemgrep|gitleaks:allow|Stryker disable|#\[allow\(|\/\/[[:space:]]*nolint|@SuppressWarnings|#[[:space:]]*rubocop:disable)/) {
        flag("silenced-checker", f, t)
      }
      if (t ~ /(throw new (Error|NotImplemented).*[Nn]ot implemented|catch[[:space:]]*(\([^)]*\)[[:space:]]*)?\{[[:space:]]*\}|(^|[^[:alnum:]_])TODO([^[:alnum:]_]|$)|(^|[^[:alnum:]_])pass[[:space:]]*#[[:space:]]*stub)/) {
        flag("unfinished-work", f, t)
      } else if (i < add_cnt && add_file[i + 1] == f && t ~ /(^|[^[:alnum:]_])catch[[:space:]]*(\([^)]*\)[[:space:]]*)?\{[[:space:]]*$/ && add_text[i + 1] ~ /^[[:space:]]*\}[[:space:]]*(finally|else|;|$)/) {
        flag("unfinished-work", f, t " " trim(add_text[i + 1]))
      }
      if (t ~ /(^|[^[:alnum:]_])(it|test|describe|suite|context)(\.concurrent|\.serial|\.parallel|\.describe)?\.(skip|todo|only)([^[:alnum:]_]|$)/ ||
          t ~ /@pytest\.mark\.skip|@unittest\.skip/ ||
          (is_test(f) && t ~ /(\.(skip|todo|only)([^[:alnum:]_]|$)|(^|[^[:alnum:]_])(xit|xdescribe|fit|fdescribe)\(|t\.Skip\(|#\[ignore|@Disabled|@Ignore)/)) {
        flag("test-made-easier", f, t)
      }
      if (is_test(f) && t ~ /(^|[^[:alnum:]_])(expect|assert|should)([^[:alnum:]_]|$)/) {
        add_assert[f]++
      }
    }
    if (is_constraints(f) && is_exception(t)) {
      eid = exception_id(t)
      if (!((f, eid) in rem_exc_id)) {
        flag("new-exception", f, t)
      }
    }
  }

  for (f in deleted) {
    if (is_test(f) && !is_constraints_ignored(f)) {
      flag("test-deleted", f, "file deleted")
    }
  }

  for (i = 1; i <= rem_cnt; i++) {
    f = rem_file[i]
    t = rem_text[i]
    if (is_test(f) && !is_constraints_ignored(f) && !(f in deleted) && t ~ /(^|[^[:alnum:]_])(expect|assert|should)([^[:alnum:]_]|$)/) {
      if (add_assert[f] > 0) {
        add_assert[f]--
      } else {
        flag("assertion-removed", f, t)
      }
    }
  }

  add_rule_cnt = 0
  for (i = 1; i <= add_cnt; i++) {
    if (is_constraints(add_file[i])) {
      k = rule_key(add_text[i])
      if (k != "__NOT_RULE__") {
        add_rule_cnt++
        ar_file[add_rule_cnt] = add_file[i]
        ar_text[add_rule_cnt] = add_text[i]
        ar_key[add_rule_cnt] = k
      }
    }
  }

  dirs[1] = "min"; dirs[2] = "max"; dirs[3] = "none"
  for (i = 1; i <= rem_cnt; i++) {
    if (!is_constraints(rem_file[i])) continue
    rk = rule_key(rem_text[i])
    if (rk == "__NOT_RULE__") continue

    match_idx = 0
    for (j = 1; j <= add_rule_cnt; j++) {
      if (ar_file[j] == rem_file[i] && ar_key[j] == rk) {
        match_idx = j
        break
      }
    }

    if (match_idx == 0) {
      if (!is_exception(rem_text[i])) {
        flag("rule-removed", rem_file[i], rem_text[i])
      }
      continue
    }

    parse_thresholds(rem_text[i], "b")
    parse_thresholds(ar_text[match_idx], "n")
    verdict = ""
    for (d_i = 1; d_i <= 3 && verdict == ""; d_i++) {
      dir = dirs[d_i]
      bc = th_cnt["b", dir]
      nc = th_cnt["n", dir]
      for (k_i = 1; k_i <= bc; k_i++) {
        if (k_i > nc) {
          verdict = "threshold-removed"
          break
        }
        bn = th_val["b", dir, k_i]
        nn = th_val["n", dir, k_i]
        if (dir == "none" && th_std["b", dir, k_i] && th_std["n", dir, k_i]) {
          if (th_raw["n", dir, k_i] == th_raw["b", dir, k_i] || version_gt(th_raw["n", dir, k_i], th_raw["b", dir, k_i])) {
            continue
          }
          verdict = "threshold-changed"
          break
        }
        if (nn == bn) continue
        if ((dir == "min" && nn < bn) || (dir == "max" && nn > bn) || (dir == "none")) {
          verdict = (dir == "none" ? "threshold-changed" : "threshold-loosened")
          break
        }
      }
    }
    if (verdict != "") {
      flag(verdict, rem_file[i], rem_text[i] "  ->  " ar_text[match_idx])
    }
  }

  if (f_count == 0) {
    print "floor-guard: clean"
    exit 0
  }

  saw_rule_removed = 0
  saw_thresh_removed = 0
  print "floor-guard: " f_count " floor violation(s):" > "/dev/stderr"
  for (i = 1; i <= f_count; i++) {
    print "  [" f_rule[i] "] " f_file[i] ": " f_text[i] > "/dev/stderr"
    if (f_rule[i] == "rule-removed") saw_rule_removed = 1
    if (f_rule[i] == "threshold-removed") saw_thresh_removed = 1
  }
  if (saw_rule_removed) {
    print "\nA rule-removed finding can also mean the rule\x27s label changed: rename a rule in one commit and change its thresholds in another." > "/dev/stderr"
  }
  if (saw_thresh_removed) {
    print "\nA threshold-removed finding can also mean a number gained or lost its direction words (\">= 80%\" becoming \"80%\", or the reverse): compare the two lines before assuming a threshold was deleted." > "/dev/stderr"
  }
  print "\nEach is a move that lowers the bar. Fix the code, or route it through a tracked exception." > "/dev/stderr"
  exit 1
}
' "$diff_file"
