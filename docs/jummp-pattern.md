# Jummp Pattern

umbrella-coding borrows the following structural patterns from Jummp:

- canonical `AGENTS.md` as lightweight delivery contract
- `docs/README.md` as documentation hub
- `docs/governance/DOC_REGISTRY.md` as documentation registry
- short, path-based documentation updates instead of broad rewrites
- source-of-truth discipline
- runbook mentality for operational work
- lightweight governance that still scales across multiple repositories

## What was intentionally not copied

- product-specific rules
- domain-specific documents
- heavyweight operational details that only make sense inside Jummp
- deep process that would make bootstrap feel heavy on day one

## Translation into umbrella-coding

Jummp gives the structural pattern.
GSD gives the live memory.
OpenCode gives the runtime.
Claude Code / OMC can reuse the same project context when needed.

On top of that, umbrella-coding adds a lightweight cross-project layer that Jummp does not need to solve directly:

- reusable project profiles
- a verification matrix by profile
- a drift guard for mirrored root/template runtime files

## Practical consequence

This means umbrella-coding is not trying to turn every project into Jummp.
It is using Jummp as a reference for how to keep source-of-truth, documentation, and continuity disciplined while still staying simple enough to install in minutes.
