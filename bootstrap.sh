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
DOCS_README_PATH="docs/README.md"

created=()
skipped=()
merged=()
created_count=0
skipped_count=0
merged_count=0

MANIFEST_DIR="$TARGET_DIR/.umbrella"
MANIFEST_FILE="$MANIFEST_DIR/install-manifest.tsv"
BOOTSTRAP_TS="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

normalize_relative_root() {
  local root="$1"
  root="${root#./}"
  root="${root%/}"

  if [[ -z "$root" || "$root" == "." || "$root" == "/" ]]; then
    echo "Invalid umbrella root override: $1" >&2
    exit 1
  fi

  if [[ "$root" == /* ]]; then
    echo "Umbrella root overrides must be relative paths, not absolute: $1" >&2
    exit 1
  fi

  printf '%s' "$root"
}

resolve_root() {
  local override="${1:-}"
  local default_root="$2"
  shift 2

  if [[ -n "$override" ]]; then
    normalize_relative_root "$override"
    return
  fi

  local candidate
  for candidate in "$@"; do
    if [[ -d "$TARGET_DIR/$candidate" ]]; then
      printf '%s' "$candidate"
      return
    fi
  done

  printf '%s' "$default_root"
}

PLANNING_ROOT="$(resolve_root "${UMBRELLA_PLANNING_ROOT:-}" ".planning" "docs/planning" "planning")"
MEMORY_ROOT="$(resolve_root "${UMBRELLA_MEMORY_ROOT:-}" "docs/memory" "docs/memory" "memory")"

escape_sed_replacement() {
  printf '%s' "$1" | sed 's/[&|]/\\&/g'
}

PLANNING_ROOT_ESCAPED="$(escape_sed_replacement "$PLANNING_ROOT")"
MEMORY_ROOT_ESCAPED="$(escape_sed_replacement "$MEMORY_ROOT")"

map_target_rel() {
  local rel="$1"

  case "$rel" in
    .planning/*)
      printf '%s/%s' "$PLANNING_ROOT" "${rel#".planning/"}"
      ;;
    docs/memory/*)
      printf '%s/%s' "$MEMORY_ROOT" "${rel#"docs/memory/"}"
      ;;
    *)
      printf '%s' "$rel"
      ;;
  esac
}

is_mergeable_overlay_target() {
  local rel="$1"
  case "$rel" in
    AGENTS.md|docs/README.md|"$MEMORY_ROOT/README.md"|"$MEMORY_ROOT/PRINCIPLES.md"|"$MEMORY_ROOT/DECISIONS.md"|"$MEMORY_ROOT/MEMORY_INDEX.md")
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

render_template_to_file() {
  local src="$1"
  local dest="$2"
  LC_ALL=C sed \
    -e "s|__PROJECT_NAME__|$PROJECT_NAME|g" \
    -e "s|__PROJECT_ROOT__|$TARGET_DIR|g" \
    -e "s|__PLANNING_ROOT__|$PLANNING_ROOT_ESCAPED|g" \
    -e "s|__MEMORY_ROOT__|$MEMORY_ROOT_ESCAPED|g" \
    -e "s|__DOCS_README_PATH__|$DOCS_README_PATH|g" \
    -e "s|\\.planning/|$PLANNING_ROOT_ESCAPED/|g" \
    -e "s|\`\\.planning\`|\`$PLANNING_ROOT_ESCAPED\`|g" \
    -e "s|docs/memory/|$MEMORY_ROOT_ESCAPED/|g" \
    -e "s|\`docs/memory\`|\`$MEMORY_ROOT_ESCAPED\`|g" \
    "$src" > "$dest"
}

append_overlay_block() {
  local src="$1"
  local dest="$2"
  local rel="$3"
  local begin="<!-- umbrella-coding:begin file=$rel -->"
  local end="<!-- umbrella-coding:end file=$rel -->"

  if grep -Fq "$begin" "$dest"; then
    skipped+=("$rel")
    skipped_count=$((skipped_count + 1))
    return
  fi

  local tmp_render
  tmp_render="$(mktemp)"

  case "$rel" in
    AGENTS.md)
      cat > "$tmp_render" <<'EOF'
## Umbrella Bootstrap Compatibility Layer

- Preserve the existing contract above as canonical for this repository.
- Additive umbrella runtime assets were installed (`__PLANNING_ROOT__/`, `.opencode/`, `profiles/`, verification docs).
- For future sessions, prefer startup context from:
  1. `AGENTS.md`
  2. `__PLANNING_ROOT__/STATE.md`
  3. `docs/README.md`
- Treat `__PLANNING_ROOT__/` and `__MEMORY_ROOT__/` as the umbrella-compatible continuity roots selected for this repository.
- Track installation actions in `.umbrella/install-manifest.tsv`.
EOF
      ;;
    docs/README.md)
      cat > "$tmp_render" <<'EOF'
## Umbrella Bootstrap Additions

The repository was bootstrapped with umbrella in additive mode.

Suggested complementary docs:

- `docs/verification-matrix.md`
- `docs/context-discipline.md`
- `docs/runtime-harness-awareness.md`
- `docs/agent-coordination.md`

Canonical continuity roots selected by bootstrap:

- planning: `__PLANNING_ROOT__/`
- memory: `__MEMORY_ROOT__/`

Use these as the umbrella-compatible canonical roots for project continuity and avoid parallel tracking structures.
EOF
      ;;
    "$MEMORY_ROOT/PRINCIPLES.md")
      cat > "$tmp_render" <<'EOF'
## Umbrella note

Keep durable and reusable principles here.
Avoid session-specific notes and prefer stable operating rules.
EOF
      ;;
    "$MEMORY_ROOT/DECISIONS.md")
      cat > "$tmp_render" <<'EOF'
## Umbrella note

Record structural decisions with context, options, decision, and impact.
Use this file to reduce re-litigation and improve continuity across long projects.
EOF
      ;;
    "$MEMORY_ROOT/MEMORY_INDEX.md"|"$MEMORY_ROOT/README.md")
      cat > "$tmp_render" <<'EOF'
## Umbrella note

This memory area is an additive continuity layer.
Treat this path as the umbrella-compatible memory root selected for this repository.
EOF
      ;;
    *)
      render_template_to_file "$src" "$tmp_render"
      ;;
  esac

  render_template_to_file "$tmp_render" "$tmp_render.rendered"

  {
    printf "\n\n%s\n" "$begin"
    printf "> Umbrella overlay block: this block was added by bootstrap without replacing existing project content.\n\n"
    cat "$tmp_render.rendered"
    printf "\n%s\n" "$end"
  } >> "$dest"

  rm -f "$tmp_render" "$tmp_render.rendered"
  merged+=("$rel")
  merged_count=$((merged_count + 1))
}

render_copy() {
  local src="$1"
  local dest="$2"
  local rel="$3"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" ]]; then
    if is_mergeable_overlay_target "$rel"; then
      append_overlay_block "$src" "$dest" "$rel"
    else
      skipped+=("$rel")
      skipped_count=$((skipped_count + 1))
    fi
    return
  fi
  render_template_to_file "$src" "$dest"
  created+=("$rel")
  created_count=$((created_count + 1))
}

write_manifest() {
  mkdir -p "$MANIFEST_DIR"
  {
    printf "# umbrella-coding bootstrap manifest\n"
    printf "timestamp\t%s\n" "$BOOTSTRAP_TS"
    printf "target\t%s\n" "$TARGET_DIR"
    printf "project\t%s\n" "$PROJECT_NAME"
    printf "planning_root\t%s\n" "$PLANNING_ROOT"
    printf "memory_root\t%s\n" "$MEMORY_ROOT"
    printf "docs_readme\t%s\n" "$DOCS_README_PATH"
    for item in "${created[@]-}"; do
      [[ -n "$item" ]] || continue
      printf "created\t%s\n" "$item"
    done
    for item in "${merged[@]-}"; do
      [[ -n "$item" ]] || continue
      printf "merged\t%s\n" "$item"
    done
    for item in "${skipped[@]-}"; do
      [[ -n "$item" ]] || continue
      printf "skipped\t%s\n" "$item"
    done
  } > "$MANIFEST_FILE"
}

while IFS= read -r -d '' src; do
  rel="${src#$TEMPLATE_DIR/}"
  target_rel="$(map_target_rel "$rel")"
  render_copy "$src" "$TARGET_DIR/$target_rel" "$target_rel"
done < <(find "$TEMPLATE_DIR" -type f ! -name '.DS_Store' -print0 | sort -z)

write_manifest

cat <<MSG

Bootstrap complete for: $TARGET_DIR

Created:
$(for item in "${created[@]-}"; do [[ -n "$item" ]] && printf '  - %s\n' "$item"; done)
MSG

if [[ $merged_count -gt 0 ]]; then
  cat <<MSG

Merged (overlay block appended, original content preserved):
$(for item in "${merged[@]-}"; do [[ -n "$item" ]] && printf '  - %s\n' "$item"; done)
MSG
fi

if [[ $skipped_count -gt 0 ]]; then
  cat <<MSG

Skipped (already existed):
$(for item in "${skipped[@]-}"; do [[ -n "$item" ]] && printf '  - %s\n' "$item"; done)
MSG
fi

cat <<MSG

Recommended next steps:
  1. Review AGENTS.md and customize the project contract.
  2. Review $PLANNING_ROOT/PROJECT.md, $PLANNING_ROOT/STATE.md, $PLANNING_ROOT/DECISIONS.md, and $PLANNING_ROOT/SCOPE.md.
  3. Confirm or infer the project profile and keep active scope and decisions explicit as the project evolves.
  4. Copy $GLOBAL_CONFIG_PATH to your global OpenCode config if you have not done a one-time setup yet.
  5. In OpenCode, run /connect and /models once to set your default cheap model.
  6. Start with a message like:
     "Understand this project, map the codebase, infer the project profile, update PROJECT and STATE, and tell me the source of truth."
  7. Review $MANIFEST_FILE for created/merged/skipped files.

If you also use Claude Code + OMC, keep the generated AGENTS.md, CLAUDE.md, $PLANNING_ROOT/, profiles/, and docs/verification-matrix.md as the shared project context.
MSG
