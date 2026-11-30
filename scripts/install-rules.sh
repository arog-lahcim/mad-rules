#!/usr/bin/env bash
# Deploy Mad Rules (.mdc) into a target directory — copy or symlink.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RULES_SRC="$ROOT/rules"
TARGET="${HOME}/.cursor/rules"
MODE="copy"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: install-rules.sh [--target DIR] [--copy|--symlink] [--dry-run]

--target DIR   Destination for rules (default: ~/.cursor/rules). Created if missing.
--copy         Copy each rule file (default).
--symlink      Symlink each rule file from this repository.
--dry-run      Print actions without writing.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2-}"
      shift 2
      ;;
    --copy)
      MODE="copy"
      shift
      ;;
    --symlink)
      MODE="symlink"
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'error: unknown argument: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ "$TARGET" == ~* ]]; then
  TARGET="${TARGET/#\~/$HOME}"
fi

if [[ ! -d "$RULES_SRC" ]]; then
  printf 'error: rules source missing: %s\n' "$RULES_SRC" >&2
  exit 1
fi

if [[ "$DRY_RUN" -eq 0 ]]; then
  mkdir -p "$TARGET"
fi

shopt -s nullglob
for src in "$RULES_SRC"/*.mdc; do
  base="$(basename "$src")"
  dest="$TARGET/$base"
  if [[ "$MODE" == "symlink" ]]; then
    if [[ "$DRY_RUN" -eq 1 ]]; then
      printf 'would symlink %s -> %s\n' "$dest" "$src"
    else
      ln -sfn "$src" "$dest"
      printf 'linked %s\n' "$base"
    fi
  else
    if [[ "$DRY_RUN" -eq 1 ]]; then
      printf 'would copy %s -> %s\n' "$src" "$dest"
    else
      cp -f "$src" "$dest"
      printf 'copied %s\n' "$base"
    fi
  fi
done