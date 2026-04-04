# Continuity Guardrails

Large projects do not usually fail because one session was bad.
They fail because many sessions slowly drift away from the intended shape.

umbrella-coding treats continuity as an operational discipline.

## Core rule

It should be hard to lose standards, context, or architectural intent without noticing.

## Guardrails

### 1. State must stay alive

After substantial work, update `.planning/STATE.md`.

The state is a control file, not a diary.
Keep its headings stable enough that another runtime can scan it quickly.

The state should keep these sections explicit:

- `Delivery Status`
- `Canonical Continuity`
- `Current Truth`
- `Next Safe Step`
- `Regression Baseline`
- `Open Risks`
- `Pending Updates`
- `Blockers`

The content should answer:

- what is true now, not what was merely discussed
- which roots and files are canonical right now
- what the next safe resume step is
- what is already known to pass
- what remains risky or ambiguous

### 2. Decisions must not stay only in chat

If a change affects architecture, workflow, boundaries, or standards, it should leave a canonical trace.

Typical places:

- `.planning/PROJECT.md`
- `.planning/DECISIONS.md`
- `docs/README.md`
- `docs/governance/DOC_REGISTRY.md`
- a focused guide or runbook

### 3. Cross-cutting work needs extra discipline

When a change touches multiple modules, apps, packages, or operational surfaces:

- plan first
- map the affected boundaries
- verify across the real change surface
- record any new standard or exception explicitly

### 3.5 Scope must stay explicit

For longer phases or milestones, keep `.planning/SCOPE.md` current.

It should answer:

- what is in scope now
- what is out of scope now
- what is intentionally deferred

If work pushes beyond that boundary, call it out before implementing.

### 4. Exceptions are not standards

If something is a one-off workaround, say so explicitly.
Do not let a local exception become the de facto project pattern through repetition.

### 5. New technology needs justification

Do not introduce a new library, runtime assumption, folder pattern, or workflow convention casually in long-running projects.

If a new standard is needed, record it.

### 6. Regression protection is part of continuity

For meaningful behavior changes, add or update tests, checks, smokes, or evals when reasonably possible.
Without durable verification, continuity becomes wishful thinking.

When the project already has a known passing baseline, record it in `.planning/STATE.md` and compare against it after the change.
Do not let the regression baseline become a stale trophy; keep it current enough to help the next real change.

### 7. Resume quality matters

A different person or runtime should be able to resume from the canonical files without reconstructing intent from memory.

That is the practical test of continuity.

## Warning signs

These are signs the project is drifting:

- repeated re-discovery of the same architectural truth
- frequent “I think this is how it works” reasoning
- new exceptions with no written trace
- passing local checks but growing uncertainty about the wider change surface
- critical project knowledge living mostly in chat history

## Close-out question

Before closing a substantial task, ask:

- would a different session or runtime still understand why this was done and how to continue safely?

If not, continuity is incomplete.
