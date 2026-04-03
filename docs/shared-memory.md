# Shared Memory

## Goal

Define how projects may use an optional shared memory layer without replacing
the canonical local project context.

## Core rule

Shared memory suggests precedents.
The current project decides.
The canonical project document confirms.

## What stays local and canonical

These should remain in files inside the current repository:

- `AGENTS.md`
- `.planning/STATE.md`
- `.planning/DECISIONS.md`
- `.planning/SCOPE.md`
- `docs/README.md`
- `docs/governance/DOC_REGISTRY.md`

## What can go to shared memory

Only durable, cross-project knowledge:

- operating principles
- architectural decisions
- reusable patterns
- anti-patterns
- runbook summaries
- release and validation precedents

## What should not go there

- live sprint/task state
- working scratch notes
- secrets or sensitive customer data
- full code dumps
- raw conversation logs
- project-specific scope boundaries still in flux

## Recommended minimal posture

1. every project keeps a local `docs/memory/` layer
2. shared memory is optional, not required for bootstrap
3. if shared memory exists, use it only on explicit triggers

## Explicit triggers for consultation

Use shared memory only when at least one of these is true:

1. starting a new project
2. comparing stack or architecture options
3. validating project maturity or release posture
4. asking whether a similar decision was already made in another project
5. trying to recover a reusable precedent or anti-pattern across projects

Do not query shared memory automatically for every normal coding task.

## Storage guidance

If a team wants vector retrieval, prefer a lightweight setup such as
Postgres plus `pgvector`.

Recommended shape:

- local project files remain canonical
- shared memory stores only distilled summaries with metadata
- each record keeps a source path and enough metadata to detect staleness

## Suggested metadata

- `project`
- `memory_type`
- `domain`
- `status`
- `title`
- `summary`
- `source_path`
- `content_hash`
- `embedding_model`
- `embedded_at`

## Adoption guidance

Do not start with a vector database just because it is available.
Start when there is already enough cross-project memory worth retrieving and
when repeated re-litigation across repositories is visible.
