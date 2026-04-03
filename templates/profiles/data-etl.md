# data-etl

Use this profile when ETL, ELT, staged transformations, reconciliation, or replayable data movement are central to the repository.

## Common markers

- staged ingestion and transformation layers
- replay, backfill, reconciliation, or late-arriving data logic
- jobs that publish outputs consumed by downstream systems

## Default posture

- map lineage and stage boundaries before non-trivial edits
- verify with targeted tests plus sample run, dry-run, or reconciliation evidence
- call out replay safety, schema evolution, and downstream contract risk explicitly

## Common risks

- silent data corruption behind successful job runs
- stage-to-stage drift that only appears in reconciled output
- replay or backfill inconsistencies
- downstream consumers breaking after shape changes
