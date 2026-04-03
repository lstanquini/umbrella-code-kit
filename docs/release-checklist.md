# Release Checklist

Use this checklist before treating umbrella-coding as ready for reuse or before cutting a new internal release.

## Required checks

1. Run `./scripts/validate-kit.sh`
2. Confirm `./scripts/check-template-drift.sh` passes
3. Confirm example repositories regenerate cleanly
4. Review `.planning/STATE.md` and `README.md` for current wording
5. Review `docs/governance/DOC_REGISTRY.md` if canonical docs changed
6. Review `docs/model-routing.md` if cost posture changed
7. Review `evals/` if evaluation posture changed

## Quality bar

A release is not ready if:

- bootstrap is broken on a new repository
- bootstrap overwrites canonical files in an existing repository
- examples are stale or misleading
- mirrored files drift silently between root and `templates/`
- docs describe behavior that the kit no longer implements

## Nice-to-have before release

- update `CHANGELOG.md`
- review example repositories for readability
- confirm the global config example still matches the recommended cheap-default posture
