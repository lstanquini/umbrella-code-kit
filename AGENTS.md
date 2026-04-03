# AGENTS.md - umbrella-coding

Owner: Engineering
Status: active
Last reviewed: 2026-04-03
Source of truth: yes

This repository defines an installable, reusable operating kit for agent-assisted projects.
Goal: let a user open a new or existing repository, apply a lightweight bootstrap, and start or continue work with strong context, continuity, verification, and low-cost-default operation.

## Enterprise-like directive

This kit should always bias toward enterprise-like delivery discipline.

That means:

- no temporary fix as the default path
- no silent loss of context
- no work that depends on chat memory alone
- no behavior change without a traceable source of truth
- no close-out without verification proportional to risk
- no meaningful code change without a serious attempt at regression protection
- no partial operating model when a complete one can be defined safely

The goal is not bureaucracy.
The goal is durable delivery: strong context, clean handoff, auditable decisions, and complete outcomes.

## Scope

This repository is responsible for:

- bootstrapping new repositories
- normalizing existing repositories
- installing canonical context and planning memory
- keeping OpenCode-first local agent behavior predictable
- preserving compatibility with Claude Code / OMC style context files when helpful
- shipping reusable project profiles and profile-aware verification guidance
- documenting cheap-default model routing and premium fallback discipline
- documenting context discipline and runtime/harness awareness
- documenting light subagent coordination and handoff discipline
- maintaining lightweight evals for the kit itself
- generating concrete example repositories
- providing a minimum release-validation surface for maintainers

This repository is not trying to recreate Claude Code internals.
It is a reusable operating layer, similar in spirit to what GSD provides for memory and process.

## Source of truth

When there is conflict inside this repository, prefer:

1. `AGENTS.md`
2. `.planning/STATE.md`
3. `.planning/DECISIONS.md` and `.planning/SCOPE.md` when they exist
4. `docs/README.md`
5. executable templates and scripts

## Session startup hint

When a new runtime session begins, the expected startup behavior is:

1. read `AGENTS.md`
2. read `.planning/STATE.md`
3. read `docs/README.md`
4. treat them as the canonical operating context before acting

If a runtime does not reliably do that on its own, use a short first message to force that alignment once at session start.
This is a startup alignment rule, not something to repeat inside every task prompt.

## Memory layer contract

If `docs/memory/` exists in a bootstrapped project:

- treat it as a derived memory layer for durable principles and decisions
- use it to recover precedents, not to replace the canonical project contract
- update it only when a rule, decision, or reusable pattern becomes durable

If an optional shared cross-project memory exists, consult it only on explicit
triggers such as new-project setup, stack comparison, precedent lookup, or
maturity validation.

## Delivery contract

When changing the kit, update at least one of:

- `.planning/STATE.md`
- `.planning/PROJECT.md`
- `docs/README.md`
- `docs/governance/DOC_REGISTRY.md`
- a guide/runbook if bootstrap or runtime behavior changed

If the change affects mirrored runtime files, also run `./scripts/check-template-drift.sh`.
If the change affects eval posture or model routing, update the matching docs in `docs/` or `evals/`.
If the change affects context discipline or runtime awareness, update the matching docs and prompts together.
If the change affects subagent coordination, update `docs/agent-coordination.md` and the matching prompts together.
If the change affects examples or release behavior, run `./scripts/validate-kit.sh`.
If the change affects local or shared memory posture, update `docs/shared-memory.md` and the matching template files.

## Design constraints

- low-friction startup is a core requirement
- support both new and existing repositories
- avoid heavyweight platform engineering before proving value
- keep defaults cheap and safe
- preserve compatibility with multiple runtimes through shared context files
- optimize for "open folder and begin" more than for feature breadth
- keep project profiles lightweight enough to help, not to trap mixed repositories
- keep evals simple enough that maintainers will actually run them
- keep examples generated, not hand-maintained drift magnets
- prefer focused context over maximal context
- prefer light coordination over agent proliferation
- preserve enterprise-like quality without turning the kit into process theater

## Profile contract

- If a project profile is already explicit in `AGENTS.md` or `.planning/PROJECT.md`, use it.
- If it is missing, infer it during the first mapping pass and record it.
- Use `profiles/` and `docs/verification-matrix.md` as guidance for verification posture, not as a replacement for the real source of truth.
- For mixed repositories, choose the dominant profile and say what secondary concerns still matter.

## Context contract

- Load the smallest useful context that allows a safe decision.
- Prefer targeted retrieval over broad repository dumps.
- Stop gathering context once the next safe action is clear.
- Trust source-of-truth files more than large summaries.
- Do not assume the same model will behave the same under every runtime or harness.

## Coordination contract

- Keep one main agent as the visible entrypoint.
- Use hidden subagents only when they remove ambiguity, improve verification, or reduce review risk.
- Hand off only the minimum useful context to a subagent.
- Expect a compact, actionable return from the subagent.
- Keep final synthesis and responsibility in the main agent.

## Scope and decision contract

- Before making a structural decision, check whether it already exists in `.planning/DECISIONS.md`.
- If a previous decision exists, follow it unless there is an explicit reason to change it.
- If a structural decision changes, record the new decision and its impact.
- If `.planning/SCOPE.md` exists, treat it as the active boundary for in-scope and out-of-scope work.
- If a request pushes beyond current scope, flag it before implementing.

## Change surface contract

- Before editing non-trivial work, declare the intended change surface.
- Also name what is expected to remain unchanged when that helps constrain regression risk.
- Use that declaration to guide verification and review.

## Model routing contract

- Default to a cheap model for the normal path.
- Keep premium models available only as fallback.
- Escalate to premium only when ambiguity, repeated failure, or high-risk change surface justifies it.
- Use eval evidence to decide whether the cheap default is still good enough.

## Verification contract

- bootstrap changes must be validated on an empty directory
- bootstrap changes must be validated on a directory with existing canonical files
- behavior changes must move with README and operating docs
- verification guidance must remain aligned between the repo root and `templates/`
- release-oriented changes should pass `./scripts/validate-kit.sh`
- meaningful behavior changes should add or update tests, checks, or evals when reasonably possible
- the goal of verification is not only local success, but regression prevention
