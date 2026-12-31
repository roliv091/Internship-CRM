#!/usr/bin/env bash
# Run the checks listed in the Checks table of CLAUDE.md.
#
#   scripts/checks.sh fast              compare fast checks to the baseline
#   scripts/checks.sh full              compare every check to the baseline
#   scripts/checks.sh fast --baseline   record results as the new baseline
#
# A check regresses when it passed in the baseline and fails now.
# Without a baseline, any failure counts.

set -u
tier="${1:-fast}"
mode="${2:-}"

cd "$(git rev-parse --show-toplevel)"
mkdir -p .claude/logs
baseline=".claude/baseline.tsv"

rows=$(awk -F'|' '
  /^## Checks/ { on = 1; next }
  /^## /       { on = 0 }
  on && /^\|/ && $2 !~ /^ *(Check|-+) *$/ {
    for (i = 2; i <= 4; i++) gsub(/^ +| +$/, "", $i)
    gsub(/`/, "", $3)
    print $2 "\t" $3 "\t" $4
  }' CLAUDE.md)

[ -n "$rows" ] || { echo "No checks found in CLAUDE.md" >&2; exit 2; }

previous() { [ -f "$baseline" ] && awk -F'\t' -v n="$1" '$1 == n { print $2 }' "$baseline"; }

results=""
regressions=0

while IFS=$'\t' read -r name cmd t; do
  [ "$tier" = "fast" ] && [ "$t" != "fast" ] && continue

  if bash -c "$cmd" > ".claude/logs/$name.log" 2>&1; then now=pass; else now=fail; fi
  was=$(previous "$name"); was=${was:-none}

  note=""
  if [ "$now" = "fail" ] && [ "$was" != "fail" ]; then
    note="REGRESSION"; regressions=$((regressions + 1))
  elif [ "$now" = "fail" ]; then
    note="failing before"
  fi

  printf '%-8s %-5s (baseline %-4s) %s\n' "$name" "$now" "$was" "$note"
  results+="$name"$'\t'"$now"$'\n'
done <<< "$rows"

if [ "$mode" = "--baseline" ]; then
  printf '%s' "$results" > "$baseline"
  echo "Baseline written to $baseline"
  exit 0
fi

[ "$regressions" -eq 0 ] || { echo "$regressions regression(s). Logs in .claude/logs/" >&2; exit 1; }
