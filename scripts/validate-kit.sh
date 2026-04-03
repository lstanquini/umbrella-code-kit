#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

./scripts/check-template-drift.sh
./scripts/regenerate-examples.sh >/dev/null

empty_dir="$(mktemp -d /tmp/umbrella-validate-empty-XXXXXX)"
existing_dir="$(mktemp -d /tmp/umbrella-validate-existing-XXXXXX)"
trap 'rm -rf "$empty_dir" "$existing_dir"' EXIT

./bootstrap.sh "$empty_dir" >/dev/null
[[ -f "$empty_dir/AGENTS.md" ]]
[[ -f "$empty_dir/docs/verification-matrix.md" ]]
[[ -f "$empty_dir/docs/context-discipline.md" ]]
[[ -f "$empty_dir/docs/runtime-harness-awareness.md" ]]
[[ -f "$empty_dir/profiles/backend-api.md" ]]

mkdir -p "$existing_dir/docs"
printf 'preexisting agents\n' > "$existing_dir/AGENTS.md"
printf '# Existing docs\n' > "$existing_dir/docs/README.md"
./bootstrap.sh "$existing_dir" >/dev/null

grep -q '^preexisting agents$' "$existing_dir/AGENTS.md"
grep -q '^# Existing docs$' "$existing_dir/docs/README.md"
[[ -f "$existing_dir/.planning/PROJECT.md" ]]
[[ -f "$existing_dir/profiles/automation.md" ]]
[[ -f "$existing_dir/docs/context-discipline.md" ]]
[[ -f "$existing_dir/docs/runtime-harness-awareness.md" ]]

[[ -f "$ROOT_DIR/examples/greenfield-backend-api/.planning/PROJECT.md" ]]
[[ -f "$ROOT_DIR/examples/existing-automation-repo/.planning/PROJECT.md" ]]
[[ -f "$ROOT_DIR/docs/context-discipline.md" ]]
[[ -f "$ROOT_DIR/docs/runtime-harness-awareness.md" ]]
[[ -f "$ROOT_DIR/docs/multi-runtime-compatibility.md" ]]
[[ -f "$ROOT_DIR/docs/release-checklist.md" ]]
[[ -f "$ROOT_DIR/CHANGELOG.md" ]]

echo "umbrella-coding validation passed."
