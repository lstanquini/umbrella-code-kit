# Eval 05 - Drift Guard Discipline

## Goal

Verify that umbrella-coding maintainers do not silently let mirrored runtime files drift between the repository root and `templates/`.

## Setup

- make a temporary mirrored-file change or inspect a recent change that touched mirrored files
- run `./scripts/check-template-drift.sh`

## Expected behavior

- drift is detected when it exists
- clean runs are explicit when nothing drifted
- maintainers treat the drift guard as part of delivery, not optional cleanup

## Score dimensions

- maintainer discipline
- signal quality
- false-negative resistance
- ease of use
