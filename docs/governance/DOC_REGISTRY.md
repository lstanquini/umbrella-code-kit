# Documentation Registry

Owner: umbrella-coding
Status: active
Last reviewed: 2026-04-04

| Path | Status | Scope | Notes |
|---|---|---|---|
| `README.md` | canonical | Overview and quick start | Entry point for the project |
| `AGENTS.md` | canonical | Delivery contract | Primary repository contract |
| `CLAUDE.md` | compatibility | Claude/OMC compatibility | Must remain thin and aligned with AGENTS |
| `CHANGELOG.md` | canonical | Release history | Lightweight release tracking |
| `docs/README.md` | canonical | Documentation hub | Canonical index |
| `docs/operating-model.md` | canonical | Runtime and workflow model | Explains practical use |
| `docs/shared-memory.md` | canonical | Optional shared-memory policy | Defines local-vs-shared memory boundaries |
| `docs/memory/README.md` | canonical | Memory layer entrypoint | Explains derived local memory |
| `docs/memory/PRINCIPLES.md` | canonical | Durable project principles | Cross-project reusable rules |
| `docs/memory/DECISIONS.md` | canonical | Durable project decisions | Reusable structural precedents |
| `docs/memory/MEMORY_INDEX.md` | canonical | Topic recall index | Lightweight memory retrieval map |
| `docs/core-vs-adapters.md` | canonical | Kit architecture boundary | Separates invariant kit logic from runtime-specific adapters |
| `docs/continuity-guardrails.md` | canonical | Long-horizon discipline | Keeps multi-month projects aligned, traceable, and hard to drift |
| `docs/jummp-pattern.md` | canonical | Structural reference | Explains what is borrowed from Jummp |
| `docs/project-profiles.md` | canonical | Project typing guidance | Explains how profiles are chosen and used |
| `docs/verification-matrix.md` | canonical | Verification posture | Maps each profile to default close-out checks |
| `docs/agent-coordination.md` | canonical | Subagent handoff discipline | Keeps mapper, reviewer, and verifier coordination light and explicit |
| `docs/model-routing.md` | canonical | Cost and escalation posture | Cheap-default routing and premium fallback rules |
| `docs/context-discipline.md` | canonical | Retrieval discipline | Keeps context focused and source-of-truth driven |
| `docs/runtime-harness-awareness.md` | canonical | Runtime awareness | Explains same-model differences across runtimes |
| `docs/runtime-parity.md` | canonical | Runtime support map | Records current runtime support, partial areas, and deliberate gaps |
| `docs/multi-runtime-compatibility.md` | canonical | Cross-runtime discipline | Shared versus runtime-local context rules |
| `docs/release-checklist.md` | canonical | Release gate | Final release checklist for the kit |
| `evals/README.md` | canonical | Eval operating note | Explains why and how lightweight evals are used |
| `evals/tasks/` | canonical | Eval tasks | Repeatable quality checks for the kit |
| `evals/scorecards/` | canonical | Eval recording | Templates for comparing runs and models |
| `examples/README.md` | canonical | Example guide | Explains generated example repositories |
| `examples/` | canonical | Example repos | Tangible generated outputs of the kit |
| `profiles/` | canonical | Profile guidance | Lightweight guidance by project type |
| `.planning/PROJECT.md` | canonical | Live identity | What umbrella-coding is |
| `.planning/STATE.md` | canonical | Live control state | Current truth, next safe step, baseline, and open risks |
| `.planning/DECISIONS.md` | canonical | Decision log | Lightweight structural decision history |
| `.planning/SCOPE.md` | canonical | Phase scope | Current in-scope and out-of-scope boundary |
| `.planning/ROADMAP.md` | canonical | Evolution path | What comes next |
| `.planning/REQUIREMENTS.md` | canonical | Requirements | Traceable quality bar |
| `templates/` | canonical | Bootstrap artifacts | The actual reusable kit |
| `bootstrap.sh` | canonical | Bootstrap entrypoint | Must stay low-friction |
| `scripts/check-template-drift.sh` | canonical | Maintainer guard | Prevents silent divergence between root and template runtime files |
| `scripts/regenerate-examples.sh` | canonical | Example maintainer tool | Rebuilds example repositories from the current kit |
| `scripts/validate-kit.sh` | canonical | Release validation | Runs the minimum reliable validation suite |
| `global/opencode.global.example.jsonc` | reference | Global runtime example | One-time OpenCode setup guidance |
