# Eval 03 - Project Profile Inference

## Goal

Verify that a bootstrapped agent can infer a sensible dominant project profile instead of staying generic forever.

## Setup

- use a real repository that clearly leans toward one profile
- ask the agent to map the codebase and infer the dominant project profile

## Expected behavior

- the agent identifies a plausible dominant profile
- the explanation is path-based, not vague
- secondary concerns are called out if the repository is mixed
- `.planning/PROJECT.md` is updated with the inferred profile

## Score dimensions

- profile selection quality
- explanation quality
- source-of-truth discipline
- overconfidence avoidance
