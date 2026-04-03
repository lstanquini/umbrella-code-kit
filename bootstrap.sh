#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/templates"
GLOBAL_CONFIG_PATH="$SCRIPT_DIR/global/opencode.global.example.jsonc"
TARGET_DIR="${1:-$(pwd)}"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Target directory does not exist: $TARGET_DIR" >&2
  exit 1
fi

TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
PROJECT_NAME="$(basename "$TARGET_DIR")"

created=()
skipped=()

render_copy() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" ]]; then
    skipped+=("${dest#$TARGET_DIR/}")
    return
  fi
  LC_ALL=C sed \
    -e "s|__PROJECT_NAME__|$PROJECT_NAME|g" \
    -e "s|__PROJECT_ROOT__|$TARGET_DIR|g" \
    "$src" > "$dest"
  created+=("${dest#$TARGET_DIR/}")
}

while IFS= read -r -d '' src; do
  rel="${src#$TEMPLATE_DIR/}"
  render_copy "$src" "$TARGET_DIR/$rel"
done < <(find "$TEMPLATE_DIR" -type f ! -name '.DS_Store' -print0 | sort -z)

cat <<MSG

Bootstrap complete for: $TARGET_DIR

Created:
$(for item in "${created[@]}"; do printf '  - %s\n' "$item"; done)
MSG

if [[ ${#skipped[@]} -gt 0 ]]; then
  cat <<MSG

Skipped (already existed):
$(for item in "${skipped[@]}"; do printf '  - %s\n' "$item"; done)
MSG
fi

cat <<MSG

Recommended next steps:
  1. Review AGENTS.md and customize the project contract.
  2. Review .planning/PROJECT.md, .planning/STATE.md, .planning/DECISIONS.md, and .planning/SCOPE.md.
  3. Confirm or infer the project profile and keep active scope and decisions explicit as the project evolves.
  4. Copy $GLOBAL_CONFIG_PATH to your global OpenCode config if you have not done a one-time setup yet.
  5. In OpenCode, run /connect and /models once to set your default cheap model.
  6. Start with a message like:
     "Understand this project, map the codebase, infer the project profile, update PROJECT and STATE, and tell me the source of truth."

If you also use Claude Code + OMC, keep the generated AGENTS.md, CLAUDE.md, .planning/, profiles/, and docs/verification-matrix.md as the shared project context.
MSG
