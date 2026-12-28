# POSIX Engineering and Portability Workflow

Use this workflow when writing, reviewing or investigating shell scripts and POSIX utility behavior.

## 1. Define the target

Before implementation, record:

- The problem and expected behavior.
- The required POSIX edition.
- Intended operating systems and architectures.
- The interpreter and external utility dependencies.
- Whether the target is strictly POSIX or intentionally uses documented extensions.
- Acceptance criteria and known exclusions.

Do not use the word portable without defining what portability means for the task.

## 2. Read the normative specification

For each language feature or utility interface:

1. Locate the relevant POSIX.1 edition and section.
2. Read the option, operand, input, output, error and exit-status requirements.
3. Identify unspecified, implementation-defined and locale-sensitive cases.
4. Record the expected result before designing the test.
5. Consult implementation manuals only to explain implementation-specific behavior, not to replace the normative requirement.

Useful starting point: [The Open Group Base Specifications, Issue 8 (POSIX.1-2024)](https://pubs.opengroup.org/onlinepubs/9799919799/).

## 3. Inspect the implementation and environment

Record the operating system, architecture, shell or utility implementation, version, locale, timezone and relevant environment variables.

Identify whether a command is:

- A shell builtin.
- An external utility.
- An applet provided by a multi-call binary.
- An implementation-specific extension.

Do not infer implementation identity from the command name alone.

## 4. Design tests before trusting results

For each test, define:

- Input and setup.
- Exact expected stdout.
- Expected stderr, only when the specification defines it.
- Expected exit status.
- Expected filesystem or process side effects.
- Cleanup requirements.
- The normative clause supporting the expectation.

Use byte-exact comparisons when whitespace, delimiters or final newlines matter.

For redirections, verify the source file descriptor and the destination independently. For environment tests, account for variables that the shell itself may create or rewrite. For path tests, separate the behavior of `cd`, shell builtin `pwd` and external `pwd`.

## 5. Control the test environment

- Use `LC_ALL=C` when locale behavior is not the subject of the test.
- Use `TZ=UTC0` for deterministic date-related tests.
- Use isolated temporary directories and deterministic fixtures.
- Avoid network access, undeclared packages and host-specific files.
- Record container image identity and architecture.
- Keep harness setup and cleanup dependencies separate from the utility under test.

## 6. Validate the harness before the implementation

- Run the existing baseline before changing the suite.
- Verify that mandatory tools are checked before test execution.
- Test missing-prerequisite paths deliberately.
- Ensure a missing tool cannot be counted as a pass or silently skipped.
- Review each assertion independently; passing output does not prove the oracle is correct.
- When a test is corrected, rerun the affected test and the complete relevant matrix.

For shell portability, use independent implementations where available, such as Dash, POSH, Bash POSIX mode and BusyBox ash. For utilities, vary userland implementations as well as shells.

## 7. Execute and classify

Classify each result:

- **PASS:** observed behavior matches the normative expectation.
- **FAIL:** observed behavior contradicts a verified normative requirement and the test oracle is sound.
- **DIFFERENCE:** implementations differ in a way permitted by the specification or caused by a labeled extension.
- **UNAVAILABLE:** a required utility, applet or feature is absent.
- **INCONCLUSIVE:** the test or environment cannot establish the expected behavior.

Do not classify a surprising result before checking both the specification and the test itself.

## 8. Evaluate the matrix honestly

- Count execution contexts and implementation families separately.
- Do not count multiple invocations of the same shell as independent implementations.
- Do not treat two BusyBox images as two independent utility implementations.
- Keep Linux, BSD and other platform results distinct.
- Keep supplemental observations separate from the original matrix.
- Attach every total to the exact test inventory and source revision.

## 9. Preserve useful evidence

Record exact commands, versions, environment controls, outputs, failures, corrections and limitations when material.

Preserve the original failure and explain the correction. Do not rewrite history so that a corrected test appears to have passed from the beginning.

## 10. Conclude within the evidence

A conclusion must state:

- What was tested.
- What passed and failed.
- Which implementations and versions were involved.
- What was not tested.
- Which observations remain unclassified.
- What the results do not establish.

Never turn a finite test matrix into a claim of universal POSIX compliance.
