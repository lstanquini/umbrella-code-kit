#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

./scripts/check-template-drift.sh
./scripts/regenerate-examples.sh >/dev/null

empty_dir="$(mktemp -d /tmp/umbrella-validate-empty-XXXXXX)"
existing_dir="$(mktemp -d /tmp/umbrella-validate-existing-XXXXXX)"
structured_dir="$(mktemp -d /tmp/umbrella-validate-structured-XXXXXX)"
rollback_dir="$(mktemp -d /tmp/umbrella-validate-rollback-XXXXXX)"
trap 'rm -rf "$empty_dir" "$existing_dir" "$structured_dir" "$rollback_dir"' EXIT

./bootstrap.sh "$empty_dir" >/dev/null
[[ -f "$empty_dir/AGENTS.md" ]]
[[ -f "$empty_dir/docs/verification-matrix.md" ]]
[[ -f "$empty_dir/docs/context-discipline.md" ]]
[[ -f "$empty_dir/docs/runtime-harness-awareness.md" ]]
[[ -f "$empty_dir/profiles/backend-api.md" ]]
[[ -f "$empty_dir/.umbrella/install-manifest.tsv" ]]
grep -q $'^create\tAGENTS.md$' "$empty_dir/.umbrella/install-manifest.tsv"

empty_dry_run="$(./bootstrap.sh --dry-run "$empty_dir")"
grep -q 'planning_root: .planning' <<<"$empty_dry_run"
grep -q 'memory_root: docs/memory' <<<"$empty_dry_run"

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
[[ -f "$existing_dir/.umbrella/install-manifest.tsv" ]]
grep -q $'^merge\tAGENTS.md$' "$existing_dir/.umbrella/install-manifest.tsv"
grep -q $'^merge\tdocs/README.md$' "$existing_dir/.umbrella/install-manifest.tsv"

mkdir -p "$structured_dir/docs/planning" "$structured_dir/docs/memory"
printf 'existing structured contract\n' > "$structured_dir/AGENTS.md"
printf '# Existing structured docs\n' > "$structured_dir/docs/README.md"
printf '# Existing memory root\n' > "$structured_dir/docs/memory/README.md"

structured_dry_run="$(./bootstrap.sh --dry-run "$structured_dir")"
grep -q 'planning_root: docs/planning' <<<"$structured_dry_run"
grep -q 'memory_root: docs/memory' <<<"$structured_dry_run"
grep -q 'merge: AGENTS.md' <<<"$structured_dry_run"
[[ ! -e "$structured_dir/.umbrella" ]]
[[ ! -e "$structured_dir/docs/context-discipline.md" ]]

structured_dry_run_json="$(./bootstrap.sh --dry-run --format=json "$structured_dir")"
grep -q '"planning_root": "docs/planning"' <<<"$structured_dry_run_json"
grep -q '"memory_root": "docs/memory"' <<<"$structured_dry_run_json"
grep -q '"type": "merge"' <<<"$structured_dry_run_json"

./bootstrap.sh "$structured_dir" >/dev/null

[[ ! -e "$structured_dir/.planning" ]]
[[ -f "$structured_dir/docs/planning/PROJECT.md" ]]
[[ -f "$structured_dir/docs/planning/STATE.md" ]]
[[ -f "$structured_dir/docs/planning/DECISIONS.md" ]]
[[ -f "$structured_dir/docs/memory/README.md" ]]
[[ -f "$structured_dir/.umbrella/install-manifest.tsv" ]]
grep -q $'^planning_root\tdocs/planning$' "$structured_dir/.umbrella/install-manifest.tsv"
grep -q $'^memory_root\tdocs/memory$' "$structured_dir/.umbrella/install-manifest.tsv"
grep -q 'docs/planning/STATE.md' "$structured_dir/AGENTS.md"
grep -q 'docs/memory/' "$structured_dir/AGENTS.md"

./bootstrap.sh "$structured_dir" >/dev/null
[[ "$(grep -c '^<!-- umbrella-coding:begin file=AGENTS.md -->$' "$structured_dir/AGENTS.md")" -eq 1 ]]
[[ "$(grep -c '^<!-- umbrella-coding:begin file=docs/README.md -->$' "$structured_dir/docs/README.md")" -eq 1 ]]
[[ "$(grep -c '^<!-- umbrella-coding:begin file=docs/memory/README.md -->$' "$structured_dir/docs/memory/README.md")" -eq 1 ]]

mkdir -p "$rollback_dir/docs"
printf 'rollback agents\n' > "$rollback_dir/AGENTS.md"
printf '# Rollback docs\n' > "$rollback_dir/docs/README.md"
./bootstrap.sh "$rollback_dir" >/dev/null

rollback_dry_run="$(./scripts/uninstall-from-manifest.sh --dry-run "$rollback_dir")"
grep -q 'Would remove created files:' <<<"$rollback_dry_run"
grep -q -- '- .planning/PROJECT.md' <<<"$rollback_dry_run"
[[ -f "$rollback_dir/.planning/PROJECT.md" ]]
[[ -f "$rollback_dir/.umbrella/install-manifest.tsv" ]]

./scripts/uninstall-from-manifest.sh "$rollback_dir" >/dev/null
[[ -f "$rollback_dir/AGENTS.md" ]]
[[ -f "$rollback_dir/docs/README.md" ]]
grep -q '^rollback agents$' "$rollback_dir/AGENTS.md"
grep -q '^# Rollback docs$' "$rollback_dir/docs/README.md"
[[ ! -e "$rollback_dir/.planning" ]]
[[ ! -e "$rollback_dir/.umbrella" ]]
[[ ! -e "$rollback_dir/docs/context-discipline.md" ]]

[[ -f "$ROOT_DIR/examples/greenfield-backend-api/.planning/PROJECT.md" ]]
[[ -f "$ROOT_DIR/examples/existing-automation-repo/.planning/PROJECT.md" ]]
[[ -f "$ROOT_DIR/docs/context-discipline.md" ]]
[[ -f "$ROOT_DIR/docs/runtime-harness-awareness.md" ]]
[[ -f "$ROOT_DIR/docs/multi-runtime-compatibility.md" ]]
[[ -f "$ROOT_DIR/docs/release-checklist.md" ]]
[[ -f "$ROOT_DIR/CHANGELOG.md" ]]
[[ -f "$ROOT_DIR/scripts/uninstall-from-manifest.sh" ]]

echo "umbrella-coding validation passed."
