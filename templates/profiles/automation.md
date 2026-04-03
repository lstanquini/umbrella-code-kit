# automation

Use this profile when the repository is primarily scripts, bots, CLI tools, integrations, or operational glue code.

## Common markers

- `scripts/`, `bin/`, `cli/`, `tools/`
- jobs triggered by cron, workflow runners, or manual commands
- integrations that call external APIs or move files around

## Default posture

- identify entrypoint, inputs, outputs, and side effects first
- prefer dry-runs or targeted command execution where possible
- call out destructive paths, credentials, retries, and scheduling assumptions

## Common risks

- hidden side effects
- unsafe reruns
- poor error handling around external services
- operational steps living only in human memory
