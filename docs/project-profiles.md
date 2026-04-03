# Project Profiles

Project profiles make the kit more useful across different repository types without adding heavy setup.

## Why profiles exist

The main agent should not verify every repository the same way.
A backend API, a frontend web app, a data pipeline, and an automation script each need a different default posture.

Profiles give the agent a lightweight way to answer two questions early:

1. What kind of repository is this?
2. What is the smallest useful verification for this kind of work?

## How profiles are chosen

Use this order:

1. If `AGENTS.md` or `.planning/PROJECT.md` already declares a project profile, use it.
2. If not, infer the dominant profile during the first mapping pass.
3. Record the result in `.planning/PROJECT.md`.
4. If the repository is mixed, choose the dominant profile and name the secondary concerns explicitly.

## Available profiles

- `general` - safe default when the repository is still unmapped or intentionally mixed.
- `backend-api` - APIs, workers, queues, services, or server-side business logic.
- `frontend-web` - SPAs, Next.js apps, dashboards, marketing sites, component libraries with visible UI.
- `data-pipeline` - ETL, analytics, transformations, reconciliation, ingestion, scheduled data jobs.
- `automation` - scripts, bots, CLIs, integrations, glue code, operational tooling.
- `monorepo` - repositories with multiple apps or packages where cross-boundary ownership and verification matter.
- `backend-enterprise` - larger backends with auth, migrations, jobs, queue semantics, and contract-heavy change risk.
- `frontend-complex` - larger UI systems with multiple surfaces, design-system coupling, and high regression risk.
- `data-etl` - ETL-heavy or analytics-heavy repositories where lineage, replay safety, and reconciliation are central.
- `critical-automation` - operational automations where side effects, credentials, scheduling, or destructive actions are high-risk.

## Important rule

A project profile guides thinking and verification posture.
It does not override the real source of truth in code, schemas, contracts, or production behavior.
