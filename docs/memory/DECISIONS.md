# DECISIONS

## MEM-20260403-001 — umbrella-coding installs local memory by default

- Context: future projects should be able to become reusable sources of
  decisions and principles without requiring extra infrastructure.
- Decision: bootstrap includes a lightweight `docs/memory/` layer in every
  project by default.
- Trade-offs: a few more files in exchange for better long-horizon memory and
  easier future shared-memory adoption.
- Reuse rule: prefer local memory files first; add shared memory later only when
  cross-project recall becomes a real need.

## MEM-20260403-002 — Shared vector memory is optional and trigger-based

- Context: cross-project recall is useful, but automatic retrieval on every task
  would add noise and complexity.
- Decision: shared memory, if adopted, is consulted only on explicit triggers
  such as new-project setup, stack comparison, precedent lookup, or maturity
  validation.
- Trade-offs: slightly less automatic recall, but much better signal-to-noise.
- Reuse rule: shared memory should be an opt-in accelerator, not a default tax
  on every task.
