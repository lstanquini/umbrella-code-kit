# Agent Coordination

umbrella-coding uses a main agent plus a small set of hidden subagents.
The goal is to improve focus and verification without turning the kit into a heavy orchestration framework.

## Core rule

Use subagents to narrow work, not to multiply ceremony.

## Hidden subagents

- `project-mapper` maps unfamiliar repositories quickly and identifies the source of truth.
- `reviewer` performs a read-only second pass for bugs, regressions, and contract drift.
- `verifier` runs the smallest useful verification and reports evidence.

## When to call each one

Call `project-mapper` when:

- the repository is unfamiliar
- the source of truth is unclear
- the dominant project profile is still uncertain
- the task is not trivial and safe editing would otherwise require guessing

Call `reviewer` when:

- the change is risky or cross-cutting
- verification passed but doubt remains
- the task touches security, auth, payments, data integrity, destructive automation, or release-critical behavior
- the change surface is broad enough that a second read-only pass is worth the cost

Call `verifier` when:

- meaningful edits were made
- there is a reasonable targeted check available
- the project profile implies a clear close-out path

## Minimum handoff contract

When the main agent calls a subagent, pass only the smallest useful handoff:

- task or question
- source-of-truth paths already read
- likely change surface or review surface
- main uncertainty or risk
- expected output shape

Do not pass the whole conversation when a short handoff will do.
Do not ask the subagent to solve more than one bounded problem at a time.

## Minimum return contract

`project-mapper` should return:

- source of truth
- relevant paths
- dominant profile
- risks
- next safe action

`reviewer` should return:

- findings
- evidence paths
- verification gaps
- follow-up

`verifier` should return:

- commands or checks
- evidence
- gaps
- verdict

## Main-agent responsibility

The main agent stays responsible for:

- deciding which subagent to call
- compressing the handoff before the call
- synthesizing the result after the call
- updating project state when the work changes the operating truth

Subagents are support surfaces, not independent owners of the task.

## Coordination heuristics

- Prefer one narrow subagent call over one broad call.
- Prefer sequential coordination over parallelism unless the work is clearly independent.
- If a subagent returns something fuzzy, rerun with a narrower question instead of adding more generic context.
- If the same issue looks like missing context, improve the handoff before escalating models.
- If the issue persists after a better handoff, treat it as a reasoning or risk problem, not a retrieval problem.

## Relation to runtime and harness behavior

Different runtimes may alter how context is passed or summarized.
That is why umbrella-coding keeps the handoff contract explicit and compact.
The closer the handoff stays to source-of-truth paths and concrete risks, the less the runtime can blur the outcome.
