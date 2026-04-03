# critical-automation

Use this profile when automation can cause costly side effects, touch credentials, or operate on production-like systems.

## Common markers

- deployment or release scripts
- billing, payments, infra, or data-mutation automations
- scheduled jobs with destructive or externally visible outcomes
- operational tooling with rollback requirements

## Default posture

- map entrypoint, side effects, credentials, and rollback posture before non-trivial edits
- prefer dry-runs, bounded smokes, and explicit evidence of safe outcome
- call out destructive paths, retry behavior, scheduling assumptions, and auditability explicitly

## Common risks

- unsafe reruns with duplicated or destructive effects
- hidden credential or permission expansion
- rollback gaps
- operational success messages hiding dangerous real-world outcomes
