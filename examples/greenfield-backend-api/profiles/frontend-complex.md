# frontend-complex

Use this profile when the repository has multiple UI surfaces, shared state, route-level complexity, or a meaningful design-system dependency.

## Common markers

- dashboards, apps, and shared UI packages together
- route-level state and async data coordination
- design systems, shared components, or visual contracts used across many screens

## Default posture

- map route, state, and design-system ownership before broad edits
- verify with build or typecheck, targeted tests, and one changed-surface UI sanity pass when reasonable
- call out accessibility, shared-state, and visual-contract risk explicitly

## Common risks

- regressions hidden outside the edited screen
- shared-state drift across routes or flows
- design-system changes with wider unintended impact
- local visual success masking broken critical journeys
