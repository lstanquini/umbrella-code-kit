# Documentation Hub

Owner: umbrella-coding
Status: active
Source of truth: yes

This file is the entry point for canonical documentation in this repository.

## Canonical docs

- `AGENTS.md`
- `.planning/PROJECT.md`
- `.planning/STATE.md`
- `.planning/DECISIONS.md`
- `.planning/SCOPE.md`
- `.planning/ROADMAP.md`
- `.planning/REQUIREMENTS.md`
- `docs/governance/DOC_REGISTRY.md`
- `docs/operating-model.md`
- `docs/shared-memory.md`
- `docs/memory/README.md`
- `docs/memory/PRINCIPLES.md`
- `docs/memory/DECISIONS.md`
- `docs/memory/MEMORY_INDEX.md`
- `docs/core-vs-adapters.md`
- `docs/continuity-guardrails.md`
- `docs/jummp-pattern.md`
- `docs/project-profiles.md`
- `docs/verification-matrix.md`
- `docs/agent-coordination.md`
- `docs/model-routing.md`
- `docs/context-discipline.md`
- `docs/runtime-harness-awareness.md`
- `docs/runtime-parity.md`
- `docs/multi-runtime-compatibility.md`
- `docs/release-checklist.md`
- `evals/README.md`
- `examples/README.md`
- `profiles/`

## Rules

- Keep the kit low-friction.
- Prefer additive changes over rewrites.
- Any behavior change in bootstrap or templates should update at least one canonical doc.
- `STATE.md` is the canonical control file for current truth, next safe step, known baseline, and live risks; keep its headings stable and scannable.
- In a freshly bootstrapped project, `docs/memory/` starts as sparse seed context, not as established project memory.
- Reusable runtime files that are mirrored into `templates/` must be checked for drift before closing major edits.
- Cost posture changes should update `docs/model-routing.md`.
- Context-discipline changes should update `docs/context-discipline.md` or the prompts.
- Runtime-awareness changes should update `docs/runtime-harness-awareness.md`.
- Runtime support or compatibility changes should update `docs/runtime-parity.md`.
- Long-horizon discipline changes should update `docs/continuity-guardrails.md`, the prompts, or both.
- Coordination changes should update `docs/agent-coordination.md` or the prompts.
- Eval posture changes should update `evals/` and the matching canonical docs.
- Example and release-surface changes should update `examples/`, `docs/release-checklist.md`, or both.
