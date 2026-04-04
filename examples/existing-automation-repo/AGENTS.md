# AGENTS.md - existing-automation-repo

Owner: Operations Engineering
Status: active
Source of truth: yes

## Project identity

- Project name: `existing-automation-repo`
- Project profile: `automation`
- Main objective: synchronize partner status data safely

## Rules

- prefer dry-runs before real execution
- call out side effects explicitly
- preserve operational safety over speed


<!-- umbrella-coding:begin file=AGENTS.md -->
> Umbrella overlay block: this block was added by bootstrap without replacing existing project content.

## Umbrella Bootstrap Compatibility Layer

- Preserve the existing contract above as canonical for this repository.
- Additive umbrella runtime assets were installed (`.planning/`, `.opencode/`, `profiles/`, verification docs).
- For future sessions, prefer startup context from:
  1. `AGENTS.md`
  2. `.planning/STATE.md`
  3. `docs/README.md`
- Treat `.planning/` and `docs/memory/` as the umbrella-compatible continuity roots selected for this repository.
- Track installation actions in `.umbrella/install-manifest.tsv`.

<!-- umbrella-coding:end file=AGENTS.md -->
