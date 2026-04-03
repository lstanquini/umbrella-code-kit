# Shared Memory

## Goal

Define how this project may use an optional shared memory layer without
replacing the canonical local project context.

## Core rule

Shared memory suggests precedents.
The current project decides.
The canonical project document confirms.

## What stays local and canonical

- `AGENTS.md`
- `.planning/STATE.md`
- `.planning/DECISIONS.md`
- `.planning/SCOPE.md`
- `docs/README.md`
- `docs/governance/DOC_REGISTRY.md`

## What can go to shared memory

- operating principles
- architectural decisions
- reusable patterns
- anti-patterns
- runbook summaries
- release and validation precedents

## What should not go there

- live sprint or task state
- working scratch notes
- secrets or sensitive customer data
- full code dumps
- raw conversation logs

## Explicit triggers for consultation

Use shared memory only when at least one of these is true:

1. starting a new project
2. comparing stack or architecture options
3. validating project maturity or release posture
4. asking whether a similar decision was already made in another project
5. trying to recover a reusable precedent or anti-pattern across projects

Do not query shared memory automatically for every normal coding task.
