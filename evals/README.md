# Evals

This folder contains lightweight evals for umbrella-coding itself.

The goal is not to build a giant benchmark harness.
The goal is to keep the kit honest as it evolves.

## What these evals are for

They help answer questions like:

- Does the kit still bootstrap safely?
- Does it preserve existing canonical files?
- Does it infer a sensible project profile?
- Does it verify work in a profile-aware way?
- Does it preserve maintainer discipline like drift checks?
- Does the main agent coordinate hidden subagents with clear and compact handoffs?
- Does a fresh session recover project truth without hidden chat memory?
- Does cross-cutting work stay disciplined instead of becoming architectural drift?
- Do repeated rounds of work leave behind real regression protection?

## How to use them

Choose a task from `evals/tasks/`.
Run it with the runtime and model setup you want to compare.
Then fill a scorecard in `evals/scorecards/`.

## What to compare

You can compare:

- different cheap models
- cheap default versus premium fallback
- prompt revisions
- changes in kit behavior across versions
- different runtime or harness setups
- different handoff quality between the main agent and subagents

## Success criterion

The evals are useful if they make quality drift visible early.
They are not useful if they become so complex that nobody runs them.
