#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/templates"
GLOBAL_CONFIG_PATH="$SCRIPT_DIR/global/opencode.global.example.jsonc"

DRY_RUN=0
FORMAT="text"
STRICT=0
PLANNING_ROOT_OVERRIDE="${UMBRELLA_PLANNING_ROOT:-}"
MEMORY_ROOT_OVERRIDE="${UMBRELLA_MEMORY_ROOT:-}"
DOCS_README_OVERRIDE="${UMBRELLA_DOCS_README:-}"
TARGET_ARG=""

TARGET_DIR=""
PROJECT_NAME=""
PLANNING_ROOT=""
MEMORY_ROOT=""
DOCS_README_PATH=""

PLANNING_CANDIDATES=()
MEMORY_CANDIDATES=()
WARNINGS=()
BLOCKED=()
PLAN_ACTIONS=()
PLAN_TEMPLATE_RELS=()
PLAN_TARGET_RELS=()
PLAN_REASONS=()

MANIFEST_DIR=""
MANIFEST_FILE=""
BOOTSTRAP_TS="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

show_help() {
  cat <<'EOF'
Usage:
  ./bootstrap.sh [flags] [target_dir]

Flags:
  --dry-run                   Show the real bootstrap plan without writing files.
  --format=text|json          Output format for dry-run. Defaults to text.
  --planning-root=REL_PATH    Override the canonical planning root.
  --memory-root=REL_PATH      Override the canonical memory root.
  --docs-readme=REL_PATH      Override the canonical docs hub path.
  --strict                    Abort if multiple compatible roots are detected.
  --help                      Show this help message.

Environment overrides:
  UMBRELLA_PLANNING_ROOT
  UMBRELLA_MEMORY_ROOT
  UMBRELLA_DOCS_README
EOF
}

append_warning() {
  WARNINGS+=("$1")
}

append_block() {
  BLOCKED+=("$1")
}

append_plan_action() {
  PLAN_ACTIONS+=("$1")
  PLAN_TEMPLATE_RELS+=("$2")
  PLAN_TARGET_RELS+=("$3")
  PLAN_REASONS+=("${4:-}")
}

normalize_relative_path() {
  local path="$1"
  path="${path#./}"
  path="${path%/}"

  if [[ -z "$path" || "$path" == "." || "$path" == "/" ]]; then
    echo "Invalid umbrella path override: $1" >&2
    exit 1
  fi

  if [[ "$path" == /* ]]; then
    echo "Umbrella path overrides must be relative paths, not absolute: $1" >&2
    exit 1
  fi

  printf '%s' "$path"
}

escape_sed_replacement() {
  printf '%s' "$1" | sed 's/[&|]/\\&/g'
}

json_escape() {
  printf '%s' "$1" | awk 'BEGIN { ORS="" } { gsub(/\\/,"\\\\"); gsub(/"/,"\\\""); gsub(/\r/,"\\r"); gsub(/\n/,"\\n"); print }'
}

format_candidate_list() {
  local joined=""
  local item

  if [[ $# -eq 0 ]]; then
    printf '(none)'
    return
  fi

  for item in "$@"; do
    if [[ -n "$joined" ]]; then
      joined+=", "
    fi
    joined+="$item"
  done

  printf '%s' "$joined"
}

parse_args() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --dry-run)
        DRY_RUN=1
        shift
        ;;
      --format=*)
        FORMAT="${1#*=}"
        shift
        ;;
      --planning-root=*)
        PLANNING_ROOT_OVERRIDE="${1#*=}"
        shift
        ;;
      --memory-root=*)
        MEMORY_ROOT_OVERRIDE="${1#*=}"
        shift
        ;;
      --docs-readme=*)
        DOCS_README_OVERRIDE="${1#*=}"
        shift
        ;;
      --strict)
        STRICT=1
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

  case "$FORMAT" in
    text|json)
      ;;
    *)
      echo "Unsupported format: $FORMAT" >&2
      exit 1
      ;;
  esac

  if [[ "$FORMAT" == "json" && "$DRY_RUN" -ne 1 ]]; then
    echo "--format=json is only supported together with --dry-run." >&2
    exit 1
  fi
}

initialize_target() {
  if [[ ! -d "$TARGET_ARG" ]]; then
    echo "Target directory does not exist: $TARGET_ARG" >&2
    exit 1
  fi

  TARGET_DIR="$(cd "$TARGET_ARG" && pwd)"
  PROJECT_NAME="$(basename "$TARGET_DIR")"
  MANIFEST_DIR="$TARGET_DIR/.umbrella"
  MANIFEST_FILE="$MANIFEST_DIR/install-manifest.tsv"
}

detect_root_candidates() {
  PLANNING_CANDIDATES=()
  MEMORY_CANDIDATES=()

  if [[ -d "$TARGET_DIR/docs/planning" ]]; then
    PLANNING_CANDIDATES+=("docs/planning")
  fi
  if [[ -d "$TARGET_DIR/planning" ]]; then
    PLANNING_CANDIDATES+=("planning")
  fi

  if [[ -d "$TARGET_DIR/docs/memory" ]]; then
    MEMORY_CANDIDATES+=("docs/memory")
  fi
  if [[ -d "$TARGET_DIR/memory" ]]; then
    MEMORY_CANDIDATES+=("memory")
  fi
}

resolve_root() {
  local kind="$1"
  local override="$2"
  local default_root="$3"
  local selected_root=""
  shift 3
  local candidates=("$@")
  local joined=""

  if [[ -n "$override" ]]; then
    normalize_relative_path "$override"
    return
  fi

  if [[ ${#candidates[@]} -gt 0 ]]; then
    selected_root="${candidates[0]}"
  else
    selected_root="$default_root"
  fi

  if [[ ${#candidates[@]} -gt 1 ]]; then
    joined="$(printf '%s, ' "${candidates[@]}")"
    joined="${joined%, }"
    append_warning "Multiple compatible ${kind} roots detected (${joined}); selecting ${selected_root}."
    if [[ "$STRICT" -eq 1 ]]; then
      append_block "Multiple compatible ${kind} roots detected (${joined}). Pass --${kind}-root to choose one explicitly."
    fi
  fi

  printf '%s' "$selected_root"
}

resolve_paths() {
  local planning_args=()
  local memory_args=()

  detect_root_candidates

  if [[ ${#PLANNING_CANDIDATES[@]} -gt 0 ]]; then
    planning_args=("${PLANNING_CANDIDATES[@]}")
  fi
  if [[ ${#MEMORY_CANDIDATES[@]} -gt 0 ]]; then
    memory_args=("${MEMORY_CANDIDATES[@]}")
  fi

  PLANNING_ROOT="$(resolve_root "planning" "$PLANNING_ROOT_OVERRIDE" ".planning" "${planning_args[@]+"${planning_args[@]}"}")"
  MEMORY_ROOT="$(resolve_root "memory" "$MEMORY_ROOT_OVERRIDE" "docs/memory" "${memory_args[@]+"${memory_args[@]}"}")"

  if [[ -n "$DOCS_README_OVERRIDE" ]]; then
    DOCS_README_PATH="$(normalize_relative_path "$DOCS_README_OVERRIDE")"
  else
    DOCS_README_PATH="docs/README.md"
  fi

  if [[ "$PLANNING_ROOT" != ".planning" ]]; then
    append_warning "Compatible planning root detected; .planning/ will not be created."
  fi

  if [[ "$MEMORY_ROOT" != "docs/memory" ]]; then
    append_warning "Compatible memory root detected; docs/memory/ will not be created."
  fi
}

map_target_rel() {
  local rel="$1"

  case "$rel" in
    .planning/*)
      printf '%s/%s' "$PLANNING_ROOT" "${rel#".planning/"}"
      ;;
    docs/memory/*)
      printf '%s/%s' "$MEMORY_ROOT" "${rel#"docs/memory/"}"
      ;;
    docs/README.md)
      printf '%s' "$DOCS_README_PATH"
      ;;
    *)
      printf '%s' "$rel"
      ;;
  esac
}

is_mergeable_overlay_target() {
  local rel="$1"
  case "$rel" in
    AGENTS.md|"$DOCS_README_PATH"|"$MEMORY_ROOT/README.md"|"$MEMORY_ROOT/PRINCIPLES.md"|"$MEMORY_ROOT/DECISIONS.md"|"$MEMORY_ROOT/MEMORY_INDEX.md")
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

overlay_begin_marker() {
  local rel="$1"
  printf '<!-- umbrella-coding:begin file=%s -->' "$rel"
}

has_overlay_block() {
  local dest="$1"
  local rel="$2"
  local begin
  begin="$(overlay_begin_marker "$rel")"
  [[ -f "$dest" ]] && grep -Fq "$begin" "$dest"
}

render_template_to_file() {
  local src="$1"
  local dest="$2"
  local planning_root_escaped memory_root_escaped docs_readme_escaped

  planning_root_escaped="$(escape_sed_replacement "$PLANNING_ROOT")"
  memory_root_escaped="$(escape_sed_replacement "$MEMORY_ROOT")"
  docs_readme_escaped="$(escape_sed_replacement "$DOCS_README_PATH")"

  LC_ALL=C sed \
    -e "s|__PROJECT_NAME__|$PROJECT_NAME|g" \
    -e "s|__PROJECT_ROOT__|$TARGET_DIR|g" \
    -e "s|__PLANNING_ROOT__|$planning_root_escaped|g" \
    -e "s|__MEMORY_ROOT__|$memory_root_escaped|g" \
    -e "s|__DOCS_README_PATH__|$docs_readme_escaped|g" \
    -e "s|\\.planning/|$planning_root_escaped/|g" \
    -e "s|\`\\.planning\`|\`$planning_root_escaped\`|g" \
    -e "s|docs/memory/|$memory_root_escaped/|g" \
    -e "s|\`docs/memory\`|\`$memory_root_escaped\`|g" \
    -e "s|docs/README.md|$docs_readme_escaped|g" \
    "$src" > "$dest"
}

append_overlay_block() {
  local src="$1"
  local dest="$2"
  local rel="$3"
  local begin end tmp_render

  begin="$(overlay_begin_marker "$rel")"
  end="<!-- umbrella-coding:end file=$rel -->"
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
  3. `__DOCS_README_PATH__`
- Treat `__PLANNING_ROOT__/` and `__MEMORY_ROOT__/` as the umbrella-compatible continuity roots selected for this repository.
- Track installation actions in `.umbrella/install-manifest.tsv`.
EOF
      ;;
    "$DOCS_README_PATH")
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
}

build_bootstrap_plan() {
  local src template_rel target_rel dest

  PLAN_ACTIONS=()
  PLAN_TEMPLATE_RELS=()
  PLAN_TARGET_RELS=()
  PLAN_REASONS=()

  while IFS= read -r -d '' src; do
    template_rel="${src#$TEMPLATE_DIR/}"
    target_rel="$(map_target_rel "$template_rel")"
    dest="$TARGET_DIR/$target_rel"

    if [[ -e "$dest" ]]; then
      if is_mergeable_overlay_target "$target_rel"; then
        if has_overlay_block "$dest" "$target_rel"; then
          append_plan_action "skip" "$template_rel" "$target_rel" "overlay already installed"
        else
          append_plan_action "merge" "$template_rel" "$target_rel" "merge-safe overlay"
        fi
      else
        append_plan_action "skip" "$template_rel" "$target_rel" "already exists"
      fi
    else
      append_plan_action "create" "$template_rel" "$target_rel" "new umbrella file"
    fi
  done < <(find "$TEMPLATE_DIR" -type f ! -name '.DS_Store' -print0 | sort -z)
}

apply_bootstrap_plan() {
  local index action template_rel target_rel src dest

  for index in "${!PLAN_ACTIONS[@]}"; do
    action="${PLAN_ACTIONS[$index]}"
    template_rel="${PLAN_TEMPLATE_RELS[$index]}"
    target_rel="${PLAN_TARGET_RELS[$index]}"
    src="$TEMPLATE_DIR/$template_rel"
    dest="$TARGET_DIR/$target_rel"

    case "$action" in
      create)
        mkdir -p "$(dirname "$dest")"
        render_template_to_file "$src" "$dest"
        ;;
      merge)
        mkdir -p "$(dirname "$dest")"
        append_overlay_block "$src" "$dest" "$target_rel"
        ;;
      skip)
        ;;
      *)
        echo "Unknown bootstrap action: $action" >&2
        exit 1
        ;;
    esac
  done
}

count_plan_actions() {
  local wanted="$1"
  local count=0
  local action

  for action in "${PLAN_ACTIONS[@]}"; do
    if [[ "$action" == "$wanted" ]]; then
      count=$((count + 1))
    fi
  done

  printf '%s' "$count"
}

write_manifest() {
  local index
  mkdir -p "$MANIFEST_DIR"
  {
    printf "# umbrella-coding bootstrap manifest\n"
    printf "timestamp\t%s\n" "$BOOTSTRAP_TS"
    printf "target\t%s\n" "$TARGET_DIR"
    printf "project\t%s\n" "$PROJECT_NAME"
    printf "planning_root\t%s\n" "$PLANNING_ROOT"
    printf "memory_root\t%s\n" "$MEMORY_ROOT"
    printf "docs_readme\t%s\n" "$DOCS_README_PATH"
    for index in "${!PLAN_ACTIONS[@]}"; do
      printf "%s\t%s\n" "${PLAN_ACTIONS[$index]}" "${PLAN_TARGET_RELS[$index]}"
    done
  } > "$MANIFEST_FILE"
}

print_text_plan() {
  local index

  cat <<EOF
Umbrella bootstrap ${DRY_RUN:+dry-run }plan

Target:
- $TARGET_DIR

Detected roots:
- planning candidates: $(format_candidate_list "${PLANNING_CANDIDATES[@]+"${PLANNING_CANDIDATES[@]}"}")
- memory candidates: $(format_candidate_list "${MEMORY_CANDIDATES[@]+"${MEMORY_CANDIDATES[@]}"}")

Resolved roots:
- planning_root: $PLANNING_ROOT
- memory_root: $MEMORY_ROOT
- docs_readme: $DOCS_README_PATH
EOF

  if [[ ${#WARNINGS[@]} -gt 0 ]]; then
    printf '\nWarnings:\n'
    for index in "${!WARNINGS[@]}"; do
      printf -- '- %s\n' "${WARNINGS[$index]}"
    done
  fi

  if [[ ${#BLOCKED[@]} -gt 0 ]]; then
    printf '\nBlocked items:\n'
    for index in "${!BLOCKED[@]}"; do
      printf -- '- %s\n' "${BLOCKED[$index]}"
    done
  fi

  printf '\nPlanned actions:\n'
  for index in "${!PLAN_ACTIONS[@]}"; do
    printf -- '- %s: %s' "${PLAN_ACTIONS[$index]}" "${PLAN_TARGET_RELS[$index]}"
    if [[ -n "${PLAN_REASONS[$index]}" ]]; then
      printf ' (%s)' "${PLAN_REASONS[$index]}"
    fi
    printf '\n'
  done

  cat <<EOF

Summary:
- create: $(count_plan_actions create)
- merge: $(count_plan_actions merge)
- skip: $(count_plan_actions skip)
- block: ${#BLOCKED[@]}
EOF
}

print_json_plan() {
  local index first

  printf '{\n'
  printf '  "target": "%s",\n' "$(json_escape "$TARGET_DIR")"
  printf '  "detected": {\n'
  printf '    "planning_candidates": ['
  first=1
  for index in "${!PLANNING_CANDIDATES[@]}"; do
    if [[ $first -eq 0 ]]; then
      printf ', '
    fi
    first=0
    printf '"%s"' "$(json_escape "${PLANNING_CANDIDATES[$index]}")"
  done
  printf '],\n'
  printf '    "memory_candidates": ['
  first=1
  for index in "${!MEMORY_CANDIDATES[@]}"; do
    if [[ $first -eq 0 ]]; then
      printf ', '
    fi
    first=0
    printf '"%s"' "$(json_escape "${MEMORY_CANDIDATES[$index]}")"
  done
  printf ']\n'
  printf '  },\n'
  printf '  "resolved": {\n'
  printf '    "planning_root": "%s",\n' "$(json_escape "$PLANNING_ROOT")"
  printf '    "memory_root": "%s",\n' "$(json_escape "$MEMORY_ROOT")"
  printf '    "docs_readme": "%s"\n' "$(json_escape "$DOCS_README_PATH")"
  printf '  },\n'
  printf '  "actions": [\n'
  first=1
  for index in "${!PLAN_ACTIONS[@]}"; do
    if [[ $first -eq 0 ]]; then
      printf ',\n'
    fi
    first=0
    printf '    { "type": "%s", "path": "%s", "reason": "%s" }' \
      "$(json_escape "${PLAN_ACTIONS[$index]}")" \
      "$(json_escape "${PLAN_TARGET_RELS[$index]}")" \
      "$(json_escape "${PLAN_REASONS[$index]}")"
  done
  printf '\n  ],\n'
  printf '  "warnings": ['
  first=1
  for index in "${!WARNINGS[@]}"; do
    if [[ $first -eq 0 ]]; then
      printf ', '
    fi
    first=0
    printf '"%s"' "$(json_escape "${WARNINGS[$index]}")"
  done
  printf '],\n'
  printf '  "blocked": ['
  first=1
  for index in "${!BLOCKED[@]}"; do
    if [[ $first -eq 0 ]]; then
      printf ', '
    fi
    first=0
    printf '"%s"' "$(json_escape "${BLOCKED[$index]}")"
  done
  printf '],\n'
  printf '  "summary": {\n'
  printf '    "create": %s,\n' "$(count_plan_actions create)"
  printf '    "merge": %s,\n' "$(count_plan_actions merge)"
  printf '    "skip": %s,\n' "$(count_plan_actions skip)"
  printf '    "block": %s\n' "${#BLOCKED[@]}"
  printf '  }\n'
  printf '}\n'
}

render_plan() {
  case "$FORMAT" in
    json)
      print_json_plan
      ;;
    *)
      print_text_plan
      ;;
  esac
}

print_apply_summary() {
  local created_count merged_count skipped_count
  local index

  created_count="$(count_plan_actions create)"
  merged_count="$(count_plan_actions merge)"
  skipped_count="$(count_plan_actions skip)"

  cat <<EOF

Bootstrap complete for: $TARGET_DIR

Resolved roots:
  - planning_root: $PLANNING_ROOT
  - memory_root: $MEMORY_ROOT
  - docs_readme: $DOCS_README_PATH
EOF

  if [[ ${#WARNINGS[@]} -gt 0 ]]; then
    printf '\nWarnings:\n'
    for index in "${!WARNINGS[@]}"; do
      printf '  - %s\n' "${WARNINGS[$index]}"
    done
  fi

  if [[ "$created_count" -gt 0 ]]; then
    printf '\nCreated:\n'
    for index in "${!PLAN_ACTIONS[@]}"; do
      if [[ "${PLAN_ACTIONS[$index]}" == "create" ]]; then
        printf '  - %s\n' "${PLAN_TARGET_RELS[$index]}"
      fi
    done
  fi

  if [[ "$merged_count" -gt 0 ]]; then
    printf '\nMerged (overlay block appended, original content preserved):\n'
    for index in "${!PLAN_ACTIONS[@]}"; do
      if [[ "${PLAN_ACTIONS[$index]}" == "merge" ]]; then
        printf '  - %s\n' "${PLAN_TARGET_RELS[$index]}"
      fi
    done
  fi

  if [[ "$skipped_count" -gt 0 ]]; then
    printf '\nSkipped:\n'
    for index in "${!PLAN_ACTIONS[@]}"; do
      if [[ "${PLAN_ACTIONS[$index]}" == "skip" ]]; then
        printf '  - %s\n' "${PLAN_TARGET_RELS[$index]}"
      fi
    done
  fi

  cat <<EOF

Recommended next steps:
  1. Review AGENTS.md and customize the project contract.
  2. Review $PLANNING_ROOT/PROJECT.md, $PLANNING_ROOT/STATE.md, $PLANNING_ROOT/DECISIONS.md, and $PLANNING_ROOT/SCOPE.md.
  3. Confirm or infer the project profile and keep active scope and decisions explicit as the project evolves.
  4. Copy $GLOBAL_CONFIG_PATH to your global OpenCode config if you have not done a one-time setup yet.
  5. In OpenCode, run /connect and /models once to set your default cheap model.
  6. Start with a message like:
     "Understand this project, map the codebase, infer the project profile, update PROJECT and STATE, and tell me the source of truth."
  7. Review $MANIFEST_FILE for selected roots plus created/merged/skipped files.

If you also use Claude Code + OMC, keep the generated AGENTS.md, CLAUDE.md, $PLANNING_ROOT/, profiles/, and docs/verification-matrix.md as the shared project context.
EOF
}

main() {
  parse_args "$@"
  initialize_target
  resolve_paths
  build_bootstrap_plan

  if [[ "$DRY_RUN" -eq 1 ]]; then
    render_plan
    if [[ ${#BLOCKED[@]} -gt 0 ]]; then
      exit 1
    fi
    exit 0
  fi

  if [[ ${#BLOCKED[@]} -gt 0 ]]; then
    printf 'Bootstrap aborted due to blocked items:\n' >&2
    printf '  - %s\n' "${BLOCKED[@]}" >&2
    exit 1
  fi

  apply_bootstrap_plan
  write_manifest
  print_apply_summary
}

main "$@"
