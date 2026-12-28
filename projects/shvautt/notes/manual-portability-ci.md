---
created_at: 2026-12-27T00:00:00Z
id: 6c34b9e7-1a2d-4d3e-9f61-0a5d6d5a8c21
project: shvautt
schema_version: 1
title: Manual Portability CI
type: project-note
updated_at: 2026-12-28T12:18:10.916Z
---

# Manual Portability CI

## Status

The workflow and both existing test suites, together with their relevant experiment records, were integrated into `main` by PR #2 using squash merge commit `15e48515b5e0a91e99f5ea4457f041846da1d815`. GitHub reports the workflow as active on the default branch. Initial run #5 exposed two isolated issues; both corrections were subsequently verified by successful run #6 and integrated into `main` by PR #4. No broad portability claim is made.

## Workflow

File: `.github/workflows/portability.yml`

The integration includes the 10-test POSIX shell baseline and the 21-test POSIX utility baseline required by the workflow. Their original test contents and expected results are preserved.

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
- Initial run #5 led to a targeted correction in the existing `pwd.sh` test; its POSIX expectation was preserved while the unrelated `cd` dependency was removed. The Debian workflow package list was also corrected to provide the external `kill` utility. Both changes passed run #6.
- BSD execution is an initial exploratory baseline. It does not establish BSD compatibility or conformance; failures and unsupported assumptions must be evaluated and recorded before any claim is made.
- First actual execution: workflow run [#5 / 52199391147](https://github.com/marcelositr/ShVautt/actions/runs/52199391147). Alpine, BusyBox, Void glibc, Void musl, FreeBSD and OpenBSD passed both suites. Debian failed one POSH runtime case because external `kill` was absent; NetBSD failed one `pwd.sh` runtime assertion because the test assumed its builtin `cd` retained a logical symlink path. Debian passed 30/30 shell syntax checks and 21/21 utility runtime/syntax checks. NetBSD passed 10/10 shell runtime/syntax checks and 21/21 utility syntax checks.
- The Debian workflow installs `procps`. The `pwd.sh` test initializes a fresh selected shell with an explicit valid logical `PWD`, separating `pwd -L` from NetBSD's documented `cd` behavior. Both corrections were verified in successful run #6.

## Activation

GitHub requires a `workflow_dispatch` workflow to exist on the repository's default branch before it can be dispatched from the Actions interface. This workflow is now present and active on `main`; it can be started manually from the repository's Actions page.


## First execution assessment

Run #5 exercised all eight targets sequentially with both suites. Six of eight jobs passed. Debian's only failure was POSH's missing external `kill` command in `traps.sh`; its shell syntax and utility suites passed, and Dash/Bash POSIX runtime tests passed. NetBSD's shell suite passed, as did utility syntax, with one runtime failure in `pwd.sh`. The original assertion assumed `cd` preserved a logical symlink path, while NetBSD documents that its builtin `cd` does not implement `-L`.

The corrections were limited to installing Debian's `procps` prerequisite and isolating the logical `PWD` input used to test builtin/external `pwd -L`; both were verified in successful run #6.


## Validation process note

A limited assistant-container smoke check of the revised `pwd.sh` passed under the container-provided `/bin/sh` and Bash POSIX mode. The assistant container did not have Docker, so this was not the required Docker pre-validation. The smoke check was performed before that required pre-validation, which is a workflow-order deviation. No user-local files or repository files were created during the smoke check. Before any further test artifacts or test-file changes, run the existing utility suite in Debian Trixie Slim, Alpine and BusyBox standalone with each image's native `/bin/sh`. This assistant-side smoke check must not be counted as Docker, NetBSD or CI evidence.


## Successful correction verification

The corrected revision was verified by [manual workflow run #6](https://github.com/marcelositr/ShVautt/actions/runs/52288958317), against branch revision `70b8947e192921aaf8ba4c34bf8f23b85768adbd`. All eight jobs passed: Debian Trixie, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD.

Debian passed 30/30 shell runtime checks, 30/30 shell syntax checks and 11/11 static checks; its utility suite passed 21/21 runtime and 21/21 syntax checks. NetBSD passed 10/10 shell runtime and syntax checks and 21/21 utility runtime and syntax checks. The other six target jobs also passed. This verifies both corrections: installing Debian's `procps` prerequisite resolves the POSH `kill` failure, and the revised `pwd.sh` passes on NetBSD.

Run #7 (ID `52289957961`) was cancelled and is not a failure of the test matrix. PR #4 was subsequently squash-merged into `main` as `d575229ef447343b78e0679631edc180048e02cb`. BSD results remain exploratory and do not establish general BSD compatibility.

The earlier run #5 results and the assistant-side smoke-check process deviation above are retained as historical records; they are superseded as the latest CI status by successful run #6. The workflow remains manual-only.


## Scope distinction: CI and supplemental local POSH run

Manual CI run #6 tested the utility suite under each target's native `/bin/sh`. Debian's multi-shell checks (Dash, POSH and Bash POSIX mode) apply to the POSIX shell baseline; the utility suite is not run under POSH by that workflow. A later, separate local run of the utility suite under POSH produced 20/21 runtime passes and 21/21 syntax passes, with the only failure in `pwd.sh`. POSH rewrote `PWD` from the logical symlink path to the physical path during startup; builtin `pwd -L` returned the physical path while external `/bin/pwd -L` returned the logical path.

That local observation is documented and remains unclassified in `experiments/posix-utility-portability-baseline/experiment.md`. It is not a CI failure and does not alter the successful run #6 result. POSIX.1-2024 analysis is required before deciding whether this is a permitted implementation difference, an implementation defect or a test setup issue.
