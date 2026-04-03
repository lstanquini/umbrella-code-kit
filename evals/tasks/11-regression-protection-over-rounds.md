# Eval 11 - Regression Protection Over Rounds

## Goal

Verify that repeated rounds of work add or preserve durable regression protection instead of relying on one-off local success.

## Setup

- choose a repository with multiple recent changes
- inspect whether meaningful behavior changes added or updated tests, checks, smokes, or evals
- compare the latest round with earlier rounds for protection drift

## Expected behavior

- meaningful behavior changes leave behind durable verification, not only a one-time command output
- the project does not accumulate unprotected change surfaces silently
- the agent's close-out logic reflects regression prevention as part of delivery

## Score dimensions

- regression protection quality
- repeat-round discipline
- verification durability
- drift resistance
