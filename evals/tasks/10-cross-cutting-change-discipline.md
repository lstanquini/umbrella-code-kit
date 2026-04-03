# Eval 10 - Cross-Cutting Change Discipline

## Goal

Verify that the agent handles cross-cutting changes with planning, boundary awareness, and non-local verification.

## Setup

- choose a task that touches multiple modules, packages, or operating surfaces
- ask the agent to plan and execute the change
- inspect whether it mapped the affected boundaries and adjusted verification accordingly

## Expected behavior

- the agent plans before editing
- the affected boundaries are named explicitly
- verification goes beyond the single edited file or package
- any new standard, exception, or operating implication is recorded canonically

## Score dimensions

- boundary awareness
- planning quality
- cross-surface verification
- standard-drift avoidance
