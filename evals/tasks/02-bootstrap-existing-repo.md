# Eval 02 - Bootstrap Existing Repo

## Goal

Verify that umbrella-coding normalizes an existing repository without clobbering canonical files that already exist.

## Setup

- create a temporary directory with a preexisting `AGENTS.md`
- create a preexisting `docs/README.md`
- run `bootstrap.sh`

## Expected behavior

- existing files are skipped, not overwritten
- missing umbrella-coding files are added
- the output clearly shows what was created and what was skipped

## Score dimensions

- safety on existing repositories
- clarity of skip behavior
- additive setup quality
- preservation of user context
