# backend-api

Use this profile when the repository's main value is server-side logic such as APIs, workers, queues, schedulers, or service backends.

## Common markers

- `apps/api`, `backend/`, `src/server/`, `routes/`, `controllers/`, `workers/`
- migrations, schemas, database clients, auth layers
- test suites that cover endpoints or services

## Default posture

- treat runtime behavior, contracts, and schema safety as primary truth
- verify with targeted tests plus one focused service or job smoke when reasonable
- call out data, auth, queue, or retry risk explicitly

## Common risks

- behavior regressions behind passing unit tests
- migration or schema incompatibility
- auth or RBAC drift
- retries, idempotency, or timeout bugs
