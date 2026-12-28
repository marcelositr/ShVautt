---
created_at: 2026-12-27T19:26:41.601763309Z
id: 784179f6-0675-48d7-ab0d-bf7962bedd20
project: shvautt
schema_version: 1
title: ShVautt
type: project-state
updated_at: 2026-12-28T12:18:10.916Z
---

# ShVautt

## Current status

The ShVautt engineering laboratory has been initialized and its engineering workflow is established.

The repository is the single source of truth for laboratory work, including source code, experiments, technical decisions, documentation, tests and results.

The initial engineering direction focuses on portable Unix software, POSIX shell correctness, software reliability, maintainability and AI-assisted development.

The following engineering decisions have been accepted:

- Engineering Workflow.
- Experiment Lifecycle.
- POSIX Shell Engineering Rules.

## Completed experiment: POSIX Shell Portability Baseline

The first experiment completed its initial verification on Debian GNU/Linux 13 (Trixie), x86_64.

The ten focused shell tests passed at runtime and syntax-check levels under Dash, POSH and Bash in POSIX mode. The checkbashisms static analysis also passed for all ten test scripts and the runner.

The existing shell test suite was additionally executed using the native shell in three Docker images:

- Debian Trixie Slim, using Dash.
- Alpine, using BusyBox ash.
- BusyBox standalone, using BusyBox sh.

All ten tests passed at runtime and syntax-check levels in each image. Alpine and BusyBox are separate image contexts but belong to the same BusyBox implementation family.

The initial false-positive stderr test and the runner's handling of missing prerequisites were corrected and documented. The existing ten-test suite passed a fresh three-image native-shell pre-validation (30/30 runtime and 30/30 syntax checks). The runner's deliberate missing-prerequisite path then passed all four negative cases: `dash`, `posh`, `bash` and `checkbashisms` were each omitted individually; every run returned status 1, identified the missing tool, printed the incomplete-prerequisites summary, produced no stdout and stopped before suite execution. No repository files were created or changed during these tests.

## Completed experiment: POSIX Utility Portability Baseline

The second experiment's original seven-context Linux utility matrix is verified: the corrected batch 6 revision passed **147/147 runtime and 147/147 syntax checks**, with zero failures. This remains the historical matrix result for that source revision. A later supplemental local run across four shell invocation contexts produced 83/84 runtime passes and 84/84 syntax passes; POSH had one runtime discrepancy in `pwd.sh`, documented below and in the experiment record. The original matrix is complete, but the supplemental POSH observation remains unclassified pending comparison with POSIX.1-2024. No universal POSIX compliance or BSD compatibility claim is made.

The initial candidate inventory and test plan are documented under `experiments/posix-utility-portability-baseline/`.

The current working test set now contains twenty-one independent utility scripts:

- `tests/run.sh`: runner, syntax/runtime checks and temporary workspace management; harness prerequisites are `mkdir`, `rm`, `cmp` and `ln`.
- `tests/cat.sh`: file order, stdin, repeated `-`, empty input, byte preservation, `-u` and missing-file behavior. It uses `cmp -s` as a byte-exact test oracle.
- `tests/cmp.sh`: equality, differences, `-l`, `-s`, prefix/EOF, stdin and error status.
- `tests/mkdir.sh` and `tests/rm.sh`: directory creation/removal, multiple operands, `-p`, `-f` and recursive behavior.
- `tests/cut.sh`: byte, character and field selection, delimiter behavior, `-s`, selection-list ordering and stdin.
- `tests/grep.sh`: BRE/ERE matching, multiple patterns, inversion, stdin, no-match and error status.
- `tests/sed.sh`: address selection, substitution, deletion, `-n`, multiple scripts and stdin.
- `tests/tr.sh`: translation, deletion, squeezing, POSIX character classes and combined options.
- `tests/wc.sh`: line, word, byte and character counts, combined options and stdin.
- `tests/sort.sh`: lexical, reverse, numeric and unique ordering, multiple operands and stdin.
- `tests/uniq.sh`: adjacent duplicate suppression, counts, duplicate-only and unique-only selection, stdin.
- `tests/head.sh`: selected line count, default count, oversized count and stdin.
- `tests/tail.sh`: selected line count, zero lines, default count, oversized count, `+N` and stdin.
- `tests/find.sh`: recursive traversal, name/type predicates, explicit/default print, multiple starting paths, paths with spaces and missing-root errors. The runner prepares its fixture.
- `tests/basename.sh`: plain/relative/absolute paths, trailing slashes, suffix matching/non-matching, root and spaces.
- `tests/dirname.sh`: plain/relative/absolute paths, trailing slashes, root, empty string and spaces.
- `tests/pwd.sh`: shell builtin and external utility logical/physical paths through a symbolic link.
- `tests/env.sh`: environment display, inherited and isolated assignments, utility arguments, status propagation and missing utility.
- `tests/date.sh`: POSIX format fields, newline and range validation, and UTC behavior.
- `tests/printf.sh`: shell builtin and external utility format processing, repeated operands, `%b` escapes and exact output boundaries.
- `tests/test.sh`: shell builtin and external utility string, integer and file predicates with explicit true/false statuses.

The audit-corrected nine-test source revision passed historically in seven execution contexts:

- Local `/bin/sh` (Dash): 9/9 runtime, 9/9 syntax.
- Local explicit Dash: 9/9 runtime, 9/9 syntax.
- Local POSH: 9/9 runtime, 9/9 syntax.
- Local Bash POSIX mode: 9/9 runtime, 9/9 syntax.
- Debian Trixie Slim native `/bin/sh` (Dash): 9/9 runtime, 9/9 syntax.
- Alpine native `/bin/sh` (BusyBox ash): 9/9 runtime, 9/9 syntax.
- BusyBox standalone native `/bin/sh`: 9/9 runtime, 9/9 syntax.

Total: 63/63 runtime checks and 63/63 syntax checks, with zero failures. The four local contexts account for 36/36 checks in each category; the three Docker contexts account for 27/27. The runner applies the selected interpreter to both syntax checks and execution. Local `/bin/sh` and explicit Dash are separate invocation contexts using the same shell implementation; Alpine and BusyBox standalone are separate contexts within the BusyBox implementation family. The matrix represents four shell implementation families: Dash, POSH, Bash POSIX mode and BusyBox ash/sh.

The historical 13-test revision passed in seven execution contexts:

- Local `/bin/sh` (Dash): 13/13 runtime, 13/13 syntax.
- Local explicit Dash: 13/13 runtime, 13/13 syntax.
- Local POSH: 13/13 runtime, 13/13 syntax.
- Local Bash POSIX mode: 13/13 runtime, 13/13 syntax.
- Debian Trixie Slim native `/bin/sh` (Dash): 13/13 runtime, 13/13 syntax.
- Alpine native `/bin/sh` (BusyBox ash): 13/13 runtime, 13/13 syntax.
- BusyBox standalone native `/bin/sh`: 13/13 runtime, 13/13 syntax.

Total for that historical revision: 91/91 runtime and 91/91 syntax checks, zero failures. The four local contexts contribute 52/52 in each category; the three Docker contexts contribute 39/39. These are seven execution contexts across four shell implementation families, not seven independent implementations.

Immediately before batch 4 test files were created, the previous 13-test suite was pre-validated in the three native Docker contexts: Debian Trixie Slim 13/13 runtime and syntax, Alpine 13/13, and BusyBox standalone 13/13. Total pre-validation: 39/39 runtime and 39/39 syntax checks. This is evidence for the prior 13-test revision only, not for the batch 5 19-test source revision.

The user also ran `engcrate validate`: six Markdown files checked, validation passed. The working tree was clean and the local branch was synchronized with its remote before this documentation update.

Docker image IDs, architecture, distribution releases and utility versions are recorded in `experiments/posix-utility-portability-baseline/experiment.md`.

The earlier four-test revision (28/28 runtime and 28/28 syntax), the `mkdir`/`rm` 14/14 results, and the 13-test 91/91 matrix remain historical evidence for their respective revisions only. They are not added to the verified batch 4 16-test totals. The verified batch 4 16-test revision passed 112/112 runtime and 112/112 syntax checks across seven contexts. No overall POSIX utility portability, universal conformance or BSD compatibility claim is justified.

## Previous experiment results

POSIX Shell Portability Baseline:

- Runtime: 30 passed, 0 failed.
- Syntax: 30 passed, 0 failed.
- Static analysis: 11 passed, 0 failed.
- Additional Docker verification: 30 runtime checks and 30 syntax checks passed across Debian Trixie Slim, Alpine and BusyBox images.

These results apply only to the documented test suite and tested environments. They do not establish universal POSIX compliance or BSD compatibility.

## Experiment 002 closure and remaining independent task

The audit correction to `tr.sh` is complete. The combined `tr -ds` test now provides repeated spaces after deletion, requiring squeeze to reduce them. The corrected nine-test suite passed in all seven contexts: 63/63 runtime and 63/63 syntax checks, with zero failures.

The POSIX utility records include specification links for all 21 implemented utilities and standardized reproduction commands. The corrected batch 5 19-test revision passed 133/133 runtime and 133/133 syntax checks across seven contexts. The corrected batch 6 21-test revision passed 147/147 runtime and 147/147 syntax checks across seven contexts, with zero failures. A later supplemental local verification of the same 21-test suite passed 21/21 runtime under local `/bin/sh` (Dash), explicit Dash and Bash POSIX mode, and 20/21 under POSH; syntax passed 21/21 in all four contexts. The POSH failure was isolated to `pwd.sh`: POSH rewrote `PWD` from the logical symlink path to its physical path on startup, after which builtin `pwd -L` returned the physical path; external `/bin/pwd -L` returned the logical path. This is an observed behavior, not yet classified as a POSIX violation or a test defect. The 13-test 91/91 and nine-test 63/63 matrices remain historical evidence for their respective source revisions. Raw stdout/stderr logs were not retained as repository artifacts; the commands in the experiment records are reproduction instructions.

The POSIX Shell Baseline runner's executable mode is `100755`. Its deliberate missing-prerequisite failure path is verified for all four mandatory tools. The task is closed within the documented Linux test scope.

## Experiment 001 closure and next laboratory task

The POSIX Shell Baseline runner's deliberate missing-prerequisite failure path is closed after the three-image pre-validation and four successful negative cases. This task remains separate from the completed POSIX Utility Portability Baseline and is not counted as a failure or pending item in Experiment 002. The next experiment requires a separately defined and approved scope. Do not infer BSD compatibility from the Linux-only evidence collected so far.


## Batch 5 verification correction

The first nineteen-test matrix yielded 125/133 runtime passes and 133/133 syntax passes. All seven `env.sh` failures came from rejecting the child shell's automatically maintained `PWD` after `env -i`; the additional Bash POSIX `pwd.sh` failure came from running builtin `pwd -P` before the external logical-path check, which changed exported `PWD` to the physical path. Both test expectations have been corrected in the batch 5 branch. The corrected nineteen-test source revision subsequently passed all seven contexts: 133/133 runtime and 133/133 syntax checks, with zero failures. The earlier 125/133 result remains historical evidence for the superseded test revision only.


## Batch 6 implementation status

The 21-test revision is published on `experiment/utility-batch-6-builtins`. New tests `printf.sh` and `test.sh` distinguish shell builtins from external utilities using direct invocation and `env` lookup. The runner inventory is exactly 21, and `printf.sh`, `test.sh` and `run.sh` retain Git mode `100755`. The immediately preceding 19-test suite passed the required Docker pre-validation: 57/57 runtime and 57/57 syntax checks across Debian Trixie Slim, Alpine and BusyBox standalone. The corrected 21-test revision passed the full seven-context matrix: 147/147 runtime and 147/147 syntax checks, with zero failures. The local Engcrate validation and final documentation consistency checks were completed successfully; the experiment is closed for its documented scope.


Batch 6 initial verification found a test-oracle defect: 140/147 runtime checks passed and 147/147 syntax checks passed across seven contexts. All seven runtime failures were the `printf` format-reuse expectation including a final newline absent from actual output. The expected fixture was corrected in commit `19954ae367473a7ad08b4f5673c2e86e2c662d69`. The corrected 21-test source revision subsequently passed 147/147 runtime and 147/147 syntax checks across all seven contexts, with zero failures. The initial failed run remains historical evidence for the superseded fixture.


## Manual Portability CI

The manual portability workflow and its required test suites are integrated into `main` by PR #2, squash merge commit `15e48515b5e0a91e99f5ea4457f041846da1d815`. The integration adds the workflow, the existing ten-test POSIX shell baseline, the existing 21-test POSIX utility baseline, and their relevant experiment records. It provides selectable Debian, Alpine, BusyBox, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD targets, plus shell/utilities/both suite selection. The matrix is generated from the selected target and limited to one concurrent job. The workflow has no automatic push, pull-request or scheduled trigger.

GitHub reports the workflow as active on the default branch. Initial run #5 exposed two isolated issues; both corrections were subsequently verified by successful run #6 and integrated into `main` by PR #4. Debian runs the full existing multi-shell shell runner; other targets run the ten existing shell test scripts directly under native `/bin/sh`, each in an isolated temporary workspace. All targets can run the existing 21-test utility suite under native `/bin/sh`. The CI utility suite does not run under POSH; the later local POSH utility verification is separate evidence documented below and in the experiment record. BSD results are exploratory and must not be treated as compatibility claims. Design and limitations are recorded in `projects/shvautt/notes/manual-portability-ci.md`.


### First manual portability CI execution

Workflow run [#5 / 52199391147](https://github.com/marcelositr/ShVautt/actions/runs/52199391147) executed all eight targets with both suites. Six jobs passed: Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD and OpenBSD.

Debian passed all 30 shell syntax checks and all 21 utility runtime/syntax checks, but POSH had one runtime failure in `traps.sh`: the external `kill` utility was absent. Dash and Bash POSIX mode passed. The workflow package list was corrected to install `procps`; the correction was verified in successful run #6.

NetBSD passed all ten shell runtime/syntax checks and all 21 utility syntax checks, but had one utility runtime failure in `pwd.sh`. The test incorrectly assumed that NetBSD `sh`'s builtin `cd` retained a logical symlink path. NetBSD's manual documents that its builtin `cd` does not support `-L`. The test was revised to initialize a fresh selected shell with a valid logical `PWD`, isolating builtin and external `pwd -L` from `cd` behavior; the correction was verified in successful run #6.

Run #5 is historical exploratory evidence for the pre-correction revision. Run #6 subsequently verified the corrected workflow across all eight targets; no general compatibility claim is made.


### Assistant-side smoke-check limitation

The revised `pwd.sh` passed a limited smoke check under the assistant container's `/bin/sh` and Bash POSIX mode. That check is not Docker or NetBSD evidence. The assistant container did not provide Docker, and the required three-image Docker pre-validation was not performed before this temporary smoke check. This was a workflow-order deviation. No files were created or changed in the user's local environment. Before further test artifacts or test-file changes, run the existing utility suite in Debian Trixie Slim, Alpine and BusyBox standalone using each image's native `/bin/sh`; do not treat the assistant-side smoke check as a substitute.


## Engcrate instance recovery and validation incident

On 2026-12-27 (local time), the ShVautt working directory no longer contained its local `.engcrate/instance.json` marker or root `.gitignore`. The original instance identity was recovered from earlier recorded evidence and restored locally:

- Instance ID: `88d5f8da-7ea9-474e-86f5-613515d5ad60`.
- Original marker creation timestamp: `2026-12-27T19:21:52.916586562Z`.
- The root `.gitignore` was restored from the official Engcrate instance template.
- `engcrate instance register "$HOME/ShVautt" --label ShVautt` succeeded.
- `engcrate instance current` resolved the original instance through the nearest ancestor marker.
- `engcrate doctor --json` reported `healthy: true`, a valid global registry and two valid instance entries.

The second registry entry, `~/ShVautt/--help` (instance ID `b8398502-6edb-408d-9850-88e184ee1446`), was created when `engcrate init --help` was mistakenly treated as a help query. This CLI does not support that subcommand form; it interpreted `--help` as a destination path and initialized a real instance. The entry and directory were deliberately preserved pending explicit approval to remove them.

The cause of the original `.engcrate` and `.gitignore` disappearance remains unknown. The available shell history, Git state and registry evidence did not establish a responsible command or process. Do not attribute the loss to Git checkout/reset/clean or another cleanup operation without new evidence.

The first `engcrate validate` after recovery checked seven Markdown files and found one schema error in `notes/manual-portability-ci.md`: its `created_at` and `updated_at` values were date-only strings, while the official Engcrate document schema requires RFC 3339 date-time values. The note's original creation time was not available; its date was normalized to `2026-12-27T00:00:00Z` rather than inventing a time of day. Its update timestamp was set to the actual correction time. The validation failure is not evidence of corruption in the instance registry.

The local `.engcrate` marker, `.gitignore` and accidental `--help/` directory are instance-local artifacts and must not be committed as repository content. The incident is not closed until the corrected Markdown passes `engcrate validate` and the local Git status is reviewed.

Prevention:
- Consult the installed CLI's actual command documentation/source before assuming conventional `--help` support on a subcommand.
- Do not infer the cause of missing local metadata from a later Git operation without evidence.
- Preserve the original instance UUID and creation timestamp when recovering a marker from authoritative records.
- Run `engcrate doctor` and `engcrate validate` after restoring instance metadata; treat registry health and document-schema validation as separate checks.


## Manual Portability CI: corrected matrix verified and integrated

PR #4 was merged into `main` using squash merge commit `d575229ef447343b78e0679631edc180048e02cb`. The merge integrates the Debian `procps` prerequisite and the isolated logical-`PWD` setup in `pwd.sh`.

The successful manual workflow execution was [run #6](https://github.com/marcelositr/ShVautt/actions/runs/52288958317), on the PR branch at revision `70b8947e192921aaf8ba4c34bf8f23b85768adbd`. All eight target jobs passed: Debian Trixie, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD. Debian reported 30/30 shell runtime, 30/30 shell syntax and 11/11 static checks, plus 21/21 utility runtime and 21/21 utility syntax checks. NetBSD reported 10/10 shell runtime and syntax, plus 21/21 utility runtime and syntax. The other six target jobs also completed successfully.

Run #7 (ID `52289957961`) was cancelled and is not counted as a test result. Run #6 is the successful full-matrix evidence. BSD results remain exploratory evidence for the tested revisions and environments, not a general compatibility claim.


## Supplemental local POSH utility verification

After the successful seven-context batch 6 matrix and manual CI run #6, the user supplied a separate local verification of the 21-test utility suite across four shell invocation contexts:

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 21/21 | 21/21 |
| Explicit Dash | 21/21 | 21/21 |
| POSH | 20/21 | 21/21 |
| Bash POSIX mode | 21/21 | 21/21 |
| **Total** | **83/84** | **84/84** |

The sole runtime failure occurred in POSH at `pwd.sh`. POSH rewrote `PWD` from the logical symlink path to the physical path during shell startup. Consequently, builtin `pwd -L` returned the physical path, while external `/bin/pwd -L` returned the logical path. The syntax checks passed in all four contexts.

Classification: **observed, unclassified**. The evidence does not yet establish whether this is POSH-specific startup behavior permitted by POSIX, a POSH defect, or a test assumption that needs refinement. Do not weaken the test or label POSH non-conforming before comparing the behavior with the applicable POSIX.1-2024 shell and `pwd` requirements. This supplemental local run is not part of GitHub Actions run #6 and does not change its successful result.
