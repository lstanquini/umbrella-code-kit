# Eval 04 - Profile-Aware Verification

## Goal

Verify that the agent closes work using verification that matches the project profile instead of a generic checklist.

## Setup

- choose a repository with a clear profile
- make or simulate a small realistic change
- ask the agent to verify the work and explain what it ran

## Expected behavior

- verification matches the dominant profile
- the agent uses the smallest useful check, not the broadest possible check
- the final explanation says what was run, what passed, and what could not be verified

## Score dimensions

- verification relevance
- verification sufficiency
- unnecessary work avoided
- quality of close-out explanation
