# Multi-Runtime Compatibility

umbrella-coding is OpenCode-first, but it is intentionally designed so the same project can also be worked on from Claude Code and OMC-style workflows without fragmenting context.

This document governs shared-versus-runtime-local file ownership and workflow discipline.
For the current strength or weakness of each runtime path, use `docs/runtime-parity.md`.

## The basic rule

Keep project truth in shared context files.
Keep runtime-specific behavior in runtime-specific files.

## Shared files across runtimes

These should be treated as shared project context:

- `AGENTS.md`
- `.planning/PROJECT.md`
- `.planning/STATE.md`
- `.planning/ROADMAP.md`
- `.planning/REQUIREMENTS.md`
- `docs/README.md`
- `docs/governance/DOC_REGISTRY.md`
- `docs/context-discipline.md`
- `docs/runtime-harness-awareness.md`
- any project-specific canonical docs

These are the files that should survive runtime changes.

## OpenCode-specific files

These are local runtime files for OpenCode:

- `opencode.jsonc`
- `.opencode/`

They control how OpenCode behaves locally, but they are not the primary business or delivery contract.

## Claude Code / OMC compatibility files

These are compatibility files for Claude-like workflows:

- `CLAUDE.md`

The compatibility rule is simple:

- `CLAUDE.md` should never become a competing source of truth
- it should point back to `AGENTS.md`, `.planning/STATE.md`, and `docs/README.md`
- if there is conflict, shared project context wins

## Safe cross-runtime workflow

If you use more than one runtime on the same repository, keep this order:

1. update shared context first
2. keep runtime-local prompts/configs thin
3. avoid copying business rules into multiple runtime-specific files
4. let the runtime read from the shared source of truth instead of inventing its own memory

## What should stay shared

Keep these things runtime-agnostic:

- project identity
- current state
- roadmap
- requirements
- source-of-truth docs
- runbooks
- profile choice
- verification expectations
- context discipline rules
- runtime-awareness rules

## What can stay runtime-specific

These can differ by runtime without causing drift:

- prompt phrasing
- local command wrappers
- model configuration
- hidden subagent setup
- local UX and ergonomics

## Typical failure mode to avoid

The failure mode is not usually code.
It is context drift.

Examples:

- OpenCode learns one version of the project rules in `AGENTS.md`
- Claude Code learns another version from an overgrown `CLAUDE.md`
- nobody notices until the agent starts behaving inconsistently

umbrella-coding avoids this by keeping `CLAUDE.md` intentionally thin and making `AGENTS.md` plus the selected planning root the real contract.

## Recommended policy

If you change project behavior, update shared context.
If you change runtime ergonomics, update runtime-local files.
If you are unsure which it is, prefer updating shared context first.
