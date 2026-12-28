---
created_at: 2026-12-27T19:40:13.788706575Z
id: ba8ca565-4762-4830-bdb1-603d47992087
project: shvautt
schema_version: 1
title: "# Experiment: POSIX Shell Portability Baseline"
type: project-note
updated_at: 2026-12-28T00:14:51.651Z
---

# Experiment: POSIX Shell Portability Baseline

## Objective

Establish an initial portability baseline for shell scripts targeting POSIX /bin/sh.

Identify available shell implementations, evaluate POSIX syntax compatibility and document implementation-specific behavior.

## Hypothesis

A carefully written POSIX shell script should behave consistently across compliant shell implementations without relying on Bash-specific syntax or GNU extensions.

## Scope and constraints

Initial scope:

- Linux environments.
- POSIX /bin/sh behavior.
- Shell syntax and execution compatibility.
- Identification of implementation-specific differences.

BSD environments are outside the initial execution scope.

No unnecessary system dependencies will be introduced.

## Environment

- Distribution: Debian GNU/Linux 13 (Trixie), version 13.8.
- Kernel: Linux 6.6.147-09723-g76038b445ba2.
- Architecture: x86_64.
- Default shell: /bin/sh, resolving to /usr/bin/dash.
- Dash: 0.5.12-12.
- POSH: 0.14.1.
- Bash: 5.2.37-2+b10.
- Bash POSIX mode: available and verified.
- checkbashisms: devscripts 2.25.15+deb13u1.
- Other checked shells (ash, ksh, mksh and zsh): not found in PATH.

## Execution

The initial environment inventory was completed and the ten focused shell tests plus the runner were added to the experiment branch.

The suite was executed locally in Debian GNU/Linux 13 after two defects were identified during review and corrected:

- The standard-error test did not initially prove that output originated from file descriptor 2. The test was rewritten to capture stdout and stderr independently and assert that each incorrect destination remained empty.
- The runner previously treated missing test tools as optional skips. It now requires Dash, POSH, Bash and checkbashisms and exits unsuccessfully when any prerequisite is missing.

The corrected suite was pulled from the experiment branch and executed by the user in the local Debian environment.

## Verification

- Syntax check of the runner: `sh -n experiments/posix-shell-baseline/tests/run.sh` — passed.
- Runtime: 30 passed, 0 failed across Dash, POSH and Bash in POSIX mode.
- Syntax: 30 passed, 0 failed across the same three shell implementations.
- Static analysis: 11 passed, 0 failed with checkbashisms, covering the ten test scripts and the runner.
- Missing-prerequisite negative verification: passed for all four mandatory tools (`dash`, `posh`, `bash`, `checkbashisms`). Each tool was omitted individually from a temporary `PATH`; every run returned status 1, emitted exactly the matching missing-tool diagnostic plus the incomplete-prerequisites summary on stderr, and produced no stdout or test execution.
- Evidence: user-provided terminal output from the Debian environment after updating to commit `3330da8f15594c008382f1a02085061251055e18`.

## Evaluation

The corrected suite covers variables, quoting, positional parameters, command substitution, control flow, functions, redirections, pipelines, exit status and traps.

The first execution reported all tests as passing, but subsequent source review found that the stderr test was a false positive. The test checked the destination file contents without proving which file descriptor produced the output. This was recorded in `lesson-test-redirection-false-positive.md`, and the test was corrected before the successful verification run.

The runner also previously allowed missing tools to be skipped while still returning success. Required tools are now checked before execution. The negative failure path was verified independently for each required tool using a temporary `PATH` containing the other three tools and the runner's `dirname` dependency. All four cases returned status 1, identified the missing tool, printed the incomplete-prerequisites summary, produced no stdout, and stopped before test execution. The temporary directory was removed after the test.

The results establish successful behavior for this limited test suite on the three tested shell implementations in this Debian environment. They do not establish full POSIX conformance or compatibility with BSD systems.

## Additional Docker pre-validation and negative verification

Before the negative test, the existing ten-test suite was revalidated without modifying repository files. Each image used its native `/bin/sh`:

- Debian Trixie Slim / Dash: 10/10 runtime and 10/10 syntax checks.
- Alpine / BusyBox ash: 10/10 runtime and 10/10 syntax checks.
- BusyBox standalone / BusyBox sh: 10/10 runtime and 10/10 syntax checks.

Combined pre-validation: 30/30 runtime and 30/30 syntax checks, zero failures.

The runner's prerequisite failure path was then tested four times. For each case, one of `dash`, `posh`, `bash` or `checkbashisms` was individually omitted from a temporary `PATH`, while the other required tools and `dirname` remained available. All four cases passed the negative assertions: exit status 1, exactly one missing-tool diagnostic naming the omitted tool, the incomplete-prerequisites summary, empty stdout, and no suite output. The temporary test directory was cleaned up; no repository files were created or modified by the test.

## Conclusion

The initial Linux portability baseline has been executed successfully: all 30 runtime checks, 30 syntax checks and 11 static checks passed. The additional three-image pre-validation passed 30/30 runtime and 30/30 syntax checks, and the four deliberate missing-prerequisite cases passed.

The experiment remains limited to the current test coverage and tested Linux environments. The runner's missing-prerequisite failure path is now verified. Broader behavioral coverage remains possible follow-up work. No universal POSIX compliance or cross-platform compatibility claim is made.

## AI-assisted development observations

### Generated shell source must be inspected after serialization

- Symptom: The first generated version contained a literal backslash before POSIX parameter expansions, such as `\${VAR}`, instead of `${VAR}`.
- Cause: Escaping required by the assistant's source-generation layer was accidentally preserved in the generated shell file.
- Correction: The affected files were regenerated and the resulting GitHub diff was inspected.
- Prevention: Review the exact committed file contents after every generated-source operation. Never assume that escaping in the generation layer produces the intended shell source.

### File-descriptor tests must verify the intended descriptor

- Symptom: The initial stderr test passed without proving that the output originated from file descriptor 2.
- Cause: The test checked the destination file but did not verify the source descriptor.
- Correction: Capture stdout and stderr independently, then assert that each stream appears only in its intended destination.
- Prevention: Trace redirections in left-to-right order and test both the expected destination and the absence of output in the wrong destination.

### Required test tools must not silently become optional

- Symptom: The runner could report success after skipping a shell or static-analysis tool that was not installed.
- Cause: Missing prerequisites were treated as skips, while the final exit status did not require all configured checks to run.
- Correction: Check all required tools before starting and fail immediately if any are unavailable.
- Prevention: Define mandatory prerequisites explicitly and verify that incomplete test environments cannot produce a successful result.

### Verify command results before asserting repository state

- Symptom: The assistant treated a directory-creation command as completed before receiving its output.
- Cause: It inferred execution success from an instruction rather than observed terminal evidence.
- Correction: The user reran the command and confirmed the resulting directory structure.
- Prevention: Never report a local operation as successful until its output or a subsequent inspection confirms it.

### Check Git author identity before the first commit

- Symptom: The first commit attempt failed because the fresh clone had no configured Git author identity. The branch push succeeded but contained no new commit.
- Cause: The workflow did not check repository-local Git identity before requesting the commit.
- Correction: The user configured repository-local name and noreply email using the authenticated GitHub profile, then committed and pushed.
- Prevention: Verify repository-local Git author identity before the first commit in a fresh clone. Avoid changing global identity without explicit approval.

### Follow the agreed remote-first implementation workflow

- Rule: Prepare implementation changes on an isolated GitHub branch using the authenticated integration. The user updates the local clone and performs environment-specific tests. Do not create or modify local user files unless explicitly requested.
