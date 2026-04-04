# Verification Matrix

Use the smallest useful verification that still fits the project profile and the actual change.

| Profile | Map First | Default close-out verification | Add when the change is riskier | Primary source-of-truth bias |
|---|---|---|---|---|
| `general` | Yes, until the repo is understood | smallest targeted check, script run, or smoke that proves the change | reviewer pass, broader smoke, profile refinement | executable behavior plus local docs |
| `backend-api` | Yes if the service surface is not already known | targeted tests, lint or typecheck when present, and one focused endpoint or job smoke | auth, migration, queue, retry, idempotency, rollback checks | runtime behavior, API contracts, schema/migrations |
| `frontend-web` | Yes if screen ownership is unclear | build or typecheck, targeted tests if present, and one UI sanity validation | accessibility, responsive behavior, critical path smoke, visual regression check | built UI behavior, routes/components, design-system contracts |
| `data-pipeline` | Yes unless data flow is already mapped | targeted tests, dry-run or sample execution, and output sanity or reconciliation | schema drift, lineage validation, idempotency, backfill or replay safety | transformation logic, schemas, data contracts, reconciliation evidence |
| `automation` | Yes if entrypoint or side effects are unclear | targeted command, smoke path, or dry-run with explicit outcome | credential boundaries, destructive actions, retries, scheduling, rollback steps | executable script behavior and operational contracts |
| `monorepo` | Yes until package/app boundaries, ownership, and persistence surfaces are clear | targeted tests or checks in the affected package plus one integration-aware sanity check; if the change touches schemas, migrations, generated clients, or policies, also run the smallest useful persistence verification | cross-package contract checks, shared config drift, build graph, migration or schema safety, policy drift, release impact | package boundaries, workspace config, integration behavior, schema/migrations when present |
| `backend-enterprise` | Yes unless domain boundaries are already explicit | targeted tests, type or lint checks when present, and one focused service or job smoke | RBAC, migrations, queue/retry semantics, rollback, integration contracts, data integrity | runtime behavior, API contracts, schema/migrations, auth rules |
| `frontend-complex` | Yes until ownership of routes, state, and design-system surfaces is clear | build or typecheck, targeted tests, and one changed-surface UI sanity check | visual regression, accessibility, shared state drift, critical journey smoke | rendered behavior, route ownership, design-system contracts |
| `data-etl` | Yes until lineage and stage boundaries are explicit | targeted tests, sample run or dry-run, and reconciliation or output sanity evidence | replay safety, backfill behavior, schema evolution, idempotency, downstream contract checks | lineage, transformation logic, schemas, reconciliation evidence |
| `critical-automation` | Yes until entrypoint, side effects, and rollback posture are explicit | targeted dry-run or bounded smoke plus explicit evidence of safe outcome | destructive path checks, retries, scheduling behavior, credential scope, rollback steps, auditability | executable behavior, operational contracts, side-effect boundaries |

## Mixed repositories

If a repository is mixed:

- choose the dominant profile
- borrow verification from the secondary profile only where the change actually touches it
- say explicitly what you verified and what remains out of scope

## Close-out rule

Do not use the matrix as an excuse to run nothing.
If a reasonable verification exists, use it.
If no meaningful verification can be run, say so clearly and explain why.
