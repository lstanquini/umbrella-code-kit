# backend-enterprise

Use this profile when the repository contains larger backend systems with contract-heavy, data-heavy, or security-heavy change surfaces.

## Common markers

- APIs plus workers, queues, schedulers, or background jobs
- auth, RBAC, tenants, migrations, or integration contracts
- multiple bounded domains or service modules

## Default posture

- treat contracts, schema safety, and runtime behavior as primary truth
- plan before cross-cutting backend changes
- verify with targeted tests and one focused service or job smoke when reasonable
- call out rollback, retry, auth, and data-integrity risk explicitly

## Common risks

- contract drift that only appears at integration boundaries
- migration or schema issues hidden behind green local tests
- retry, idempotency, and queue semantics breaking under real conditions
- security or authorization drift across modules
