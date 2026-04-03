# Operating Model

## Goal

Make project startup feel close to "open folder and start talking" while preserving enterprise-like context, continuity, sane verification, and low-cost-default operation.

## What umbrella-coding is in practice

`umbrella-coding` is an installable operating kit.

It is meant to be applied onto another repository so that the target project gains:

- canonical context
- planning continuity
- low-friction startup
- predictable agent behavior
- profile-aware verification
- explicit cost posture for model usage

In that sense, it should be thought of more like a reusable framework or operational layer than like a standalone application.

## One-time machine setup

1. install OpenCode
2. configure a cheap default model globally
3. connect providers once
4. keep premium providers available only as fallback

## Per-project setup

Run `bootstrap.sh` in the root of any project.

That gives the project:

- a project contract
- minimal GSD memory
- a lightweight decisions log
- a lightweight active-scope file
- a documentation registry
- a local memory layer for durable principles and decisions
- project profiles and a verification matrix
- local prompts and subagents for OpenCode

## Scale presets for larger projects

Small profiles are enough for many repositories.
Long-running or larger projects often need stronger defaults.

umbrella-coding now includes additional presets for:

- `monorepo`
- `backend-enterprise`
- `frontend-complex`
- `data-etl`
- `critical-automation`

These are still lightweight profiles, not a different platform.
They exist to sharpen verification, continuity, and risk awareness when the project shape is more demanding.

## Session startup across runtimes

After installation, the safest cross-runtime habit is simple:

1. start the session by aligning to `AGENTS.md`, `.planning/STATE.md`, and `docs/README.md`
2. then let the runtime map or continue the project

In OpenCode, that alignment is closer to the default path.
In Claude Code, Codex, or other runtimes, a short first user prompt may still help force the same startup behavior.

This is a session-start alignment step, not a pattern to repeat in every prompt.

## Runtime behavior inside a bootstrapped project

The intended behavior is:

1. main agent reads `AGENTS.md`
2. main agent reads `.planning/STATE.md`
3. if a project profile is already explicit, it respects it
4. if the repo is unfamiliar, it uses the hidden `project-mapper`
5. if the profile is still unclear, it infers the dominant profile during mapping
6. it records the profile in `.planning/PROJECT.md`
7. if the work is risky, it plans first
8. after code changes, it uses the hidden `verifier`
9. for risky or doubtful changes, it uses the hidden `reviewer`
10. verification follows `docs/verification-matrix.md` plus the selected file in `profiles/`
11. before closing substantial work, it updates `STATE`

## Context discipline

umbrella-coding treats context like a budget.

The rule is:

- load the smallest useful context that allows a safe decision

That means:

- prefer targeted search over broad dumps
- stop gathering context once the next safe action is clear
- trust source-of-truth files more than generic summaries
- do not waste model attention on formatting when the real problem is still unresolved

The canonical reference for this posture is `docs/context-discipline.md`.

## Regression prevention

umbrella-coding treats regression prevention as part of delivery, not as optional cleanup.

That means:

- meaningful behavior changes should add or update tests, checks, smokes, or evals when reasonably possible
- verification should be chosen by project profile and risk surface
- a passing one-off command is not as strong as durable regression protection

The exact shape depends on the repository, but the intent stays constant:

- reduce the chance of silent breakage later

## Why the profile layer exists

Profiles are not meant to add ceremony.
They exist so the agent does not treat every repository the same way.

Examples:

- `backend-api` pushes the agent toward tests, endpoint or job smoke, and schema/auth risk awareness
- `frontend-web` pushes the agent toward build, typecheck, UI sanity, and accessibility awareness
- `data-pipeline` pushes the agent toward dry-runs, output sanity, and reconciliation thinking
- `automation` pushes the agent toward entrypoints, side effects, rerun safety, and dry-run behavior
- `general` is the safe default until the repository is better understood

## Agent coordination

umbrella-coding uses a small orchestration surface:

- one main agent
- one mapper
- one reviewer
- one verifier

The intent is not to simulate a giant agency.
The intent is to let the main agent stay clean while bounded subagents handle mapping, review, or validation.

The coordination rule is:

- hand off only the minimum useful context
- get back only the minimum actionable return
- keep responsibility for the final decision in the main agent

The canonical reference for this is `docs/agent-coordination.md`.

## Long-horizon continuity

Large projects fail slowly when continuity is weak.

That usually looks like:

- session restarts forgetting the last operating truth
- exceptions becoming new standards without being recorded
- cross-cutting changes drifting away from established patterns
- architectural changes happening in code before they happen in documents

umbrella-coding treats this as a delivery problem, not just a documentation problem.
The canonical reference for the guardrails is `docs/continuity-guardrails.md`.
In practice, the main operational files for that are `.planning/STATE.md`, `.planning/DECISIONS.md`, and `.planning/SCOPE.md`.

## Local memory and optional shared memory

Every bootstrapped project can keep a small local memory layer in `docs/memory/`
for principles, durable decisions, and a lightweight topic index.

That layer is meant to help:

- future session resume
- cross-project precedent extraction
- later adoption of optional shared memory without rewriting the project's docs

If a team later adopts a shared memory backend such as Postgres + `pgvector`,
umbrella-coding still expects the same rule:

- shared memory suggests precedents
- the current project decides
- the canonical source document confirms

Shared memory should stay optional and should only be consulted on explicit
triggers like new-project setup, stack comparison, precedent lookup, or
maturity validation.

## Cost posture and model routing

The intended operating rule is simple:

- cheap model on the normal path
- same cheap model again if the first pass only lacked context
- premium fallback only when ambiguity, repeated failure, or high-risk surface justifies it

The canonical reference for that decision is `docs/model-routing.md`.

## Runtime and harness awareness

The same model can behave differently depending on the runtime or harness wrapped around it.

That means umbrella-coding should not rely on hidden tool magic.
It should rely on:

- explicit shared context
- targeted retrieval
- source-of-truth discipline
- measurable verification
- compact handoffs between the main agent and subagents

The canonical reference for this is `docs/runtime-harness-awareness.md`.

## Evals as a maintenance tool

umbrella-coding does not use a heavyweight benchmark harness.
Instead, it keeps a small eval suite in `evals/` so the maintainer can periodically test:

- bootstrap safety
- profile inference quality
- profile-aware verification behavior
- context discipline
- subagent handoff discipline
- session resume quality
- cross-cutting change discipline
- regression protection over repeated rounds
- drift guard discipline
- cheap default versus premium fallback decisions
- runtime or harness differences on the same task

The goal is not leaderboard theater.
The goal is to notice quality drift before it turns into a worse daily experience.

## Example repositories as a teaching surface

The kit also includes generated example repositories in `examples/`.
They exist so the install result is inspectable without imagination.

The important rule is that examples are generated, not hand-maintained.
Use:

```bash
./scripts/regenerate-examples.sh
```

That keeps examples tangible without turning them into another source of silent drift.

## Validation and release posture

Before treating the kit as ready for broader reuse or release, run:

```bash
./scripts/validate-kit.sh
```

This is the minimum reliable maintainer gate. It checks:

- template drift
- bootstrap smoke on new and existing repositories
- example regeneration
- presence of release-surface artifacts

## New project flow

1. run bootstrap
2. ask the agent to structure the project
3. let it fill initial `PROJECT`, `ROADMAP`, and `REQUIREMENTS`
4. let it keep `general` until the repository shape becomes clearer, or set a more specific profile immediately if obvious

## Existing project flow

1. run bootstrap
2. ask the agent to map the codebase
3. ask it to infer the dominant profile if it is not already explicit
4. ask it to fill `PROJECT`, `STATE`, and source-of-truth docs
5. continue with real work

## Maintainer discipline inside umbrella-coding itself

Some files intentionally exist both in the repository root and in `templates/`.
When changing those mirrored runtime files, run:

```bash
./scripts/check-template-drift.sh
```

This keeps the installable kit honest and prevents silent divergence between how umbrella-coding behaves locally and what it installs elsewhere.

## Design choice

This kit is intentionally:

- additive
- low ceremony
- runtime-agnostic at the context level
- OpenCode-first at the local execution level
- profile-aware without becoming configuration-heavy
- context-disciplined instead of context-maximalist
- cheap by default, premium only by exception
- measurable enough to improve without becoming benchmark-heavy
- concrete enough to inspect through generated examples

It does not try to recreate all of OMC inside OpenCode.
It gives OpenCode enough structure to behave more consistently and keeps the project context compatible with Claude Code workflows when needed.
