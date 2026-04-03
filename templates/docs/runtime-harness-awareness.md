# Runtime and Harness Awareness

The same model can behave differently depending on the runtime wrapped around it.

umbrella-coding treats this as an engineering constraint, not as trivia.

## What changes across runtimes

Even when the underlying model is the same, the runtime may change:

- how context is retrieved
- how much context is injected automatically
- how prompts are reformatted or truncated
- how much attention is spent on presentation
- what tools are available by default
- what hidden instructions sit between the user and the model

## Why this matters

This means the question is not only:

- which model is being used?

It is also:

- what sits between the user and that model?

## Practical consequence

A strong agent setup should not depend on a lucky runtime.
It should stay useful even when the runtime changes.

That is why umbrella-coding emphasizes:

- strong project contracts
- explicit state
- profile-aware verification
- targeted retrieval
- source-of-truth discipline

## Safe rule of thumb

When tasks are heavy, ambiguous, or codebase-deep:

- prefer the most direct runtime available
- reduce context waste
- reduce presentation overhead
- be explicit about what was actually read

When tasks are visual, interactive, or ergonomics-heavy:

- a more opinionated runtime may still be useful
- but shared project context should remain the same

## What not to do

Do not assume that matching the model name guarantees matching results.
The runtime can easily change enough around the model to produce different behavior.

## What to measure instead

If you want to compare setups honestly, hold these constant:

- the task
- the source context
- the expected outcome

Then compare:

- runtime or harness
- context behavior
- verification quality
- cost and convergence
