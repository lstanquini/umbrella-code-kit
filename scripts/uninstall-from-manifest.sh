#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=0
TARGET_ARG=""

show_help() {
  cat <<'EOF'
Usage:
  ./scripts/uninstall-from-manifest.sh [--dry-run] [target_dir]

Removes only files recorded as `create` in `.umbrella/install-manifest.tsv`.
Merged overlay content is not reverted automatically.
EOF
}

parse_args() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --dry-run)
        DRY_RUN=1
        shift
        ;;
      --help)
        show_help
        exit 0
        ;;
      --*)
        echo "Unknown flag: $1" >&2
        exit 1
        ;;
      *)
        if [[ -n "$TARGET_ARG" ]]; then
          echo "Only one target directory may be provided." >&2
          exit 1
        fi
        TARGET_ARG="$1"
        shift
        ;;
    esac
  done

  if [[ -z "$TARGET_ARG" ]]; then
    TARGET_ARG="$(pwd)"
  fi
}

cleanup_empty_parents() {
  local dir="$1"

  while [[ "$dir" != "$TARGET_DIR" && "$dir" != "/" ]]; do
    if ! rmdir "$dir" 2>/dev/null; then
      break
    fi
    dir="$(dirname "$dir")"
  done
}

parse_args "$@"

if [[ ! -d "$TARGET_ARG" ]]; then
  echo "Target directory does not exist: $TARGET_ARG" >&2
  exit 1
fi

TARGET_DIR="$(cd "$TARGET_ARG" && pwd)"
MANIFEST_FILE="$TARGET_DIR/.umbrella/install-manifest.tsv"

if [[ ! -f "$MANIFEST_FILE" ]]; then
  echo "Manifest not found: $MANIFEST_FILE" >&2
  exit 1
fi

declare -a CREATED_PATHS=()
declare -a REMOVED_PATHS=()
declare -a MISSING_PATHS=()

while IFS=$'\t' read -r action path; do
  [[ -z "${action:-}" ]] && continue
  [[ "$action" == \#* ]] && continue
  case "$action" in
    create)
      CREATED_PATHS+=("$path")
      ;;
  esac
done < "$MANIFEST_FILE"

if [[ ${#CREATED_PATHS[@]} -eq 0 ]]; then
  echo "No created files were recorded in $MANIFEST_FILE."
  exit 0
fi

if [[ "$DRY_RUN" -eq 1 ]]; then
  printf 'Umbrella manifest rollback dry-run\n\n'
  printf 'Target:\n- %s\n\n' "$TARGET_DIR"
  printf 'Would remove created files:\n'
  for path in "${CREATED_PATHS[@]}"; do
    printf -- '- %s\n' "$path"
  done
  printf '\nUntouched by design:\n'
  printf -- '- merged overlay content\n'
  printf -- '- skipped preexisting files\n'
  exit 0
fi

for path in "${CREATED_PATHS[@]}"; do
  full_path="$TARGET_DIR/$path"
  if [[ -f "$full_path" || -L "$full_path" ]]; then
    rm -f "$full_path"
    REMOVED_PATHS+=("$path")
    cleanup_empty_parents "$(dirname "$full_path")"
  else
    MISSING_PATHS+=("$path")
  fi
done

rm -f "$MANIFEST_FILE"
rmdir "$TARGET_DIR/.umbrella" 2>/dev/null || true

printf 'Umbrella manifest rollback complete\n\n'
printf 'Target:\n- %s\n\n' "$TARGET_DIR"

if [[ ${#REMOVED_PATHS[@]} -gt 0 ]]; then
  printf 'Removed:\n'
  for path in "${REMOVED_PATHS[@]}"; do
    printf -- '- %s\n' "$path"
  done
  printf '\n'
fi

if [[ ${#MISSING_PATHS[@]} -gt 0 ]]; then
  printf 'Already missing or changed:\n'
  for path in "${MISSING_PATHS[@]}"; do
    printf -- '- %s\n' "$path"
  done
  printf '\n'
fi

printf 'Untouched by design:\n'
printf -- '- merged overlay content\n'
printf -- '- skipped preexisting files\n'
