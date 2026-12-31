#!/usr/bin/env bash
# Flag changes that weaken the test suite. Read-only; compares the working tree to HEAD.
# Exits 1 and lists findings when something looks tampered with.

set -u
cd "$(git rev-parse --show-toplevel)"

test_path='(\.test\.|\.spec\.|/tests?/|__tests__|/e2e/|\.snap$)'
findings=""

add() { findings+="$1"$'\n'; }

deleted=$(git diff HEAD --name-status | awk '$1 == "D" { print $2 }' | grep -E "$test_path")
[ -n "$deleted" ] && while read -r f; do add "deleted test file: $f"; done <<< "$deleted"

changed=$(git diff HEAD --name-only --diff-filter=M | grep -E "$test_path")
[ -z "$changed" ] && [ -z "$findings" ] && { echo "No test changes."; exit 0; }

snaps=$(grep -E '\.snap$' <<< "$changed")
[ -n "$snaps" ] && while read -r f; do add "snapshot modified: $f"; done <<< "$snaps"

if [ -n "$changed" ]; then
  # shellcheck disable=SC2086
  diff=$(git diff HEAD -U0 -- $changed)

  removed=$(grep -E '^-[^-].*(expect\(|assert|should\.|toBe|toEqual|toThrow)' <<< "$diff" | head -20)
  [ -n "$removed" ] && while read -r l; do add "assertion removed: ${l:1}"; done <<< "$removed"

  skipped=$(grep -E '^\+[^+].*(\.skip|\.only|\bxit\(|\bxdescribe\(|\.todo\(|@ts-ignore|@ts-expect-error|eslint-disable)' <<< "$diff" | head -20)
  [ -n "$skipped" ] && while read -r l; do add "test disabled or silenced: ${l:1}"; done <<< "$skipped"
fi

if [ -n "$findings" ]; then
  printf 'Possible test tampering:\n%s' "$findings"
  exit 1
fi
echo "No tampering detected."
