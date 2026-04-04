# Project State

## Delivery Status

- Lifecycle: `v1 complete`
- Current phase: controlled adoption hardening and publication polish
- Confidence: release validation passing
- Last activity: 2026-04-04 - clarified the `STATE.md` contract, aligned runtime prompts to canonical continuity roots, strengthened monorepo verification guidance, and added manifest-guided rollback assistance

## Canonical Continuity

- Planning root: `.planning/`
- Memory root: `docs/memory/`
- Docs hub: `docs/README.md`
- Active scope: `.planning/SCOPE.md`
- Decision log: `.planning/DECISIONS.md`

## Current Truth

- bootstrap supports both empty directories and existing repositories
- bootstrap can adopt compatible continuity roots instead of forcing a parallel `.planning/`
- bootstrap can expose the real installation plan with `--dry-run` and `--format=json` before any write
- bootstrap now ships with manifest-guided rollback assistance for created files
- the current maintainer baseline still passes drift and release validation

## Next Safe Step

- run a controlled dry-run against one mature external repository
- inspect the chosen roots, planned actions, and rollback path before broader adoption
- record any remaining friction as generic kit improvements, not project-specific special cases

## Regression Baseline

- `./scripts/check-template-drift.sh`: passing
- `./scripts/validate-kit.sh`: passing

## Open Risks

- runtime support remains intentionally asymmetric: OpenCode-first, Claude/OMC compatibility second
- documentation breadth still needs periodic editorial pruning to avoid overlap or process theater
- rollback assistance removes created files only; merged overlay cleanup remains manual by design

## Pending Updates

- optional: collect field evidence from one or more mature repositories using root adoption and dry-run
- optional: add explicit installation modes once more real adoption evidence exists
- optional: add more example repositories for other profiles
- optional: package umbrella-coding for distribution outside the current filesystem

## Blockers

- none recorded
