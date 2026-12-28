# POSIX Utility Portability Baseline: Test Plan

## Purpose

Define the utility inventory and verification method for the POSIX utility portability experiment. This plan is maintained alongside implementation and execution evidence.

A test must not be implemented until its expected behavior has been checked against the selected POSIX specification and the exact utility interface being tested.

## Candidate utility inventory

| Group | Utility | Initial verification focus | Status |
|---|---|---|---|
| Files | `cat` | stdin, one or more file operands, repeated `-`, empty input, byte preservation, `-u`, error status | Implemented; verified in seven contexts |
| Files | `cmp` | identical/different files, `-l`, `-s`, prefix/EOF, stdin and exit status | Implemented; verified in seven contexts |
| Directories | `mkdir` | creation, existing path, parent handling, multiple operands | Implemented; current revision passed in seven contexts |
| Files | `rm` | file removal, missing path, force and recursive behavior | Implemented; current revision passed in seven contexts |
| Directories | `pwd` | logical and physical paths; distinguish shell builtin from external utility | Implemented in batch 5; verified in seven contexts |
| Text | `cut` | byte, character and delimiter/field selection under controlled locale | Implemented; verified in seven contexts |
| Text | `grep` | matching, non-matching and error status; basic and extended expressions | Implemented; verified in seven contexts |
| Text | `sed` | address selection, substitution, explicit script and quiet mode | Implemented; verified in seven contexts |
| Text | `tr` | character mapping, deletion and squeezing | Implemented; audit-corrected revision verified in seven contexts |
| Text | `wc` | line, word, byte and character counts with controlled input | Implemented; verified in seven contexts |
| Sorting | `sort` | lexical, numeric, reverse and unique ordering; multiple operands and stdin | Implemented in batch 3; verified in seven contexts |
| Sorting | `uniq` | adjacent duplicate handling and count/duplicate/unique selection | Implemented in batch 3; verified in seven contexts |
| Search | `find` | name/type predicates, traversal, default/explicit print, multiple roots and error status | Implemented in batch 4; verified in seven contexts |
| Paths | `basename` | path extraction, trailing slashes, suffix handling and edge cases | Implemented in batch 4; verified in seven contexts |
| Paths | `dirname` | directory component extraction, trailing slashes and edge cases | Implemented in batch 4; verified in seven contexts |
| Streams | `head` | initial line selection, default/oversized counts and stdin | Implemented in batch 3; verified in seven contexts |
| Streams | `tail` | final line selection, +N/default/zero/oversized counts and stdin | Implemented in batch 3; verified in seven contexts |
| Environment | `env` | environment display, `-i`, variable assignment, utility arguments and exit status | Implemented in batch 5; verified in seven contexts |
| Date | `date` | POSIX format conversions, UTC behavior and output/status without setting the clock | Implemented in batch 5; verified in seven contexts |
| Builtin/external overlap | `printf` | builtin/external identity, format operands and escape handling | Implemented; verified in seven contexts |
| Builtin/external overlap | `test` | builtin/external identity, string, integer and file predicates | Implemented; verified in seven contexts |

## Batch 5: planned cases for `pwd`, `env` and `date`

The batch scope was approved and the three executable tests were added. Before creating them, the unchanged 16-test suite was pre-validated using each image's native `/bin/sh`: Debian Trixie Slim, Alpine and BusyBox standalone each passed 16/16 runtime and 16/16 syntax checks (48/48 in each category overall). The corrected 19-test revision subsequently passed all seven contexts: 133/133 runtime and 133/133 syntax checks, with zero failures.

### `pwd`

- Invoke `pwd -L` directly in the test shell to exercise the shell builtin when provided.
- Invoke `env pwd -L` and `env pwd -P` to force utility lookup/execution rather than shell builtin resolution; `env` executes a utility through the environment's PATH.
- Prepare a real directory and a symbolic link to it. Change into the link through the shell and verify that logical output retains the link path while physical output resolves it.
- Verify the builtin and external forms independently; do not treat one as evidence for the other.
- Verify absolute paths, no dot/dot-dot components, final newline, stdout, stderr and successful status.
- Do not assert the default mode independently of the POSIX rule: when neither option is specified, `pwd` behaves as `-L`.
- If the environment cannot create symbolic links, classify that case as unavailable/inconclusive rather than silently passing it.

### `env`

- With no utility operand, verify that the requested `name=value` entry is printed as a complete line; do not assume environment output ordering.
- Verify that a supplied assignment modifies the inherited environment while unrelated inherited variables remain available.
- Verify that `-i` discards the inherited environment and passes exactly the explicitly supplied assignments to the utility; also verify the no-utility form prints those assignments.
- Verify that a utility receives its arguments and modified environment.
- Verify that the exit status of an invoked utility is propagated.
- Verify the specified not-found status (127) for a missing utility, and diagnostic output on stderr.
- Do not invoke POSIX special built-ins through `env`; POSIX leaves that result undefined.

### `date`

- Use `LC_ALL=C` and controlled `TZ` values.
- Verify a format containing POSIX conversion specifications for year, month, day, hour, minute and second, plus literal text and `%%`.
- Verify that output is newline-terminated and fields are within their valid ranges; do not compare against a hard-coded wall-clock timestamp.
- Verify `-u` by comparing its timezone behavior with an explicit `TZ=UTC0` invocation, using a timezone label or other stable timezone-only observation rather than comparing timestamps from separate calls.
- Capture stdout, stderr and status.
- Never use the date-setting operand. The experiment must not attempt to change the host or container clock.
- Exclude GNU-specific conversion specifiers and options.

### POSIX.1-2024 references for batch 5

- `pwd`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/pwd.html
- `env`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/env.html
- `date`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/date.html

## Implemented batch 5 cases: `pwd`, `env` and `date` (verified in seven contexts)

### `pwd`

- Exercise the shell's `pwd -L` and `pwd -P` forms directly.
- Use `env pwd -L` and `env pwd -P` to exercise the external utility independently of the shell builtin.
- Enter a symbolic link to a real directory and compare logical and physical absolute paths.
- Verify that the default invocation behaves like `-L`.
- Capture stdout, stderr, status and newline-terminated output. If symlink creation is unavailable, fail explicitly as inconclusive rather than silently skipping the case.

### `env`

- Display an explicit assignment without assuming environment output order, while checking that an unrelated inherited variable remains present.
- Verify `-i` with no utility operand and with a utility receiving exactly the explicit `PATH` and test-variable assignments.
- Verify utility arguments, modified environment, propagated exit status and status 127 plus stderr for a missing utility.
- Avoid invoking POSIX special built-ins through `env`.

### `date`

- Verify POSIX `%Y`, `%m`, `%d`, `%H`, `%M`, `%S`, literal text and `%%` under `LC_ALL=C`.
- Check one newline-terminated record and valid numeric field ranges without hard-coding wall-clock values.
- Compare `date -u` with explicit `TZ=UTC0` using `%Z`; never use the date-setting operand.

The runner now requires `ln` as an additional harness prerequisite for the `pwd` symbolic-link fixture. The three new tests capture standard output and standard error separately.

### `cat`

- Copy one file operand byte-for-byte.
- Concatenate multiple operands in command-line order.
- Read standard input when no operands are supplied.
- Read standard input at the position of a `-` operand.
- Accept repeated `-` operands without closing and reopening standard input; the test confirms the stream is not replayed after EOF.
- Preserve empty input and files without a final newline.
- Accept `-u` and preserve the input bytes. Buffering latency is not measured because timing is not a deterministic conformance oracle.
- Return nonzero and produce a diagnostic when an input file does not exist.
- Capture stdout, stderr and exit status.

### `cmp`

- Return status 0 and no output for identical files.
- Return status 1 and report the first difference in default mode.
- With `-l`, report every differing byte; the test uses two differing positions and checks that two report lines are emitted.
- With `-s`, produce no stdout or stderr for differing files and return status 1.
- Return status 1 when one file is a prefix of the other; in the POSIX locale, verify the EOF diagnostic on stderr.
- Read standard input when one operand is `-`.
- Return a status greater than 1 and produce a diagnostic for a missing file.
- Do not test `cmp - -`: POSIX defines the result as undefined when both operands refer to standard input.
- Capture stdout, stderr and exit status, allowing only behavior explicitly permitted by the specification.

The `cat.sh` byte comparisons use `cmp -s` as a test oracle. The runner therefore checks `cmp` as a harness prerequisite. This does not replace the independent behavioral assertions in `cmp.sh`.

## Implemented and verified text utility batch

### `cut`

- Select byte positions with `-b`.
- Select character positions with `-c`.
- Select fields using an explicit delimiter with `-f` and `-d`.
- Verify that lines without the delimiter are preserved by default and suppressed with `-s`.
- Use overlapping and out-of-order selection lists to verify that selected positions are emitted once in input order.
- Read standard input.
- Compare exact output, standard error and status.

### `grep`

- Match lines using a basic regular expression.
- Match lines using an extended regular expression with `-E`.
- Supply multiple patterns with repeated `-e`.
- Invert selection with `-v`.
- Read standard input.
- Verify status 0 for a match, status 1 for no match, and a status greater than 1 plus a diagnostic for a missing file.
- Compare exact output and standard error.

### `sed`

- Select a line by address with `-n` and `p`.
- Perform global substitution on each selected line.
- Delete lines selected by an address expression.
- Supply multiple editing expressions with repeated `-e`.
- Read standard input.
- Compare exact output and standard error.

### `tr`

- Translate characters using corresponding source and destination sets.
- Delete selected characters with `-d`.
- Squeeze repeated selected characters with `-s`.
- Translate using the POSIX `[:lower:]` and `[:upper:]` character classes under `LC_ALL=C`.
- Exercise the POSIX combined delete-and-squeeze form with input that contains repeated destination characters after deletion, proving that both `-d` and `-s` have an observable effect.
- Compare exact output and standard error.

### `wc`

- Count newline characters with `-l`.
- Count words with `-w`.
- Count bytes with `-c`.
- Count characters with `-m` under `LC_ALL=C`.
- Combine `-l` and `-w`.
- Read standard input.
- Parse numeric fields rather than asserting implementation-specific column spacing.
- Compare counts, status and standard error.

## Batch 3 cases: sorting and stream selection

### `sort`

- Sort lines lexically under the runner's `LC_ALL=C` locale.
- Reverse the lexical order with `-r`.
- Sort integer strings numerically with `-n`.
- Suppress duplicate output lines with `-u`.
- Sort records from multiple file operands as one input set.
- Read standard input.
- Compare exact output and standard error.

### `uniq`

- Suppress adjacent repeated lines by default.
- Preserve identical lines when they are not adjacent.
- Select only duplicated groups with `-d`.
- Select only non-duplicated groups with `-u`.
- Count each adjacent group with `-c`; parse count and value fields without depending on leading column padding.
- Read standard input.
- Compare exact output, parsed counts and standard error.

### `head`

- Select the first N lines with `-n N`, using positive decimal counts only.
- Verify the default is ten lines.
- Verify a count larger than the input returns the complete input.
- Read standard input.
- Compare exact output and standard error.

### `tail`

- Select the last N lines with `-n N`.
- Verify `-n 0` produces no output.
- Verify the default is ten lines.
- Verify a count larger than the input returns the complete input.
- Verify `-n +N` begins output at line N.
- Read standard input.
- Compare exact output and standard error.

## Batch 4 cases: search and pathname utilities

### `find`

- Recursively traverse a prepared directory hierarchy.
- Match basenames using `-name` with a quoted pattern.
- Select regular files with `-type f` and directories with `-type d`.
- Combine `-type` and `-name` predicates using implicit AND.
- Verify explicit `-print` and the default print action when no expression is supplied.
- Search multiple starting path operands.
- Preserve and report paths containing spaces; compare result sets without assuming traversal order.
- For a nonexistent starting path, require nonzero status, empty standard output for the isolated missing root, and a diagnostic on standard error.
- The runner prepares the fixture so `find.sh` tests the selected `find` implementation without invoking `mkdir` itself.

### `basename`

- Extract the final component from a plain name and from relative/absolute paths.
- Remove trailing slashes before extracting the component.
- Remove a matching suffix; preserve a non-matching suffix.
- Preserve the name when the suffix equals the entire name.
- Verify the root path and a path containing spaces.
- Compare exact output including the final newline, standard error and status.
- Empty-string and `//` behavior are excluded because POSIX leaves those cases unspecified or implementation-defined.

### `dirname`

- Extract the directory component from plain, relative and absolute path strings.
- Verify trailing-slash handling, root, empty string and paths containing spaces.
- Compare exact output including the final newline, standard error and status.
- `//` is excluded because POSIX permits implementation-defined behavior.

Batch 4 tests are implemented and verified in all seven selected execution contexts: 112/112 runtime checks and 112/112 syntax checks, with zero failures. The prior 13-test suite also passed the required three-image Docker pre-validation immediately before these files were created; that is separately recorded as pre-validation evidence.

## Implemented first-slice cases

### `mkdir`

- Create a new directory.
- Fail when the destination directory already exists.
- Fail when the destination is an existing regular file.
- Create multiple directory operands.
- `mkdir -p` on an existing directory.
- `mkdir -p` for a missing parent hierarchy.
- Fail when the parent is missing and `-p` is not supplied.
- Capture stdout, stderr, status and filesystem effects.

### `rm`

- Remove an existing regular file.
- Remove multiple file operands.
- Fail for a nonexistent path without `-f`.
- Succeed silently for a nonexistent path with `-f`.
- Succeed silently for `rm -f` without operands.
- Remove a prepared directory hierarchy with `rm -r`.
- Capture stdout, stderr, status and filesystem effects.

The recursive-removal fixture is created by the runner before `rm.sh` starts. This is a harness setup dependency on `mkdir`, not an oracle for `rm`. The test script verifies the fixture exists and invokes only `rm` for the recursive-removal operation.

## Exclusions and classification

- `read` is a shell builtin and belongs to shell behavior, not this external utility baseline.
- `printf` and `test` may be shell builtins and external utilities. Every case must state which form is invoked.
- `pwd` may also be provided as a shell builtin. Identify the tested form.
- GNU long options, GNU-only predicates, BusyBox-only options and other extensions are excluded from POSIX conformance cases. They may appear in separately labeled exploratory comparisons.
- An unavailable utility or applet is recorded as unavailable. It is not silently skipped or counted as passed.


## POSIX specification references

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

## Test dimensions

For each selected utility, choose only relevant dimensions:

1. Valid invocation and ordinary input.
2. Empty input or empty operands where defined.
3. Multiple operands and standard-input behavior.
4. Invalid operands and option handling.
5. Exact standard output, including delimiters and trailing newlines.
6. Standard error behavior.
7. Exit status.
8. File-system side effects, where applicable.
9. Locale and timezone sensitivity, where applicable.

Not every utility needs every dimension. The test plan must remain proportional and avoid redundant cases.

## Environment controls

- Set `LC_ALL=C` for deterministic byte ordering and messages where possible.
- Set `TZ=UTC0` for date-related cases.
- Use isolated temporary directories and deterministic input fixtures.
- Record Docker image IDs, architecture, utility versions and implementation identity. Capture registry manifest digests separately when available; do not label Docker `.Id` values as registry digests.
- Do not depend on network access, host files or undeclared packages.

The current runner uses `mkdir` and `rm` as harness prerequisites for workspace setup and cleanup, and `cmp` as the byte-comparison oracle for `cat.sh`. The recursive-removal fixture is prepared by the runner so that `rm.sh` does not invoke `mkdir` as part of the behavior under test. These harness dependencies must be reported separately from utility results.


## Reproduction commands and evidence provenance

The user supplied terminal output for the batch 4 16-test seven-context run in the conversation. Raw stdout/stderr logs were not retained as repository artifacts. The commands below were used for the corrected 19-test source revision; the user supplied the seven-context results, 133/133 runtime and 133/133 syntax checks with zero failures.

From the repository root:

```sh
./experiments/posix-utility-portability-baseline/tests/run.sh
TEST_SHELL=dash ./experiments/posix-utility-portability-baseline/tests/run.sh
TEST_SHELL=posh ./experiments/posix-utility-portability-baseline/tests/run.sh
TEST_SHELL=bash TEST_SHELL_OPTION=--posix ./experiments/posix-utility-portability-baseline/tests/run.sh
docker run --rm -v "$PWD:/work:ro" -w /work debian:trixie-slim /bin/sh experiments/posix-utility-portability-baseline/tests/run.sh
docker run --rm -v "$PWD:/work:ro" -w /work alpine:latest /bin/sh experiments/posix-utility-portability-baseline/tests/run.sh
docker run --rm -v "$PWD:/work:ro" -w /work busybox:latest /bin/sh experiments/posix-utility-portability-baseline/tests/run.sh
```

The runner sets `LC_ALL=C` and `TZ=UTC0`. Container commands use each image's native `/bin/sh`. The corrected batch 5 19-test revision passed in all seven contexts: 133/133 runtime and 133/133 syntax checks. The corrected batch 6 21-test revision passed in all seven contexts: 147/147 runtime and 147/147 syntax checks, zero failures. The four local invocation contexts account for 84/84 checks in each category; the three Docker contexts account for 63/63. This represents four shell implementation families, with local `/bin/sh` and explicit Dash sharing Dash, and Alpine plus BusyBox standalone sharing BusyBox. No raw log files were saved in the repository.

## Result classification

Every result must be classified as one of:

- **PASS:** observed behavior matches the documented POSIX expectation.
- **FAIL:** observed behavior contradicts the documented expectation.
- **DIFFERENCE:** implementations differ in a way permitted by the specification or caused by a documented extension.
- **UNAVAILABLE:** the utility or required applet is absent.
- **INCONCLUSIVE:** the test or environment cannot establish the expected behavior.

A test defect must be corrected and rerun. It must not be reclassified as an implementation failure or pass.

## Approval criteria

The experiment may be concluded only when:

- The tested utility inventory and POSIX references are documented.
- Every implemented case has a defined expected result.
- All selected environments have recorded implementation and version information.
- PASS, FAIL, DIFFERENCE, UNAVAILABLE and INCONCLUSIVE outcomes are reported separately.
- No compatibility claim exceeds the utilities, versions, inputs and environments actually tested.

## Current status

### Current implementation revision: twenty-one utilities (batch 6 matrix verified)

Batch 6 adds `printf` and `test` to the corrected, verified 19-test batch 5 revision. The runner expects 21 tests. The corrected 21-test revision passed all seven original matrix contexts: 21/21 runtime and 21/21 syntax checks in each context, totaling **147/147 runtime and 147/147 syntax checks**, with zero failures. The four local contexts account for 84/84 checks in each category; the three Docker contexts account for 63/63. The contexts are local `/bin/sh` (Dash), explicit Dash, POSH, Bash POSIX mode, Debian Trixie Slim native `/bin/sh`, Alpine native `/bin/sh` (BusyBox ash), and BusyBox standalone native `/bin/sh`. These are seven execution contexts across four shell implementation families: Dash, POSH, Bash POSIX mode and BusyBox ash/sh. Local `/bin/sh` and explicit Dash share Dash; Alpine and BusyBox standalone share BusyBox. A later supplemental local run of this same 21-test suite produced 83/84 runtime and 84/84 syntax passes across four local contexts; POSH failed only the runtime case in `pwd.sh`. That separate observation is documented below and remains unclassified pending normative analysis. Batch 5's corrected 19-test revision remains historical evidence at 133/133 runtime and 133/133 syntax checks.

The historical batch 4 16-test source revision, including `find`, `basename` and `dirname`, passed in seven execution contexts: 112/112 runtime and 112/112 syntax checks, with zero failures. The earlier 13-test 91/91 matrix and nine-test 63/63 matrix remain historical evidence for their respective source revisions only. The selected shell is applied to both syntax and runtime checks.

The historical 13-test seven-context matrix comprises 52/52 runtime and 52/52 syntax checks from four local invocation contexts and 39/39 of each from three Docker contexts. The local `/bin/sh` and explicit Dash runs are separate invocation contexts using the same shell implementation. Alpine and BusyBox standalone are separate image/build contexts in the BusyBox implementation family. The matrix represents four shell implementation families, not seven independent implementations.

Immediately before batch 4 files were added, the user reran the previous 13-test suite in the three Docker contexts: Debian Trixie Slim 13/13 runtime and syntax, Alpine 13/13, and BusyBox standalone 13/13. Total pre-validation: 39/39 runtime and 39/39 syntax checks. This is not a result for the batch 6 21-test revision.

Container image IDs and repository digests, architecture, distribution releases and implementation versions are recorded in `experiment.md`. The batch 5 19-test revision is verified historical evidence. Batch 6 implemented the final two candidate utilities, `printf` and `test`; the corrected 21-test revision passed 147/147 runtime and 147/147 syntax checks across seven contexts. The remote inventory/documentation audit for the original seven-context matrix is complete. The user confirmed local branch synchronization, a clean working tree and successful `engcrate validate` (six Markdown files). The supplemental POSH observation below remains an open classification task and is not part of the original matrix result.

### Historical results: `mkdir`/`rm`-only revision

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 2/2 | 2/2 |
| Local explicit Dash | 2/2 | 2/2 |
| Local POSH | 2/2 | 2/2 |
| Local Bash POSIX mode | 2/2 | 2/2 |
| Debian Trixie Slim native `/bin/sh` | 2/2 | 2/2 |
| Alpine native `/bin/sh` (BusyBox ash) | 2/2 | 2/2 |
| BusyBox standalone native `/bin/sh` | 2/2 | 2/2 |
| **Total** | **14/14** | **14/14** |

The runner applies the selected shell to both syntax and runtime checks. All executions reported zero failures. Host and container image metadata, including Docker image IDs and implementation versions, is recorded in `experiment.md`; registry manifest digests were not captured.

The corrected batch 5 19-test source revision passed 133/133 runtime and 133/133 syntax checks across seven contexts. Batch 6 adds `printf` and `test`; its corrected 21-test source revision passed 147/147 runtime and 147/147 syntax checks across seven contexts. These results do not establish overall POSIX utility portability or BSD compatibility.


## Batch 5 verification correction: shell-generated environment and logical PWD

The first seven-context run of the nineteen-test revision produced 125/133 runtime passes and 133/133 syntax passes. The eight runtime failures were test-expectation defects, not evidence of utility non-conformance: `env.sh` rejected the `PWD` variable created by the child shell after `env -i`, in all seven contexts; `pwd.sh` failed only in Bash POSIX mode because its earlier builtin `pwd -P` changed the exported `PWD` from the logical symlink path to the physical path before external `pwd -L` was invoked.

The `env.sh` correction checks the child's explicit `PATH` and `SHVAUTT_ONLY` values and verifies inherited `SHVAUTT_INHERITED` is absent without treating shell-maintained `PWD` as a leaked entry. The `pwd.sh` correction runs external `env pwd -L` and `env pwd -P` before invoking shell builtin `pwd -P`. The corrected 19-test revision subsequently passed all seven contexts: 133/133 runtime and 133/133 syntax checks, zero failures.


## Batch 6: `printf` and `test` (verified in seven contexts)

The unchanged 19-test suite was pre-validated immediately before the new executable files were created. Debian Trixie Slim, Alpine and BusyBox standalone each passed 19/19 runtime and 19/19 syntax checks, totaling 57/57 in each category. No files were created during that pre-validation.

The initial seven-context run of the 21-test revision reported 140/147 runtime passes, 7 runtime failures and 147/147 syntax passes. All seven runtime failures occurred at shell `printf` format reuse. The expected fixture had an unintended final newline (`printf '%s\\n'`) while the tested format `%s:%d;` emits none. The fixture was corrected to use `printf '%s'`; this was a test expectation correction, not a change to the tested utility behavior. The corrected source then passed all seven contexts: 147/147 runtime and 147/147 syntax checks, with zero failures.

### `printf`

- Invoke the shell builtin directly and the external utility through `env printf`.
- Verify `%s`, `%d`, `%%`, and repeated format processing with multiple operands.
- Verify `%b` escape processing for newline and tab escapes.
- Compare exact stdout, require empty stderr, verify success status, and test output without an implicit final newline.

### `test`

- Invoke the shell builtin directly and the external utility through `env test`.
- Verify `-n`, `-z`, `=`, `!=`, `-eq`, `-ne`, `-gt`, `-lt`, `-f`, `-d`, and negated file predicates.
- Assert status 0 for true expressions and status 1 for false expressions; stdout and stderr must remain empty.
- Avoid non-POSIX `-e`, ambiguous `-a`/`-o` expressions, and extensions.

### POSIX.1-2024 references for batch 6

- `printf`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/printf.html
- `test`: https://pubs.opengroup.org/onlinepubs/9799919799/utilities/test.html


## Manual CI follow-up: Debian prerequisite and NetBSD logical PWD

The first GitHub Actions run (#5, all eight targets, both suites) exposed two isolated issues.

### Debian POSH `kill` prerequisite

Dash and Bash POSIX mode passed `traps.sh`, but POSH reported `kill: not found`. The test invokes the POSIX `kill` utility to deliver `TERM` to its own process. The disposable Debian image installed Bash, POSH and devscripts but did not install the package providing the external utility. The workflow now installs `procps` in addition to the existing packages. The test is unchanged. This correction was subsequently verified in successful manual run #6, recorded below.

### NetBSD shell builtin `pwd -L`

The initial test changed into a symbolic-link path with `cd` and then expected the shell builtin `pwd -L` to return that logical path. NetBSD's `sh(1)` manual documents that its builtin `cd` does not support logical `-L` behavior and caches an almost-absolute path. Therefore the original test mixed `cd` behavior with the `pwd -L` behavior it intended to test.

The corrected test starts a fresh instance of the selected test shell with `PWD` explicitly set to the valid logical symlink path while its working directory is the corresponding physical directory. It checks builtin `pwd -L` and the default builtin mode in that child shell. The external `pwd -L` receives the same explicit `PWD`. The physical `pwd -P` assertions remain in place. This preserves the POSIX logical-path expectation while removing the unrelated dependency on how the preceding shell's `cd` command updates `PWD`.

The initial GitHub Actions run reported Debian shell 29/30 runtime and 30/30 syntax, Debian utilities 21/21 runtime and syntax, NetBSD shell 10/10 runtime and syntax, and NetBSD utilities 20/21 runtime and 21/21 syntax. These are historical results for the pre-correction revision. The corrected tests were subsequently rerun successfully in manual run #6, recorded below.


## Manual CI follow-up: corrected revision passed

The corrected workflow and tests were verified by [manual run #6](https://github.com/marcelositr/ShVautt/actions/runs/52288958317), on revision `70b8947e192921aaf8ba4c34bf8f23b85768adbd`. All eight targets passed: Debian Trixie, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD.

Debian passed shell 30/30 runtime, 30/30 syntax and 11/11 static checks, plus utilities 21/21 runtime and 21/21 syntax. NetBSD passed shell 10/10 runtime and syntax and utilities 21/21 runtime and syntax. The other six targets also passed. Run #7 (ID `52289957961`) was cancelled and is not counted as a failed test run.

PR #4, containing the `procps` workflow prerequisite and the corrected `pwd.sh` logical-`PWD` setup, was squash-merged into `main` as `d575229ef447343b78e0679631edc180048e02cb`. BSD outcomes remain exploratory; no general BSD compatibility claim is made. Earlier run #5 failures remain historical evidence for the pre-correction revision.


## Supplemental local POSH verification (not a CI matrix run)

The user later supplied results for the existing 21-test suite run locally under four shell invocation contexts:

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 21/21 | 21/21 |
| Explicit Dash | 21/21 | 21/21 |
| POSH | 20/21 | 21/21 |
| Bash POSIX mode | 21/21 | 21/21 |
| **Total** | **83/84** | **84/84** |

POSH's sole runtime failure was `pwd.sh`: POSH rewrote `PWD` from the logical symlink path to the physical path during startup. Builtin `pwd -L` returned the physical path; external `/bin/pwd -L` returned the logical path. Syntax passed in all four contexts.

Status: **observed, unclassified**. This is not a GitHub Actions run and must not be merged into the original 147/147 seven-context matrix. It does not yet prove POSIX non-conformance or a test defect. Before changing the test or classifying POSH, compare startup handling of `PWD` and builtin `pwd -L` with the applicable POSIX.1-2024 normative requirements. Preserve the current expected behavior until that analysis is complete.
