# Portable POSIX Engineering Principles

These principles define the default approach for software intended to be portable across POSIX environments. They are technical guidance, not a claim that every system implements every optional facility identically.

## 1. Define the portability contract

- State the required POSIX edition and intended operating-system scope.
- Identify the interpreter and external utility dependencies.
- Separate required behavior from optional features and implementation-specific enhancements.
- If a script intentionally requires Bash, KornShell or another implementation, declare that dependency instead of calling the script POSIX-portable.

## 2. Use POSIX shell as the portable baseline

- Use `#!/bin/sh` for scripts targeting the system POSIX shell.
- Use POSIX shell syntax and avoid Bash-only constructs.
- Make quoting and expansion intentional.
- Understand when word splitting and pathname expansion occur.
- Handle redirections, pipelines, traps and exit statuses explicitly.
- Prefer clear, maintainable code over compressed or clever constructions.
- Avoid unnecessary external dependencies and assumptions about terminal capabilities.

## 3. Use POSIX utility interfaces

- Prefer options and operands defined by the selected POSIX edition.
- Do not assume GNU long options, GNU extensions or BusyBox-specific behavior.
- Check each utility's normative specification; similar names do not imply identical interfaces.
- Account for utilities whose behavior depends on locale, timezone, environment or filesystem state.
- Distinguish shell builtins from external utilities. The two forms may have different availability and behavior.

## 4. Treat portability checks as complementary

- Test with independent shell implementations where available, such as Dash, POSH and Bash in POSIX mode.
- Use BusyBox ash as an additional implementation family.
- Test utilities against genuinely different userlands, such as GNU and BusyBox.
- Avoid counting multiple invocation contexts of the same implementation as independent implementations.
- Use static analysis, including `checkbashisms`, as an additional signal only.
- Syntax checks and runtime tests are both necessary; neither alone proves portability.

## 5. Make tests prove what they claim

- Define expected behavior from the normative specification before writing assertions.
- Check exact stdout, relevant stderr, exit status and filesystem side effects.
- For redirection tests, verify both the destination and the originating file descriptor.
- Verify both positive and negative conditions. An expected file containing output is not enough if the wrong stream could have produced it.
- Ensure missing prerequisites fail before the suite starts; never silently skip mandatory checks and report success.
- Review the test oracle independently of the implementation under test.

## 6. Control the environment

- Set a deterministic locale such as `LC_ALL=C` when locale-specific behavior is not under investigation.
- Set a controlled timezone such as `TZ=UTC0` for date-related tests.
- Use isolated temporary directories and deterministic fixtures.
- Record implementation identity, version, operating system, architecture and relevant environment.
- Separate test-harness dependencies from the utility or shell behavior being tested.

## 7. Report evidence conservatively

- A passing test establishes only the tested behavior, input, implementation and environment.
- A test matrix is a set of observations, not a universal proof.
- Preserve historical results with the source revision and test inventory they describe.
- Distinguish normative requirements, observed behavior, interpretation and speculation.
- Do not classify unspecified or implementation-defined behavior as a violation.
- Leave unresolved cases unclassified until the specification and test design have been examined.

## 8. Review generated code and test fixtures

- Inspect the exact serialized source after generation or transformation.
- Check for accidental escaping, altered backslashes, missing newlines and unintended fixture contents.
- Compare byte-for-byte output when formatting is part of the behavior.
- A test expectation defect must be corrected and rerun; it must not be presented as an implementation correction.
