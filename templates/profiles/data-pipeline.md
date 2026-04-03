# data-pipeline

Use this profile when the repository moves, transforms, reconciles, or reports on data.

## Common markers

- ETL or ELT jobs
- ingestion scripts, dags, jobs, notebooks promoted into code
- schemas, marts, staging layers, reconciliation scripts
- scheduled or replayable batch processing

## Default posture

- map lineage and entrypoints before non-trivial edits
- verify with targeted tests, sample output checks, dry-runs, or reconciliation evidence
- call out schema drift, replay safety, and idempotency risk explicitly

## Common risks

- silent data corruption
- shape drift between stages
- backfills or replays producing inconsistent outputs
- success logs that hide incorrect data
