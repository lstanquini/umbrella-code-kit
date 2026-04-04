# Runtime Parity

This document records the current support posture of umbrella-coding across runtimes.

The goal is not perfect parity theater.
The goal is to be honest about what is strong, what is partial, and what is intentionally out of scope.

This document answers runtime support posture.
For shared-vs-runtime-local file boundaries and workflow rules, use `docs/multi-runtime-compatibility.md`.

## Core rule

umbrella-coding aims for shared context parity first, not feature parity first.

That means the priority order is:

1. shared project contract
2. shared state and planning continuity
3. shared verification and context discipline
4. runtime-specific convenience

## Current runtime posture

### OpenCode

Status: strong primary path

What is strong:

- local prompts
- hidden subagents
- OpenCode-specific config surface
- direct day-to-day workflow
- examples and validation aligned to this runtime

What is partial:

- no deeper runtime-specific presets beyond the current example config
- no large matrix of alternative OpenCode operating modes yet

### Claude Code / OMC compatibility

Status: compatible shared-context path

What is strong:

- shared contract via `AGENTS.md`
- compatibility surface via `CLAUDE.md`
- GSD-style continuity via the selected planning root (default `.planning/`)
- most conceptual operating rules transfer cleanly

What is partial:

- umbrella-coding does not attempt to reproduce Claude Code internals
- hidden subagent behavior is defined primarily through the OpenCode local surface
- some runtime affordances remain conceptual compatibility rather than exact behavioral parity

### Other runtimes

Status: not a first-class target yet

What is true:

- the core documents should still help
- adapters are intentionally thin or absent
- support should not be implied without an explicit adapter or validation path

## Deliberate non-goals

umbrella-coding does not currently aim to provide:

- a custom harness or runtime
- hook parity across tools
- plugin-system parity across tools
- one-to-one command parity across tools
- identical UX across all runtimes

Those may become future choices, but they are not current promises.

## Maintenance rule

If runtime support changes in a meaningful way, update this document.

Examples:

- a runtime becomes first-class
- a compatibility claim becomes weaker or stronger
- a new adapter is added
- a previously partial behavior becomes validated
