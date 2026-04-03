# Requirements

## v1 Requirements

- [x] The repository has its own canonical identity and docs.
- [x] The bootstrap works for a new project.
- [x] The bootstrap works for an existing project without overwriting canonical files.
- [x] The kit provides AGENTS, planning memory, docs registry, and local OpenCode prompts.
- [x] The kit supports profiles for different project types.
- [x] The kit documents a lightweight verification matrix.
- [x] The kit includes a drift check for mirrored runtime files.
- [x] The kit includes simple eval tasks.
- [x] The kit documents cheap-default model routing and premium fallback guidance.
- [x] The kit documents multi-runtime compatibility.
- [x] The kit includes concrete generated example repositories.
- [x] The kit includes a release validation script and release checklist.

## Out of Scope for v1

- recreating Claude Code internals
- a heavyweight multi-agent platform
- premium-model-first routing
- packaging-specific distribution mechanics

## Phase 5 Requirements

- [x] The kit defines stronger presets for larger project shapes such as monorepos, enterprise backends, complex frontends, ETL-heavy data work, and critical automation.
- [x] The kit documents continuity guardrails for long-running projects so context and standards do not silently drift over months.
- [x] The kit includes evals that stress session resume quality, cross-cutting change discipline, and regression protection over repeated rounds.
- [x] The kit keeps those additions lightweight and additive instead of turning into a heavyweight platform rewrite.
