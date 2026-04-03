#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

pairs=(
  "CLAUDE.md|templates/CLAUDE.md"
  "opencode.jsonc|templates/opencode.jsonc"
  ".opencode/prompts/build.md|templates/.opencode/prompts/build.md"
  ".opencode/prompts/plan.md|templates/.opencode/prompts/plan.md"
  ".opencode/agents/project-mapper.md|templates/.opencode/agents/project-mapper.md"
  ".opencode/agents/reviewer.md|templates/.opencode/agents/reviewer.md"
  ".opencode/agents/verifier.md|templates/.opencode/agents/verifier.md"
  "docs/project-profiles.md|templates/docs/project-profiles.md"
  "docs/verification-matrix.md|templates/docs/verification-matrix.md"
  "docs/agent-coordination.md|templates/docs/agent-coordination.md"
  "docs/continuity-guardrails.md|templates/docs/continuity-guardrails.md"
  "docs/context-discipline.md|templates/docs/context-discipline.md"
  "docs/runtime-harness-awareness.md|templates/docs/runtime-harness-awareness.md"
  "profiles/general.md|templates/profiles/general.md"
  "profiles/backend-api.md|templates/profiles/backend-api.md"
  "profiles/frontend-web.md|templates/profiles/frontend-web.md"
  "profiles/data-pipeline.md|templates/profiles/data-pipeline.md"
  "profiles/automation.md|templates/profiles/automation.md"
  "profiles/monorepo.md|templates/profiles/monorepo.md"
  "profiles/backend-enterprise.md|templates/profiles/backend-enterprise.md"
  "profiles/frontend-complex.md|templates/profiles/frontend-complex.md"
  "profiles/data-etl.md|templates/profiles/data-etl.md"
  "profiles/critical-automation.md|templates/profiles/critical-automation.md"
)

failures=0

for pair in "${pairs[@]}"; do
  root_file="${pair%%|*}"
  template_file="${pair##*|}"

  if ! diff -u "$root_file" "$template_file" >/tmp/umbrella-drift.diff.$$; then
    echo "Drift detected between $root_file and $template_file"
    cat /tmp/umbrella-drift.diff.$$
    failures=1
  fi
  rm -f /tmp/umbrella-drift.diff.$$
done

if [[ "$failures" -ne 0 ]]; then
  exit 1
fi

echo "No template drift detected."
