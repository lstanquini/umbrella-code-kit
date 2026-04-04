# monorepo

Use this profile when the repository contains multiple apps, packages, services, or shared libraries under one root.

## Common markers

- `apps/`, `packages/`, `services/`, `libs/`, `tooling/`
- workspace manifests and shared configs
- multiple entrypoints, build targets, or deployment surfaces
- shared database, migration, schema, or policy surfaces such as `db/`, `supabase/`, or generated clients

## Default posture

- map app and package boundaries before non-trivial edits
- identify the owning surface and the affected shared surfaces
- verify locally in the changed package and at least one integration-aware boundary when reasonable
- borrow backend or data verification when the change also touches persistence, schemas, migrations, or access policies

## Common risks

- cross-package breakage hidden behind a local pass
- shared config or tooling drift
- accidental boundary violations
- incomplete verification of downstream consumers
- schema, migration, generated-client, or policy drift hidden behind a package-local pass
