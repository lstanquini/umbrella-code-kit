# CLAUDE.md

This project uses `AGENTS.md` plus `.planning/` as the canonical context.

## Read first

1. `AGENTS.md`
2. `.planning/STATE.md`
3. `docs/README.md`
4. if explicit, the current project profile in `AGENTS.md` or `.planning/PROJECT.md`

## Session-start note

If a fresh Claude Code or OMC session seems cold, the recommended first user message is:

`Read AGENTS.md, .planning/STATE.md, and docs/README.md first. Use them as the canonical operating context before acting.`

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
