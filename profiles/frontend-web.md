# frontend-web

Use this profile when the repository's main value is visible user-facing web behavior.

## Common markers

- `apps/web`, `frontend/`, `pages/`, `app/`, `components/`, `src/ui/`
- build tooling for React, Next.js, Vue, or similar frameworks
- design-system or route-level UI structure

## Default posture

- treat rendered behavior as the main truth, not just component code
- verify with build or typecheck plus targeted tests when present
- add one UI sanity pass for the changed surface when reasonable

## Common risks

- broken routes or imports hidden behind partial local success
- accessibility and responsive regressions
- state or loading bugs that are not obvious from static review
- visual hierarchy drifting away from the existing system
