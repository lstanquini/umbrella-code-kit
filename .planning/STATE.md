# Project State

## Current Focus

v1 complete and phase-5 large-project hardening complete. The next work is optional release polish, broader examples, or distribution strategy, not missing foundation.

## Current Position

- Status: v1 complete with post-v1 hardening for context discipline, runtime awareness, subagent coordination, and large-project continuity discipline
- Last activity: 2026-04-04 - added a real bootstrap planning phase plus `--dry-run` and `--format=json` so adoption can be inspected before any write
- Resume point: if work resumes, the next practical step is a controlled dry-run against a mature repository outside the synthetic validation suite

## Regression Baseline

- `./scripts/check-template-drift.sh`: passing
- `./scripts/validate-kit.sh`: passing

## Pending Todos

- optional: add more example repositories for other profiles
- optional: publish runtime-specific preset examples beyond the current global OpenCode example
- optional: package umbrella-coding for distribution outside the current filesystem
- optional: collect real scorecards comparing runtimes on the same tasks
- optional: observe whether any new subagent is justified before expanding the coordination surface
- optional: evaluate whether `docs/multi-runtime-compatibility.md` and `docs/runtime-parity.md` should be merged if their overlap grows beyond today's acceptable level
- optional: collect evidence from one or more real large projects using the new scale presets and continuity evals

## Blockers

- none recorded
