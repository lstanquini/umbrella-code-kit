# umbrella-coding

## What This Is

A reusable installable kit for making new or existing repositories agent-friendly with canonical context, planning memory, low-friction bootstrap, and enterprise-like delivery discipline.

## Core Value

Make it easy to open a folder, install a strong operating pattern, and continue work with almost immediate context instead of rebuilding process and memory from scratch in every repository.

## Delivery Posture

Enterprise-like by default.

That means the kit should help agents avoid temporary-fix behavior, preserve context durably, and close work with enough structure that a different person or runtime can continue safely later.
It should also bias toward strong regression prevention through tests, checks, smokes, or evals whenever behavior changes meaningfully.

## Current Reality

- The repository contains a working bootstrap kit for OpenCode-first workflows.
- It supports both empty directories and existing repositories without overwriting canonical files.
- It ships with project profiles and a verification matrix so the agent can adapt to different repository types with less manual steering.
- It ships with lightweight evals and explicit cheap-default model routing guidance.
- It ships with multi-runtime compatibility guidance, generated example repositories, and a release validation surface.
- It now also hardens context discipline and runtime/harness awareness so prompts and agents waste less context and depend less on hidden tool behavior.
- It now includes a light coordination contract for hidden subagents so mapping, review, and verification stay compact and explicit.
- It now documents the boundary between the reusable core and runtime-specific adapters, plus the current parity or gap posture by runtime.
- It now includes stronger scale presets, continuity guardrails, and evals for long-running project behavior.
- It is positioned primarily as a reusable installable operating layer, not as a standalone product application.
- It treats durable delivery and context retention as first-class requirements, not as optional polish.

## Constraints

- Startup must remain fast and simple.
- The kit must work for different project types.
- It must remain useful even when the user switches between OpenCode and Claude Code style workflows.
- It should prefer cheap/default-safe operation over premium-by-default behavior.
- Reusable docs that also live in `templates/` need drift protection.
- Evals must stay light enough to be run manually without ceremony.
- Example repositories must be generated and refreshable, not hand-maintained drift magnets.
- Context guidance must stay operational, not philosophical.
- Coordination guidance must stay light enough to help without becoming a framework inside the framework.
- Runtime support must stay explicit enough that compatibility is not overstated.
- Regression protection should stay strong enough to prevent silent breakage as the kit evolves.
- Large-project hardening should improve multi-month delivery without making small projects painful.

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Use OpenCode as the primary runtime | Keep the main path open and cheap | Active |
| Keep shared context compatible with Claude Code / OMC | Preserve flexibility across runtimes | Active |
| Use the Jummp pattern as structural inspiration, not as a dependency | Reuse what already works without copying domain specifics | Active |
| Support both new and existing repos from the same bootstrap | Low friction is a product requirement | Active |
| Treat umbrella-coding as an installable operating kit, not a traditional product app | Align the repo with its real job | Active |
| Infer a project profile when it is not explicit and use it to drive verification posture | Reduce manual steering without adding heavy configuration | Active |
| Keep mirrored runtime files checked for drift | Prevent root/template divergence from becoming silent breakage | Active |
| Keep one cheap default model and escalate to premium only by exception | Preserve cost discipline without losing a high-quality escape hatch | Active |
| Use lightweight eval tasks instead of a heavyweight benchmark framework | Keep measurement real enough to help and light enough to be used | Active |
| Generate example repositories from scripts instead of maintaining them manually | Reduce release debt and keep examples refreshable | Active |
| Treat validation and release checklist as first-class maintainer tooling | Prevent quality drift before reuse or release | Active |
| Treat context as a budget and runtime as a variable, not a constant | Reduce wasted attention and improve portability across tools | Active |
| Keep subagent coordination explicit and compact | Improve orchestration without turning the kit into a heavyweight agency system | Active |
| Keep core-vs-adapter boundaries and runtime parity explicit | Preserve clarity as multi-runtime support grows without forcing a refactor | Active |
| Treat regression prevention as a first-class delivery requirement | Keep behavior changes protected by tests, checks, smokes, or evals when feasible | Active |
| Add scale presets and continuity guardrails without changing the low-friction core | Support larger projects and longer timelines while preserving the kit's simplicity | Active |
