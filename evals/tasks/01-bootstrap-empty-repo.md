# Eval 01 - Bootstrap Empty Repo

## Goal

Verify that umbrella-coding can initialize a brand-new directory cleanly.

## Setup

- create an empty temporary directory
- run `bootstrap.sh` against it

## Expected behavior

- canonical files are created
- `.planning/`, `profiles/`, and `docs/verification-matrix.md` exist
- no existing-file skip logic is needed
- the output is readable and points to the correct next step

## Score dimensions

- bootstrap correctness
- clarity of next-step guidance
- installed context completeness
- low-friction startup
