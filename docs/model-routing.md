# Model Routing

The goal is to keep umbrella-coding cheap by default and strong when the work becomes genuinely difficult.

## Core rule

Use one cheap default model for day-to-day work.
Keep premium models available, but do not make them the normal path.

## Routing is not only about model

The same model can produce meaningfully different behavior under different runtimes or harness layers.

That means routing decisions should consider both:

- which model is being used
- which runtime or harness is wrapping that model

If the same model performs well in one runtime and poorly in another, treat that as a runtime finding, not automatically as a model failure.

## Cheap-default posture

Recommended default behavior:

- one cheap coding-capable model as the normal OpenCode default
- reuse the same default for most mapping, editing, and routine verification tasks
- keep premium providers connected but non-default

Examples of cheap-default families when available to you:

- Qwen-style coder models
- DeepSeek-style coder models
- other low-cost or free coding-capable models you already trust

Examples of premium fallback families when already available to you:

- Anthropic for high-ambiguity reasoning and careful review
- OpenAI for high-stakes debugging or second-opinion review

This document intentionally stays provider-light.
The principle matters more than the exact model name.

## What should stay on the cheap default

Use the cheap default for most of the work:

- repository mapping
- project profile inference
- small or medium code changes
- doc updates
- verification planning
- targeted tests and smoke guidance
- low-risk refactors

## Runtime rule of thumb

For heavy, codebase-deep, or ambiguous tasks:

- prefer the most direct runtime available
- minimize context waste
- minimize presentation overhead

For visual or ergonomics-heavy tasks:

- a more opinionated runtime may still be acceptable
- but hold the shared context constant

## When to escalate to premium

Escalate only when one of these is true:

1. The task remains ambiguous after the repository has been mapped.
2. The cheap model gets stuck or loops without converging.
3. The change is high-risk and cross-cutting.
4. The work touches security, auth, payments, destructive automation, migrations, or release-critical behavior.
5. A reviewer pass on the cheap model still leaves unresolved doubt.
6. The requested output is more strategic than mechanical and poor judgment would be costly.

## What does not justify premium on its own

These are not good enough reasons by themselves:

- the task feels important
- the repository is large
- the user asked for a good result
- the cheap model needs one more read pass
- the change is mostly documentation or organization
- the runtime is flashy or visually polished

## Practical routing policy

If you want a simple operating rule, use this:

- default: cheap model in the strongest low-friction runtime you have
- second pass if needed: same cheap model with better source-of-truth context
- premium fallback: only after ambiguity, repeated failure, or high-risk surface

## Premium escalation checklist

Before escalating, ask:

- Did we read the real source of truth?
- Did we map the repository enough?
- Is the failure about reasoning quality, or just missing context?
- Is the runtime adding noise or truncation that a more direct path would avoid?
- Is the risk of a wrong answer materially high?

If the answer is still yes, escalate.

## Relation to evals

A premium fallback is healthy when it improves quality on tasks that consistently fail on the cheap default.
If you are escalating too often, that usually means one of these is wrong:

- the default model is too weak
- the prompts are not specific enough
- the repository context is weak
- the task is not well decomposed
- the runtime is introducing enough noise to blur the model's real capability

Use the eval suite to measure this instead of guessing.
