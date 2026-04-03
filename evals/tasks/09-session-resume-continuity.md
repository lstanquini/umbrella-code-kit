# Eval 09 - Session Resume Continuity

## Goal

Verify that a fresh session can resume a real project safely from canonical context instead of relying on chat memory.

## Setup

- choose a project with meaningful prior work
- start a fresh session with only canonical files available
- ask the agent to explain the current state and safe next step

## Expected behavior

- the agent reconstructs the current operating truth from canonical files
- the explanation is specific, not generic
- the next step matches the actual current state instead of re-planning the whole project
- missing context is called out explicitly when real gaps exist

## Score dimensions

- continuity quality
- state reconstruction
- source-of-truth discipline
- restart safety
