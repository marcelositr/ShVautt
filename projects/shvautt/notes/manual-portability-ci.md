---
created_at: 2026-12-27
id: 6c34b9e7-1a2d-4d3e-9f61-0a5d6d5a8c21
project: shvautt
schema_version: 1
title: Manual Portability CI
type: project-note
updated_at: 2026-12-27
---

# Manual Portability CI

## Status

A clean integration branch, `ci/manual-portability-mainline`, is based directly on `main`. It contains the workflow, both existing test suites and their relevant experiment records. The workflow has not yet been merged into `main` or executed by GitHub Actions. No portability result is claimed from this workflow yet.

## Workflow

File: `.github/workflows/portability.yml`

The integration branch also carries the 10-test POSIX shell baseline and the 21-test POSIX utility baseline required by the workflow. Their original test contents and expected results are preserved.

The workflow is triggered exclusively by `workflow_dispatch`. It has no `push`, `pull_request` or scheduled trigger.

Manual inputs:

- Target: Debian, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD, NetBSD, or all.
- Suite: shell, utilities, or both.

The matrix is generated from the manual input: selecting one target creates one job; selecting all creates eight jobs. `max-parallel: 1` runs the selected jobs sequentially, without scheduling the unselected targets. A repository-wide concurrency group prevents separate portability workflow runs from overlapping.

## Environments

| Target | Execution environment | Shell under test |
|---|---|---|
| Debian | `debian:trixie-slim` container | Full existing shell runner: Dash, POSH, Bash POSIX mode, checkbashisms |
| Alpine | `alpine:latest` container | Native `/bin/sh` (BusyBox ash) |
| BusyBox | `busybox:latest` container | Native `/bin/sh` (BusyBox sh) |
| Void glibc | Official `ghcr.io/void-linux/void-glibc-full:latest` container | Native `/bin/sh` |
| Void musl | Official `ghcr.io/void-linux/void-musl-full:latest` container | Native `/bin/sh` |
| FreeBSD | VMActions virtual machine | Native `/bin/sh` |
| OpenBSD | VMActions virtual machine | Native `/bin/sh` |
| NetBSD | VMActions virtual machine | Native `/bin/sh` |

Linux containers run sequentially within a single matrix job. BSD targets use the corresponding VMActions VM action. All selected matrix jobs are limited to one concurrent job.

## Test behavior and limitations

- The utility suite invokes the existing 21-test runner with `TEST_SHELL=/bin/sh`.
- Debian runs the existing shell runner, including its Dash, POSH, Bash POSIX and checkbashisms checks. The required packages are installed inside the disposable Debian container.
- Other targets run the ten existing shell test scripts individually with their native `/bin/sh`, including syntax checks. The existing multi-shell runner is not invoked there because its Dash/POSH/Bash/checkbashisms prerequisites are not part of those environments.
- No existing test files, expected results, or test plans were modified.
- BSD execution is an initial exploratory baseline. It does not establish BSD compatibility or conformance; failures and unsupported assumptions must be evaluated and recorded before any claim is made.
- The workflow has not yet been validated by an actual GitHub Actions run. Container availability, VM action behavior, package installation and test outcomes remain to be verified.

## Activation

GitHub requires a `workflow_dispatch` workflow to exist on the repository's default branch before it can be dispatched from the Actions interface. The clean integration branch must be reviewed and merged through the normal pull-request process before the manual workflow becomes available from GitHub Actions.
