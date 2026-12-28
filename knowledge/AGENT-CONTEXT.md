# Agent Context for POSIX Engineering

## Mission

Use this knowledge base to help design, review, test and debug portable Unix software, especially POSIX shell scripts and POSIX utility usage.

The objective is not merely to make a script run on one machine. The objective is to define a portability target, follow the applicable specification, and gather evidence from independent implementations without overstating what that evidence proves.

This context is project-independent. Do not assume a particular repository layout, build system, documentation tool, operating system, user environment or application.

## Core rules

- Identify the intended shell, POSIX edition and operating-system scope before making portability claims.
- For portable shell scripts, default to `#!/bin/sh` and POSIX shell syntax.
- Do not silently introduce Bash syntax, GNU options, implementation-specific applets or non-standard behavior.
- Clearly label intentional extensions and implementation-specific alternatives.
- Distinguish shell language features, shell builtins and external utilities.
- Quote expansions deliberately and reason about word splitting, pathname expansion, redirections and exit status.
- Prefer simple, readable constructs and minimal dependencies.
- Avoid assumptions about interactive terminals, colors, ANSI sequences, locale, timezone, filesystem layout or installed packages.
- Review generated source after serialization. The exact file content, not the generation prompt or template, is what will execute.
- Treat tests as software: inspect their logic and prove that each assertion checks the intended behavior.
- Preserve failures and inconclusive results. A failed test is not automatically an implementation defect.
- Never claim POSIX compliance or general cross-platform compatibility from a narrow matrix.

## Normative and evidentiary discipline

For every conformance question:

1. Find the applicable normative requirement in the selected POSIX edition.
2. Identify any unspecified, implementation-defined or locale-dependent behavior.
3. Define the expected result before running the test.
4. Verify that the test isolates the behavior it claims to test.
5. Record the shell or utility implementation, version, operating system, architecture and relevant environment.
6. Separate observed behavior from interpretation.
7. Classify the result as pass, fail, permitted difference, unavailable or inconclusive.

Do not call an implementation non-conforming merely because it differs from another implementation. Do not call a test wrong merely because it exposes a surprising result. Resolve the normative question first.

## Test review checklist

For each test, consider the relevant subset of:

- Exact standard output, including spaces, delimiters and final newline.
- Exact standard error expectations, only where specified.
- Exit status.
- File creation, modification and removal.
- File descriptor identity and redirection order.
- Empty input, missing operands and multiple operands.
- Locale, timezone, working directory and environment variables.
- Symlinks and logical versus physical paths.
- Shell builtin versus external utility selection.
- Missing commands, applets and test prerequisites.
- Unspecified and implementation-defined cases.

A green suite is not proof until its assertions and failure paths have been reviewed.

## Portability boundaries

- Dash, POSH, Bash POSIX mode and BusyBox ash are distinct test targets, but multiple invocation contexts may use the same implementation family.
- Different container images do not necessarily represent independent implementations.
- A Linux-only result does not establish BSD compatibility.
- Static tools such as `checkbashisms` are auxiliary checks, not conformance proofs.
- A utility being present does not mean every option it accepts is POSIX.
- A shell accepting syntax does not prove the invoked utilities are portable.

## Updating this knowledge

Add only findings that are reusable beyond one project. Remove repository-specific paths, names, IDs, workflow history and local administrative details.

When a finding remains uncertain, preserve its status as unclassified or inconclusive. Do not resolve uncertainty by guessing.
