# Experiment: POSIX Utility Portability Baseline

## Objective

Investigate portability differences among commonly used POSIX command-line utilities across GNU and BusyBox implementations.

Identify non-portable options, implementation-specific behavior and differences in standard output, standard error and exit status that can affect portable shell scripts.

## Hypothesis

A script that uses interfaces and behavior specified by the selected POSIX utility specifications should behave consistently across conforming implementations, provided its inputs, locale and environment are controlled.

Successful execution alone is not sufficient evidence: each test must verify the expected output, error behavior and exit status where applicable.

## Scope and constraints

Initial environments:

- Debian Trixie Slim, representing the GNU userland.
- Alpine Linux, using its native BusyBox applets.
- BusyBox standalone image, using its native BusyBox applets.

The Alpine and standalone BusyBox images are separate distribution/build contexts but share the BusyBox implementation family. They must not be counted as independent utility implementations.

Initial candidate utilities:

- File and directory: `cat`, `cmp`, `mkdir`, `rm`, `pwd`.
- Text processing: `cut`, `grep`, `sed`, `tr`, `wc`.
- Sorting: `sort`, `uniq`.
- File search: `find`.
- Path handling: `basename`, `dirname`.
- Streams: `head`, `tail`.
- Environment and date: `env`, `date`.
- Builtin/external overlap: `printf`, `test`, with the execution form identified explicitly.

The initial implementation slice covered `mkdir` and `rm`. The first utility batch added `cat` and `cmp`, producing a verified four-test revision. The second utility batch added `cut`, `grep`, `sed`, `tr` and `wc`; the resulting nine-test revision passed its complete local and Docker verification matrix. At that stage, the remaining candidate inventory had not yet been implemented.

The final utility list and each test case must be checked against the selected POSIX specification before implementation. Batch 3 added `sort`, `uniq`, `head` and `tail`; its 13-test revision passed the complete seven-context verification matrix. Batch 4 added `find`, `basename` and `dirname`; the resulting 16-test revision passed 112/112 runtime and 112/112 syntax checks. Batch 5 added `pwd`, `env` and `date`; its corrected 19-test revision passed all seven contexts: 133/133 runtime checks and 133/133 syntax checks, with zero failures. Batch 6 added `printf` and `test`; the corrected 21-test revision passed its seven-context verification matrix with 147/147 runtime and 147/147 syntax checks.

### POSIX references for the implemented utilities

- POSIX.1-2024, `cat`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/cat.html
- POSIX.1-2024, `cmp`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/cmp.html
- POSIX.1-2024, `mkdir`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/mkdir.html
- POSIX.1-2024, `rm`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/rm.html
- POSIX.1-2024, `cut`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/cut.html
- POSIX.1-2024, `grep`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/grep.html
- POSIX.1-2024, `sed`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/sed.html
- POSIX.1-2024, `tr`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/tr.html
- POSIX.1-2024, `wc`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/wc.html
- POSIX.1-2024, `sort`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/sort.html
- POSIX.1-2024, `uniq`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/uniq.html
- POSIX.1-2024, `head`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/head.html
- POSIX.1-2024, `tail`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/tail.html
- POSIX.1-2024, `find`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/find.html
- POSIX.1-2024, `basename`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/basename.html
- POSIX.1-2024, `dirname`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/dirname.html
- POSIX.1-2024, `pwd`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/pwd.html
- POSIX.1-2024, `env`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/env.html
- POSIX.1-2024, `date`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/date.html
- POSIX.1-2024, `printf`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/printf.html
- POSIX.1-2024, `test`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/test.html

The `cmp - -` case is excluded because the specification defines the result as undefined when both operands refer to standard input. For `cmp -s`, the suite asserts silent behavior for differing files, but does not impose a standard-error requirement on error cases where the specification leaves the diagnostic unspecified.

Initial constraints:

- Linux only. BSD is outside this experiment's initial execution scope.
- Use `LC_ALL=C` and a controlled timezone where relevant.
- Do not assume GNU-specific options or behavior.
- Do not install additional packages in the test images merely to make a test pass.
- Do not treat missing utilities or applets as successful tests.
- Keep shell builtins distinct from external utilities. In particular, `read` is not part of this utility experiment; `printf` and `test` require explicit builtin/external identification.
- Do not modify the completed POSIX Shell Portability Baseline experiment.

## Environment

## Verified execution environments

The audit-corrected nine-test revision and the later 13-test revision were executed in all seven contexts. Each historical matrix passed all runtime tests and syntax checks. The user supplied the complete terminal output for those local and Docker contexts in the conversation. The runner's `TEST_SHELL` selection is applied to both syntax checking and runtime execution of each test script. Immediately before batch 4 files were added, the existing 13-test suite was also pre-validated in the three native Docker contexts; each reported 13/13 runtime and 13/13 syntax checks. This is pre-validation evidence for the previous source revision, not verification of the current 16-test revision.

| Context | Test shell | Utility implementation |
|---|---|---|
| Local `/bin/sh` | Dash | GNU coreutils |
| Local explicit Dash | Dash | GNU coreutils |
| Local POSH | POSH | GNU coreutils |
| Local Bash POSIX | Bash `--posix` | GNU coreutils |
| Debian Trixie Slim container | Native `/bin/sh` (Dash) | GNU coreutils |
| Alpine container | Native `/bin/sh` (BusyBox ash) | BusyBox applets |
| BusyBox standalone container | Native `/bin/sh` (BusyBox sh) | BusyBox applets |

The local `/bin/sh` and explicit Dash runs exercise the same shell implementation and are separate invocation contexts, not independent shell implementations. Alpine and BusyBox standalone are separate image/build contexts but share the BusyBox implementation family.

### Captured environment metadata

- Host: Debian GNU/Linux 13 (Trixie), `x86_64`; `/bin/sh` resolves to Dash.
- Host package versions: Bash `5.2.37-2+b10`; coreutils `9.7-3`; Dash `0.5.12-12`; POSH `0.14.1`.
- Debian image: `debian:trixie-slim`; image ID and repository digest `sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979`; Debian GNU/Linux 13.8; `amd64`; coreutils `9.7-3`; Dash `0.5.12-12`.
- Alpine image: `alpine:latest`; image ID and repository digest `sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e`; Alpine `3.25.1`; `amd64`; BusyBox `1.38.0` (2026-12-01 build).
- BusyBox image: `busybox:latest`; image ID and repository digest `sha256:850f8d5ddea5167d5818f023fbbf809d9dcffc9d3c844e597e26b27b401ab7d5`; `amd64`; BusyBox `1.38.0` (2026-05-13 build).

The runner sets `LC_ALL=C` and `TZ=UTC0`. Docker inspection reported matching image IDs and repository digests for these three tags at the time of verification. These values identify the inspected image manifests; they are not claims that mutable tags will resolve to the same images indefinitely.

## Execution

The current source revision contains twenty-one independent utility scripts. The original four-test, verified nine-test, verified 13-test, verified 16-test and verified 19-test revisions are retained as historical verification evidence:

- `tests/run.sh`: runner, syntax checks, runtime checks and temporary workspace management. It requires `mkdir`, `rm`, `cmp` and `ln` as harness prerequisites; `cmp` is used by `cat.sh` to compare captured byte streams.
- `tests/cat.sh`: sequential file concatenation, stdin with and without operands, repeated `-`, empty input, no final newline, `-u`, and missing-file status. The test uses `cmp -s` as a byte-exact oracle; this is a harness dependency, not the utility behavior under test.
- `tests/cmp.sh`: identical files, first differences, multiple differing bytes with `-l`, silent `-s`, prefix/EOF behavior, stdin and missing-file error status.
- `tests/mkdir.sh`: directory creation, existing directory and file destinations, multiple operands, `-p` behavior and missing-parent failure.
- `tests/rm.sh`: file removal, multiple operands, missing paths, `-f`, no operands with `-f`, and recursive removal.
- `tests/cut.sh`: byte, character and field selection, delimiters, `-s`, overlapping/out-of-order selection lists and stdin.
- `tests/grep.sh`: BRE, ERE, multiple patterns, inversion, stdin, no-match status and missing-file error status.
- `tests/sed.sh`: address selection, substitution, deletion, `-n`, multiple `-e` scripts and stdin.
- `tests/tr.sh`: character translation, deletion, squeezing, POSIX character classes and combined delete/squeeze options.
- `tests/wc.sh`: line, word, byte and character counts, combined options and stdin.
- `tests/sort.sh`: lexical, reverse, numeric and unique ordering, multiple operands and stdin.
- `tests/uniq.sh`: adjacent duplicate suppression, counts, duplicate-only and unique-only selection, stdin.
- `tests/head.sh`: selected line count, default count, oversized count and stdin.
- `tests/tail.sh`: selected line count, zero lines, default count, oversized count, `+N` and stdin.
- `tests/find.sh`: recursive traversal, `-name`, `-type f`, `-type d`, combined predicates, explicit/default `-print`, multiple starting paths, paths containing spaces and missing-root diagnostics. The runner prepares its deterministic directory fixture.
- `tests/basename.sh`: plain, relative and absolute names, trailing slashes, matching/non-matching suffixes, suffix equal to the full name, root and spaces.
- `tests/dirname.sh`: plain, relative and absolute paths, trailing slashes, root, empty string and spaces.
- `tests/pwd.sh`: shell builtin and external utility logical/physical paths through a symbolic link, including default logical mode.
- `tests/env.sh`: environment display, inherited and isolated assignments, utility arguments, status propagation and missing-utility handling.
- `tests/date.sh`: POSIX date conversions, literal text, newline and range checks, and UTC mode.
- `tests/printf.sh`: shell builtin and external utility formats, repeated format operands, `%b` escape processing, exact stdout/stderr and no implicit newline.
- `tests/test.sh`: shell builtin and external utility string, integer and file predicates, including expected true/false exit statuses.

The runner prepares the recursive-removal directory fixture for `rm.sh` and the deterministic directory/file tree for `find.sh`. This is harness setup using `mkdir`, not an observation used as the expected result for either utility. The dependency is explicit because POSIX shell has no directory-creation builtin. The `rm.sh` and `find.sh` test scripts do not invoke `mkdir`.

The runner requires `mkdir` and `rm` for temporary workspace setup and cleanup, `cmp` as a byte-comparison oracle used by `cat.sh`, `basename.sh` and `dirname.sh`, and `ln` to prepare the symbolic-link fixture for `pwd.sh`. These are harness prerequisites and must not be confused with the utility behavior under test. `cmp.sh` tests the selected `cmp` implementation directly through its observable output and status.

Each test captures standard output and standard error separately and checks exit status and filesystem effects for its selected cases.

## Verification

### Current implementation revision: twenty-one utilities (batch 6 matrix verified)

Batch 6 adds `printf` and `test` to the corrected, verified 19-test batch 5 revision. The 21-test runner passed the complete seven-context matrix: 21/21 runtime and 21/21 syntax checks in every context, totaling **147/147 runtime and 147/147 syntax checks**, with zero failures. The four local contexts contributed 84/84 checks in each category; the three Docker contexts contributed 63/63. The contexts were local `/bin/sh` (Dash), explicit Dash, POSH, Bash POSIX mode, Debian Trixie Slim native `/bin/sh`, Alpine native `/bin/sh` (BusyBox ash), and BusyBox standalone native `/bin/sh`. This represents four shell implementation families: Dash, POSH, Bash POSIX mode and BusyBox ash/sh. The local `/bin/sh` and explicit Dash runs are separate invocation contexts using Dash; Alpine and BusyBox standalone are separate image/build contexts using BusyBox. Batch 5's corrected 19-test revision remains historical evidence at 133/133 runtime and 133/133 syntax checks.

### Historical verified revision: sixteen utilities

Batch 4 added `find`, `basename` and `dirname` to the verified 13-test suite. The 16-test revision passed in all seven execution contexts:

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 16/16 | 16/16 |
| Local explicit Dash | 16/16 | 16/16 |
| Local POSH | 16/16 | 16/16 |
| Local Bash POSIX mode | 16/16 | 16/16 |
| Debian Trixie Slim native `/bin/sh` (Dash) | 16/16 | 16/16 |
| Alpine native `/bin/sh` (BusyBox ash) | 16/16 | 16/16 |
| BusyBox standalone native `/bin/sh` | 16/16 | 16/16 |
| **Total** | **112/112** | **112/112** |

All seven executions completed with zero failures. The four local contexts contribute 64/64 runtime and 64/64 syntax checks; the three Docker contexts contribute 48/48 runtime and 48/48 syntax checks. The local `/bin/sh` and explicit Dash runs are separate invocation contexts using the same shell implementation. Alpine and BusyBox standalone are separate image/build contexts in the BusyBox implementation family. The matrix represents four shell implementation families: Dash, POSH, Bash POSIX mode and BusyBox ash/sh, not seven independent implementations.

The complete terminal output for all seven executions was supplied by the user in the conversation. Raw stdout/stderr logs were not retained as repository artifacts. The exact reproduction commands are listed below.

The user also confirmed the local repository state after execution: branch `experiment/utility-batch-4-find-paths` at `4b4f521`, aligned with origin, clean working tree, and `engcrate validate` reporting six Markdown files checked with validation passed.

Immediately before batch 4 executable files were created, the previous 13-test revision passed Docker pre-validation in all three native container contexts (39/39 runtime and 39/39 syntax). That remains historical pre-validation evidence and is not added to the current 16-test totals.

### Historical verified revision: thirteen utilities

The 13-test revision (`cat`, `cmp`, `cut`, `grep`, `head`, `mkdir`, `rm`, `sed`, `sort`, `tail`, `tr`, `uniq` and `wc`) passed all tests and syntax checks in each of the seven execution contexts.

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 13/13 | 13/13 |
| Local explicit Dash | 13/13 | 13/13 |
| Local POSH | 13/13 | 13/13 |
| Local Bash POSIX mode | 13/13 | 13/13 |
| Debian Trixie Slim native `/bin/sh` (Dash) | 13/13 | 13/13 |
| Alpine native `/bin/sh` (BusyBox ash) | 13/13 | 13/13 |
| BusyBox standalone native `/bin/sh` | 13/13 | 13/13 |
| **Total** | **91/91** | **91/91** |

All seven executions completed with zero test failures. The four local contexts contribute 52/52 runtime and 52/52 syntax checks; the three Docker contexts contribute 39/39 runtime and 39/39 syntax checks. Local `/bin/sh` and explicit Dash are separate invocation contexts using the same shell implementation. Alpine and BusyBox standalone are separate image/build contexts in the BusyBox implementation family. The matrix represents four shell implementation families: Dash, POSH, Bash POSIX mode and BusyBox ash/sh.

The matrix was executed against the 13-test source revision at commit `0b82bd0692998b2df79a1e6dde6df1d4a70ce5db`; the subsequent documentation-only commit clarified the inventory. The user supplied the complete terminal results in the conversation. Raw stdout/stderr logs were not retained as repository artifacts.

The local Engcrate check reported: `Checked 6 Markdown files`, `Validation passed`. The local working tree was clean and the branch was synchronized with `origin/experiment/utility-batch-3-sort-streams` at `54135e3` before this documentation update.

### Historical verified revision: nine utilities

The audit-corrected nine-test source revision passed all nine tests in all seven recorded execution contexts:

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 9/9 | 9/9 |
| Local explicit Dash | 9/9 | 9/9 |
| Local POSH | 9/9 | 9/9 |
| Local Bash POSIX mode | 9/9 | 9/9 |
| Debian Trixie Slim native `/bin/sh` (Dash) | 9/9 | 9/9 |
| Alpine native `/bin/sh` (BusyBox ash) | 9/9 | 9/9 |
| BusyBox standalone native `/bin/sh` | 9/9 | 9/9 |
| **Total** | **63/63** | **63/63** |

All seven executions completed with zero reported test failures. The four local runs contribute 36/36 runtime and 36/36 syntax checks; the three native Docker runs contribute 27/27 runtime and 27/27 syntax checks. The local `/bin/sh` and explicit Dash runs are separate invocation contexts using the same shell implementation. Alpine and BusyBox standalone are separate image/build contexts in the same BusyBox implementation family. The matrix therefore represents four shell implementation families: Dash, POSH, Bash POSIX mode and BusyBox ash/sh.

The current verified nine-test revision covers `cat`, `cmp`, `cut`, `grep`, `mkdir`, `rm`, `sed`, `tr` and `wc`. The corrected `tr.sh` case passed in all seven contexts. The runner sets `LC_ALL=C` and `TZ=UTC0`. Docker image IDs, architecture, distribution releases and utility versions are recorded in the Environment section. Registry manifest digests were not captured.

### Historical verified revision: four utilities

Before the text utility batch, the four-test revision (`cat`, `cmp`, `mkdir`, `rm`) passed 28/28 runtime checks and 28/28 syntax checks across the same seven contexts. These historical results are not added to the historical nine-test 63/63 matrix. They apply only to the earlier four-test source revision.

### Historical revision: `mkdir` and `rm` only

The earlier two-test revision passed 2/2 runtime and 2/2 syntax checks in seven invocation contexts (14/14 each). Those results remain historical evidence for that revision only; they are superseded by the current four-test matrix and must not be added to its totals.

The historical results do not establish overall POSIX utility compliance, BSD compatibility or portability beyond the utilities, inputs and environments actually tested.


## Reproduction commands and evidence provenance

The complete terminal output for the corrected seven-context run was supplied by the user in the conversation. It has not been saved as a raw log artifact in the repository. The commands below are standardized reproduction commands for the current runner, not a claim that they are byte-for-byte copies of a retained shell transcript.

Run from the repository root:

```sh
./experiments/posix-utility-portability-baseline/tests/run.sh
TEST_SHELL=dash ./experiments/posix-utility-portability-baseline/tests/run.sh
TEST_SHELL=posh ./experiments/posix-utility-portability-baseline/tests/run.sh
TEST_SHELL=bash TEST_SHELL_OPTION=--posix ./experiments/posix-utility-portability-baseline/tests/run.sh
```

Run each container with its native `/bin/sh` and the repository mounted read-only:

```sh
docker run --rm -v "$PWD:/work:ro" -w /work debian:trixie-slim /bin/sh experiments/posix-utility-portability-baseline/tests/run.sh
docker run --rm -v "$PWD:/work:ro" -w /work alpine:latest /bin/sh experiments/posix-utility-portability-baseline/tests/run.sh
docker run --rm -v "$PWD:/work:ro" -w /work busybox:latest /bin/sh experiments/posix-utility-portability-baseline/tests/run.sh
```

The runner itself sets `LC_ALL=C` and `TZ=UTC0`. The local shell variants use `TEST_SHELL` and, for Bash POSIX mode, `TEST_SHELL_OPTION`. The container commands deliberately invoke each image's native `/bin/sh`; they do not install dependencies or replace the image shell.

Current evidence consists of the user-supplied terminal output showing 21/21 runtime and 21/21 syntax checks in each of the seven contexts, plus the inspected Docker image metadata and repository digests recorded above. No raw stdout/stderr log files were retained as repository artifacts. The standardized commands above allow the matrix to be reproduced.

## Evaluation

Compare each implementation against the documented expected behavior, not against another implementation's output alone.

Classify observations as:

- POSIX-required behavior.
- Implementation extension.
- Implementation difference permitted by the specification.
- Missing utility or applet.
- Test defect or inconclusive result.

Do not infer general distribution compatibility from a limited set of utility tests.

## Conclusion

The corrected batch 6 21-test revision passed 147/147 runtime checks and 147/147 syntax checks across seven execution contexts, with zero failures. The final inventory contains the 21 utilities listed above, including explicit builtin/external coverage for `printf` and `test`. The user subsequently confirmed that the local branch was synchronized with `origin/experiment/utility-batch-6-builtins`, the working tree was clean, and `engcrate validate` passed for six Markdown files. This closes the original seven-context matrix for its documented scope, not the later supplemental POSH observation recorded below. These results do not establish overall utility portability, universal POSIX compliance or BSD compatibility.


## Batch 5 verification correction: shell-generated environment and logical PWD

The first seven-context run of the nineteen-test revision produced 125/133 runtime passes and 133/133 syntax passes. The eight runtime failures were test-expectation defects, not evidence of utility non-conformance: `env.sh` rejected the `PWD` variable created by the child shell after `env -i`, in all seven contexts; `pwd.sh` failed only in Bash POSIX mode because its earlier builtin `pwd -P` changed the exported `PWD` from the logical symlink path to the physical path before external `pwd -L` was invoked.

The `env.sh` correction checks the child's explicit `PATH` and `SHVAUTT_ONLY` values and verifies that inherited `SHVAUTT_INHERITED` is absent, without treating shell-maintained variables such as `PWD` as leaked entries. The `pwd.sh` correction runs external `env pwd -L` and `env pwd -P` before invoking shell builtin `pwd -P`. The corrected 19-test revision subsequently passed all seven contexts: 133/133 runtime and 133/133 syntax checks, zero failures.


## Batch 6 implementation: builtin and external `printf` and `test`

Batch 6 adds `printf.sh` and `test.sh`; the runner's expected inventory is now 21 scripts. Each test invokes the shell builtin directly and forces external utility lookup through `env`. `printf.sh` checks `%s`, `%d`, `%%`, repeated format operands, `%b` escapes, exact output boundaries and the absence of an implicit newline. `test.sh` checks string, integer and file predicates plus expected status 0/1, with no output. All three changed executable files (`printf.sh`, `test.sh`, `run.sh`) are stored with Git mode `100755`.

Immediately before creating these files, the previous 19-test suite passed Docker pre-validation in Debian Trixie Slim, Alpine and BusyBox standalone: 57/57 runtime and 57/57 syntax checks, with no files created during that pre-validation. The initial seven-context run of the 21-test revision reported 140/147 runtime and 147/147 syntax checks. All seven runtime failures were the same `printf` expected-output newline mismatch; the test fixture was corrected by removing the expected newline. The corrected 21-test revision then passed the complete seven-context matrix: 147/147 runtime and 147/147 syntax checks, zero failures. The Docker pre-validation remains evidence for the previous 19-test revision only.


### Batch 6 initial verification failure and correction

The first seven-context run of the 21-test source revision produced 140/147 runtime passes and 7/147 runtime failures; syntax passed 147/147. Each context failed only at `shell printf format reuse`. The expected-output fixture used `printf '%s\\n'` even though the tested format string `%s:%d;` emits no final newline. This was a test-oracle defect, not a shell portability difference. The expected fixture was corrected to use `printf '%s' 'one:1;two:2;'`, matching the command's exact output boundary. The correction was published in commit `19954ae367473a7ad08b4f5673c2e86e2c662d69`. The corrected source revision subsequently passed all seven contexts: 147/147 runtime and 147/147 syntax checks, with zero failures. The initial failed run remains historical evidence for the superseded test fixture.


## First GitHub Actions portability run

Workflow run: [#5 / 52199391147](https://github.com/marcelositr/ShVautt/actions/runs/52199391147), dispatched on `main` with all eight targets and both suites.

| Target | Shell suite | Utility suite | Job |
|---|---|---|---|
| Debian Trixie | 29/30 runtime; 30/30 syntax | 21/21 runtime; 21/21 syntax | Failed |
| Alpine | 10/10 runtime; 10/10 syntax | 21/21 runtime; 21/21 syntax | Passed |
| BusyBox | 10/10 runtime; 10/10 syntax | 21/21 runtime; 21/21 syntax | Passed |
| Void glibc | 10/10 runtime; 10/10 syntax | 21/21 runtime; 21/21 syntax | Passed |
| Void musl | 10/10 runtime; 10/10 syntax | 21/21 runtime; 21/21 syntax | Passed |
| FreeBSD | 10/10 runtime; 10/10 syntax | 21/21 runtime; 21/21 syntax | Passed |
| OpenBSD | 10/10 runtime; 10/10 syntax | 21/21 runtime; 21/21 syntax | Passed |
| NetBSD | 10/10 runtime; 10/10 syntax | 20/21 runtime; 21/21 syntax | Failed |

Six of eight jobs passed both suites. The two failures were isolated:

- Debian POSH could not find the external `kill` utility in `traps.sh`. Dash and Bash POSIX mode passed that test. The Debian container installed Bash, POSH and devscripts but omitted the package providing the external `kill` command. The workflow now adds `procps`; the test itself is unchanged.
- NetBSD passed all ten shell tests and all utility syntax checks. Its only utility runtime failure was the shell builtin `pwd -L` assertion in `pwd.sh`. NetBSD's current `sh(1)` documentation explicitly states that its builtin `cd` does not support logical `-L` behavior and caches an almost-absolute path. The original test entered a symlink using `cd` and then assumed that the shell retained that logical path. That assumption coupled `pwd` testing to a separate `cd` implementation detail.

The `pwd.sh` correction starts a fresh instance of the selected test shell with a valid logical `PWD` that resolves to the current directory. It then checks builtin `pwd -L` and the default builtin mode independently of the preceding `cd`. The external `pwd -L` check receives the same explicit `PWD`. Physical-mode checks remain unchanged in meaning. No POSIX expectation was weakened; the test now isolates the behavior it claims to measure.

At the time of this initial record, a new manual workflow run was still required. That follow-up was completed successfully in run #6, recorded below. The initial run remains historical evidence only and does not establish BSD compatibility or universal POSIX conformance.


## Manual CI correction: successful eight-target verification

The corrections proposed after run #5 were verified by [workflow run #6](https://github.com/marcelositr/ShVautt/actions/runs/52288958317), executed on revision `70b8947e192921aaf8ba4c34bf8f23b85768adbd`. All eight target jobs passed: Debian Trixie, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD.

Debian results: shell 30/30 runtime, 30/30 syntax, 11/11 static; utilities 21/21 runtime and 21/21 syntax. NetBSD results: shell 10/10 runtime and syntax; utilities 21/21 runtime and syntax. The other six target jobs also passed. Thus the Debian `procps` prerequisite and the isolated logical-`PWD` test correction both passed the complete selected matrix.

Run #7 (ID `52289957961`) was cancelled and is not a test failure. PR #4 was subsequently squash-merged into `main` as `d575229ef447343b78e0679631edc180048e02cb`. BSD results remain exploratory evidence only; this run does not establish general BSD compatibility. The workflow remains manual-only.


## Supplemental local multi-shell verification: POSH `pwd.sh` discrepancy

After the original seven-context batch 6 matrix and successful manual CI run #6, the 21-test utility suite was run locally under four shell invocation contexts. Results supplied by the user:

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 21/21 | 21/21 |
| Explicit Dash | 21/21 | 21/21 |
| POSH | 20/21 | 21/21 |
| Bash POSIX mode | 21/21 | 21/21 |
| **Total** | **83/84** | **84/84** |

The sole runtime failure was POSH's `pwd.sh` case. During startup, POSH rewrote `PWD` from the logical symlink path to its physical path. Builtin `pwd -L` consequently returned the physical path. The external `/bin/pwd -L` returned the logical path. Syntax checks passed in all four contexts.

This is an **observed, unclassified behavior**, not a confirmed POSIX violation and not yet a confirmed test defect. The current evidence does not decide whether POSH's startup rewrite is permitted by POSIX.1-2024, whether the builtin's result is non-conforming, or whether the test setup relies on a shell-state assumption that must be adjusted. Preserve the test expectation until the normative requirements are checked; do not weaken the test or claim POSH non-conformance prematurely.

This supplemental local run is separate from GitHub Actions run #6. Run #6 tested the utility suite under each target's native `/bin/sh`; its Debian multi-shell job applies Dash, POSH and Bash POSIX mode to the shell baseline, not to the utility suite. Therefore run #6 remains a successful CI result and does not cover this local POSH utility discrepancy.

### Follow-up required

Compare POSH startup handling of `PWD`, the shell's logical current working directory, and builtin `pwd -L` against the applicable POSIX.1-2024 shell and `pwd` requirements. Record the normative clauses and POSH version before classifying the observation. If a test defect is established, correct and rerun the suite; if an implementation difference or non-conformance is established, document the evidence without changing the oracle merely to obtain a pass.
