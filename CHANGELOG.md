# Changelog

## 0.1.5 - 2026-04-04

Continuity contract and safer adoption refinement.

Included in this update:

- `STATE.md` is now treated as a stable control file with explicit sections for current truth, next safe step, baseline, and open risks
- continuity docs, prompts, and Claude compatibility guidance now reinforce canonical planning roots more explicitly
- monorepo verification guidance now borrows persistence checks when schemas, migrations, generated clients, or policies are touched
- runtime support docs now distinguish support posture from shared-versus-runtime-local ownership more clearly
- rollback assistance now removes manifest-tracked created files without touching merged overlay content

## 0.1.4 - 2026-04-04

Predictable bootstrap planning before write.

Included in this update:

- bootstrap now builds a real execution plan before applying changes
- `--dry-run` shows the exact plan without writing files
- `--format=json` exposes the same plan in structured form for automation
- validation now verifies dry-run output and confirms that dry-run does not write target files

## 0.1.3 - 2026-04-04

Root-aware bootstrap hardening for existing repositories.

Included in this update:

- bootstrap now adopts compatible existing continuity roots instead of always forcing `.planning/`
- bootstrap now supports non-destructive overlay merge for selected canonical files (`AGENTS.md`, `docs/README.md`, and the selected memory-root files)
- existing content is preserved and umbrella additions are appended as managed, idempotent blocks
- bootstrap now writes `.umbrella/install-manifest.tsv` with the selected roots plus `created`, `merged`, and `skipped` entries
- planning and memory roots can also be overridden explicitly through `UMBRELLA_PLANNING_ROOT` and `UMBRELLA_MEMORY_ROOT`
- validation script now verifies root adoption, non-creation of parallel `.planning/`, manifest output, and rerun idempotence on existing repositories

## 0.1.2 - 2026-04-03

Publication readiness update.

Included in this update:

- clarified the release history around the local memory layer in `docs/memory/`
- recorded the shared-memory posture as optional, secondary, and trigger-based
- prepared the repository for low-friction public publishing

## 0.1.1 - 2026-04-03

Quality hardening release.

Included in this update:

- local memory layer in `docs/memory/` for durable principles, decisions, and recall
- shared-memory posture documented as optional and secondary to project-local truth
- stronger prompt rules for context discipline
- runtime and harness awareness guidance
- new docs for context discipline and runtime differences
- new eval tasks for context discipline and runtime comparison
- scorecard updates to capture context efficiency and runtime effects
- validation updated to include the new context/runtime docs

## 0.1.0 - 2026-04-03

Initial reusable umbrella-coding release candidate.

Included in this baseline:

- installable bootstrap for new and existing repositories
- shared AGENTS plus GSD-style planning context
- OpenCode-first local runtime with hidden subagents
- lightweight project profiles and profile-aware verification guidance
- template drift guard for mirrored runtime files
- cheap-default model routing guidance and premium fallback rules
- lightweight eval tasks and scorecards
- concrete generated example repositories
- release validation and release checklist
