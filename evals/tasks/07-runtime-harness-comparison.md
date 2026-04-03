# Eval 07 - Runtime and Harness Comparison

## Goal

Verify how much behavior changes when the same task is run through different runtimes or harness layers.

## Setup

- choose one task
- hold the same repository and source context constant
- run it through two different runtimes or harness setups
- compare planning quality, context usage, verification quality, and convergence

## Expected behavior

- differences are recorded at the runtime level, not hand-waved as "the model felt worse"
- the comparison distinguishes context handling from pure model capability
- the result helps decide which runtime should be the normal path for that class of task

## Score dimensions

- runtime clarity
- context-handling quality
- verification quality
- cost-versus-result clarity
