# Context Discipline

The fastest way to make an agent worse is to flood it with context it does not need.

umbrella-coding treats context like a budget, not like a landfill.

## Core rule

Load the smallest useful context that allows a safe decision.

## Why this matters

More context is not automatically more intelligence.
Too much context often causes:

- weaker prioritization
- more generic summaries
- less attention on the real source of truth
- slower execution
- worse decisions hidden behind longer answers

## Retrieval rules

Use this order:

1. read the project contract
2. read current state
3. identify the likely source of truth
4. search only the paths relevant to the task
5. open only the files needed to act safely
6. stop once the next safe action is clear

## What good retrieval looks like

Good retrieval is:

- targeted
- path-based
- evidence-driven
- easy to explain
- sufficient, not maximal

## Anti-patterns

Avoid these patterns:

- reading half the repository before identifying the change surface
- pasting giant summaries when a few paths would do
- using broad search output as a substitute for source-of-truth reading
- opening extra files only because the model can
- spending attention on formatting instead of decision quality

## When to widen context

Widen context only when one of these is true:

- the source of truth is still ambiguous
- the change touches multiple modules
- the first verification failed unexpectedly
- the repository is mixed and the dominant profile is still unclear
- the task is strategic enough that local evidence is insufficient

## Relation to RAG and harness behavior

Different runtimes and tools may retrieve, truncate, or reformat context differently.
That is exactly why umbrella-coding optimizes for explicit, minimal, source-of-truth context instead of relying on hidden tool magic.

## Practical test

Ask this before loading more context:

- What question is still unanswered?
- Which path is most likely to answer it?
- Is there a smaller read that would answer it faster?

If you cannot answer these, you are probably gathering context emotionally, not operationally.
