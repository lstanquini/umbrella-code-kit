# Decisions

## 2026-04-03: umbrella-coding is an installable operating kit, not a runtime clone
- Context: the project needed a durable identity and a clear scope
- Decision: keep umbrella-coding as a lightweight installable kit instead of recreating Claude Code internals
- Impact: low-friction bootstrap, shared context files, runtime adapters instead of custom harness work

## 2026-04-03: OpenCode is the primary runtime path
- Context: the kit needed one strong default path
- Decision: treat OpenCode as the primary runtime and Claude/OMC as a compatibility path
- Impact: `.opencode/` stays first-class while shared context remains runtime-agnostic

## 2026-04-03: Enterprise-like delivery and regression prevention are first-class
- Context: the kit is meant for long-running, serious projects
- Decision: bias toward canonical context, strong verification, and durable regression protection
- Impact: AGENTS, prompts, evals, and docs all reinforce continuity and verification discipline
