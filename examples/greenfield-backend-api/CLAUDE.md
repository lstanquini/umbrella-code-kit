# CLAUDE.md

This project uses `AGENTS.md` plus the selected planning root as the canonical continuity context.

## Read first

1. `AGENTS.md`
2. `.planning/STATE.md`
3. `docs/README.md`
4. if explicit, the current project profile in `AGENTS.md` or `.planning/PROJECT.md`
5. if `.umbrella/install-manifest.tsv` exists and records a different compatible `planning_root`, follow that root for `STATE.md`, `PROJECT.md`, `DECISIONS.md`, and `SCOPE.md`

## Session-start note

If a fresh Claude Code or OMC session seems cold, the recommended first user message is:

`Read AGENTS.md, .planning/STATE.md, and docs/README.md first. If .umbrella/install-manifest.tsv points to a different planning_root, use that root instead. Treat them as the canonical operating context before acting.`

This is meant to align the session once at startup.
It is not meant to be repeated in every task prompt.

## Expected behavior

- understand the codebase before editing
- plan when the task is non-trivial
- respect or infer the dominant project profile
- verify with profile-aware checks
- update project memory before closing substantial work

## Compatibility note

This file exists mainly for Claude Code / OMC compatibility.
The real delivery contract stays in `AGENTS.md`.
OpenCode-local behavior stays in `opencode.jsonc` and `.opencode/`.
