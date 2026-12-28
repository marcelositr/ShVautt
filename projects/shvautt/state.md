---
created_at: 2026-12-27T19:26:41.601763309Z
id: 784179f6-0675-48d7-ab0d-bf7962bedd20
project: shvautt
schema_version: 1
title: ShVautt
type: project-state
updated_at: 2026-12-28T16:31:58Z
---

# ShVautt

## Current status

Laboratory established; engineering workflow, experiment
lifecycle and POSIX shell rules are accepted decisions in
`decisions/`. This repository is also an Engcrate instance:
state here, decisions in `decisions/`, notes in `notes/`,
experiment records in `../../experiments/`.

Completed for their documented scopes:

- POSIX Shell Portability Baseline: ten tests, 30/30 runtime
  and syntax across Debian/Alpine/BusyBox native shells,
  checkbashisms clean, missing-prerequisite path verified.
- POSIX Utility Portability Baseline: twenty-one utility
  tests, 147/147 runtime and syntax across seven Linux
  contexts. No universal POSIX or BSD claim.
- Manual Portability CI: workflow on `main` (PR #2), eight
  selectable targets (Debian, Alpine, BusyBox, Void glibc,
  Void musl, FreeBSD, OpenBSD, NetBSD), no automatic trigger.
  Run #6 passed all eight targets after the Debian `procps`
  and NetBSD `pwd.sh` corrections from run #5 (PR #4).
  BSD results are exploratory evidence, not compatibility
  claims. Design in `notes/manual-portability-ci.md`.

Detailed evidence, matrices and superseded revisions live in
the experiment records and notes, not here. This file stays
short: where we are, what is pending, what is next.

## Pending

- POSH `pwd.sh` observation is unclassified: POSH rewrote
  `PWD` to the physical path at startup, so builtin `pwd -L`
  returned physical while external `/bin/pwd -L` returned
  logical (supplemental local run: 83/84 runtime, 84/84
  syntax). Classify against POSIX.1-2024 before weakening
  the test or calling POSH non-conforming.
- The accidental local Engcrate instance `~/ShVautt/--help`
  is preserved pending Marcelo's explicit approval to remove
  it. Local instance metadata (`.engcrate/`, `.gitignore`)
  is not repository content.
- The Engcrate instance recovery incident of 2026-12-27 is
  closed: identity restored, `engcrate doctor` healthy and
  `engcrate validate` passing after the RFC 3339 timestamp
  correction. Cause of the original loss remains unknown; do
  not attribute it without new evidence.

## Next step

None scheduled. The next experiment requires a separately
defined and approved scope. Do not infer BSD compatibility
from the Linux evidence collected so far.
