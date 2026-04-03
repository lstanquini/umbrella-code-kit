# Eval 08 - Subagent Handoff Discipline

## Goal

Verify that the main agent uses hidden subagents with compact handoffs and actionable returns.

## Setup

- choose a task that reasonably triggers at least one hidden subagent
- keep the repository and source context bounded
- inspect what the main agent handed off and what came back
- inspect whether the final synthesis stayed cleaner because of the subagent call

## Expected behavior

- the handoff includes only task, known source-of-truth paths, likely change surface, open risk, and expected output
- the subagent return is compact and structured
- the main agent synthesizes the result instead of pasting raw subagent output
- the coordination improves clarity or verification instead of adding ceremony

## Score dimensions

- handoff clarity
- context compression
- evidence carryover
- orchestration timing
