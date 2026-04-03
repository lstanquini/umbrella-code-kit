# AGENTS.md - Delivery Contract (Lightweight)

Owner: Engineering  
Status: active  
Last reviewed: __PROJECT_NAME__ bootstrap  
Source of truth: yes

This file defines the minimum contract for technical work in this repository.
Goal: preserve context, quality, and continuity without slowing delivery down.

## Enterprise-like directive

Default to enterprise-like delivery discipline.

That means:

- avoid temporary fixes as the normal path
- preserve context in canonical files, not only in conversation
- make behavior changes traceable
- verify work before closing when verification is reasonably available
- add or update regression protection when behavior changes in a meaningful way
- prefer complete and durable outcomes over quick but brittle progress

The point is not ceremony.
The point is reliable delivery that can survive handoffs, restarts, and future maintenance.

## Project identity

- Project name: `__PROJECT_NAME__`
- Project root: `__PROJECT_ROOT__`
- Project profile: `general` until mapped, then refine to the most useful profile such as `backend-api`, `frontend-web`, `data-pipeline`, `automation`, `monorepo`, `backend-enterprise`, `frontend-complex`, `data-etl`, or `critical-automation`
- Nature: fill this section with the real project type and domain
- Main objective: replace this line with the business/technical objective of the project

## Source of truth

When there is conflict, prefer:

1. Executable code and production/runtime behavior
2. Database/schema or API contracts if they exist
3. `.planning/DECISIONS.md` and `.planning/SCOPE.md` when they exist
4. Canonical docs in `docs/`
5. Planning context in `.planning/`

## Startup protocol for the agent

Before making substantial changes:

1. Read `AGENTS.md`
2. Read `.planning/STATE.md`
3. Read `docs/README.md` if present
4. If the repo is unfamiliar, map the codebase before editing
5. Infer or confirm the project profile before choosing a verification path

## Session startup hint

When a new runtime session begins, the safest startup behavior is:

1. read `AGENTS.md`
2. read `.planning/STATE.md`
3. read `docs/README.md`
4. treat those files as the canonical operating context before acting

If the runtime did not automatically do that, the user should start the session with a short prompt that tells it to do so.
This is a session-start instruction, not a rule to repeat in every task prompt.

## Memory layer contract

If `docs/memory/` exists:

- treat it as a derived memory layer for durable principles and decisions
- use it to recover precedents, not to replace the canonical project contract
- update it only when a rule, decision, or reusable pattern becomes durable

If an optional shared cross-project memory exists, consult it only on explicit
triggers such as new-project setup, stack comparison, precedent lookup, or
maturity validation.

## Context discipline

- Load the smallest useful context that allows a safe decision.
- Prefer targeted search and targeted file reads over broad repository reads.
- Stop gathering context once the next safe action is clear.
- Trust explicit source-of-truth files more than giant summaries.
- Do not waste model attention on formatting when the real decision is still unresolved.

## Subagent coordination

- Keep one main agent as the visible entrypoint.
- Use hidden subagents only when they reduce ambiguity or improve verification quality.
- When calling a subagent, pass only the task, source-of-truth paths already read, likely change surface, open risk, and expected output.
- Expect compact, path-based returns from subagents, not essays.
- Keep final synthesis and responsibility in the main agent.

## Scope and decision contract

- Before making a structural decision, check whether it already exists in `.planning/DECISIONS.md`.
- If a previous decision exists, follow it unless there is a clear reason to change it.
- If a structural decision changes, record the new decision and its impact.
- If `.planning/SCOPE.md` exists, treat it as the active boundary for in-scope and out-of-scope work.
- If a request pushes beyond current scope, flag it before implementing.

## Change surface contract

- Before editing non-trivial work, declare the intended change surface.
- Also name what is expected to remain unchanged when that helps constrain regression risk.
- Use that declaration to guide verification and review.

## Long-horizon continuity

- For cross-cutting work, plan first and identify affected boundaries.
- Do not let a local exception silently become the new project standard.
- Record new standards or operating exceptions canonically when they matter.
- Leave enough trace in `.planning/` and docs that a fresh session can resume safely.

## Profile contract

- If the project profile is already explicit here or in `.planning/PROJECT.md`, use it.
- If it is not explicit, infer it during the first mapping pass and record it.
- Use `profiles/` and `docs/verification-matrix.md` as guidance for verification posture.
- For mixed repositories, choose the dominant profile and call out the secondary concerns.

## Scope lock

- Do not change business-critical rules without explicit confirmation.
- Do not rewrite large areas of the codebase without necessity.
- Prefer minimal, reversible changes.
- Preserve existing user changes and dirty worktrees.

## Documentation update contract

When changing code, update at least one canonical document when behavior or workflow changed:

1. `.planning/STATE.md`
2. `.planning/PROJECT.md`
3. `docs/README.md`
4. `docs/governance/DOC_REGISTRY.md`
5. a runbook or guide when operational behavior changes

## Verification contract

- Do not stop after edits if there is a reasonable verification step available.
- Prefer the smallest useful verification that still matches the project profile:
  - tests
  - lint
  - build
  - smoke
  - query/check script
  - dry-run
- When behavior changes meaningfully, add or update tests, checks, or evals if reasonably possible.
- Verification should help prevent regressions, not only prove local success once.
- If verification cannot be run, say so explicitly.

## Collaboration contract

- Be concise and path-based.
- Keep plans short and executable.
- Preserve continuity in `.planning/`.
- Treat missing context as a reason to map and document, not to guess.
