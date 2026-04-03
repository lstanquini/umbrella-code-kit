# Core vs Adapters

umbrella-coding stays lightweight by separating what is intrinsic to the kit from what belongs to a specific runtime.

## Core

The core is the part that should remain valid even if the runtime changes.

Core includes:

- `AGENTS.md`
- `.planning/`
- `profiles/`
- `docs/verification-matrix.md`
- `docs/context-discipline.md`
- `docs/agent-coordination.md`
- `docs/model-routing.md`
- `evals/`

These are the stable operating rules of the kit:

- canonical context
- continuity
- profile-aware verification
- cheap-default discipline
- light orchestration
- evidence-driven improvement

## Adapters

Adapters are runtime-specific surfaces that help the core operate in a particular environment.

Current adapters include:

- `opencode.jsonc`
- `.opencode/`
- `CLAUDE.md`
- `global/opencode.global.example.jsonc`

Adapters may differ in:

- command shape
- local agent format
- settings surface
- invocation style
- runtime affordances

## Why this separation matters

This separation prevents two common mistakes:

1. treating a runtime-specific detail as if it were a core project rule
2. bloating the core every time a new runtime is considered

The practical effect is simple:

- improve the core rarely and deliberately
- improve adapters as needed without destabilizing the whole kit

## Design rule

If a change would still make sense with a different runtime tomorrow, it likely belongs in the core.

If a change only matters because one runtime formats prompts, discovers agents, or exposes settings differently, it likely belongs in an adapter.

## What this is not

This is not a call to split umbrella-coding into many packages or subsystems.
It is only a clarity rule so the kit can grow without silent coupling.
