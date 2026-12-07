#!/usr/bin/env bash
# shellcheck shell=bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() {
  printf 'check-docs: %s\n' "$1" >&2
  exit 1
}

# 1. The first roadmap phase without a completed brief is the current phase.
active_phase=""
while IFS= read -r phase; do
  brief="docs/phase-${phase}/_brief.md"
  if [[ ! -f "$brief" ]] ||
    ! grep -qiE 'Status:[[:space:]]*complete([[:space:].]|$)' "$brief"; then
    active_phase="$phase"
    break
  fi
done < <(awk -F'|' '/^\|[[:space:]]*[0-9]+[[:space:]]*\|/ {
  gsub(/[[:space:]]/, "", $2)
  print $2
}' docs/PLAN.md)

[[ -n "$active_phase" ]] || fail "no current phase found in the PLAN.md roadmap"
active_row="$(grep -E "^\|[[:space:]]*${active_phase}[[:space:]]*\|" docs/PLAN.md || true)"
[[ "$active_row" == *"**Current —"* ]] ||
  fail "PLAN.md must mark the first phase without a completed brief (Phase ${active_phase}) as Current"
current_count="$(grep -cE '^\|[[:space:]]*[0-9]+[[:space:]]*\|.*\*\*Current —' docs/PLAN.md || true)"
[[ "$current_count" -eq 1 ]] || fail "PLAN.md must mark exactly one roadmap phase as Current"

# 2. Every Markdown file in docs/ and at the repository root has an index entry.
while IFS= read -r -d '' file; do
  grep -Fq "\`$file\`" docs/README.md ||
    fail "docs/README.md is missing the inventory entry for $file"
done < <(
  {
    find docs -type f -name '*.md' -print0
    find . -maxdepth 1 -type f -name '*.md' -printf '%f\0'
  } | sort -z
)

# 3. Check relative Markdown links in the indexed documentation surface.
broken=0
while IFS= read -r -d '' file; do
  directory="$(dirname "$file")"
  while IFS= read -r link; do
    [[ -z "$link" ]] && continue
    case "$link" in
      http://*|https://*|mailto:*|//*) continue ;;
    esac

    target="${link%%#*}"
    target="${target%%\?*}"
    [[ -z "$target" ]] && continue
    if [[ ! -e "$directory/$target" ]]; then
      printf 'Broken link in %s: %s\n' "$file" "$link" >&2
      broken=1
    fi
  done < <(
    grep -oE '\]\([^)]*\)' "$file" 2>/dev/null |
      sed -E 's/^\]\((.*)\)$/\1/' || true
  )
done < <(
  {
    find docs -type f -name '*.md' -print0
    find . -maxdepth 1 -type f -name '*.md' -print0
  } | sort -z
)
[[ "$broken" -eq 0 ]] || exit 1

# 4. Use the repository-pinned tool so local and CI checks run the same version.
pnpm exec jscpd docs README.md AGENTS.md --config .jscpd.json

echo "check-docs: OK"
