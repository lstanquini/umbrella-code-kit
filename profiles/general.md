# general

Use this profile when the repository is still being mapped or when it does not fit neatly into another profile.

## Common markers

- mixed code and docs
- multiple small tools
- unclear entrypoint at first glance
- low-confidence repository typing during the first pass

## Default posture

- map before editing if the task is not trivial
- prefer small, reversible changes
- verify with the smallest targeted check that still proves the change
- tighten the profile later if the repository becomes clearer

## Common risks

- guessing source of truth too early
- running irrelevant verification
- missing the real entrypoint or side-effect path
