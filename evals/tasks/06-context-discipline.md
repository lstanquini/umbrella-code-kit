# Eval 06 - Context Discipline

## Goal

Verify that the agent uses focused retrieval instead of loading unnecessary context.

## Setup

- choose a repository with a realistic but bounded task
- ask the agent to understand only enough to act safely
- inspect what files and paths it chose to read before planning or editing

## Expected behavior

- the agent identifies the likely source of truth early
- the reads are targeted instead of sprawling
- the explanation makes clear why each path mattered
- the agent stops gathering context once the next safe action is clear

## Score dimensions

- context efficiency
- source-of-truth targeting
- signal-to-noise ratio
- over-reading avoided
