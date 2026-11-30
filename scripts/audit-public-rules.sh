#!/usr/bin/env bash
# Fail if public rules contain org-specific or machine-specific patterns.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RULES_DIR="$ROOT/rules"

if [[ ! -d "$RULES_DIR" ]]; then
  printf 'error: missing rules directory: %s\n' "$RULES_DIR" >&2
  exit 1
fi

# Extend this list when new forbidden tokens are identified (case-insensitive).
PATTERNS=(
  'cledar'
  'aroglahcim'
  'arog-lahcim'
  '~/my/'
  '~/cledar/'
  'gitlab\.com/cledar'
  'github\.com/Cledar'
  'gora\.ovh'
  'cledar-platform'
  'chamber-[0-9]'
)

failed=0
while IFS= read -r -d '' file; do
  for pat in "${PATTERNS[@]}"; do
  if grep -qiE "$pat" "$file"; then
    printf 'FORBIDDEN pattern /%s/ in %s\n' "$pat" "${file#$ROOT/}" >&2
    grep -nEi "$pat" "$file" >&2 || true
    failed=1
  fi
  done
done < <(find "$RULES_DIR" -name '*.mdc' -print0)

# Also scan AGENTS.md at repo root (not README — public URLs allowed there).
if [[ -f "$ROOT/AGENTS.md" ]]; then
  for pat in "${PATTERNS[@]}"; do
    if grep -qiE "$pat" "$ROOT/AGENTS.md"; then
      printf 'FORBIDDEN pattern /%s/ in AGENTS.md\n' "$pat" >&2
      failed=1
    fi
  done
fi

if [[ "$failed" -ne 0 ]]; then
  printf 'audit-public-rules: FAILED — see docs/PUBLISHING.md\n' >&2
  exit 1
fi

printf 'audit-public-rules: OK (%s)\n' "$RULES_DIR"
exit 0