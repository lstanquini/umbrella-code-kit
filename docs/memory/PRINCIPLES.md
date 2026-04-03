# PRINCIPLES

## PRI-001 — Shared context must survive sessions and runtimes

- Summary: project truth should live in canonical files, not in chat memory.
- Why it matters: long-running work needs safe restarts and clean handoffs.
- Sources:
  - `AGENTS.md`
  - `docs/operating-model.md`

## PRI-002 — Enterprise-like delivery beats convenient drift

- Summary: the default posture is durable, traceable delivery with verification
  proportional to risk.
- Why it matters: short-term shortcuts become long-term operating cost.
- Sources:
  - `AGENTS.md`
  - `README.md`

## PRI-003 — Shared memory is optional and always secondary

- Summary: cross-project memory may help recall precedents, but the current
  project's canonical docs remain the authority.
- Why it matters: memory should improve judgment, not create a competing truth.
- Sources:
  - `docs/shared-memory.md`
