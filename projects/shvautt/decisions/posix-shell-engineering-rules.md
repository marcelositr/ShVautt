---
created_at: 2026-12-27T19:50:24.323463877Z
id: c776182d-ce04-4d9e-a0d1-d82a2ed31c42
project: shvautt
schema_version: 1
status: accepted
title: Posix Shell Engineering Rules
type: decision
updated_at: 2026-12-27T20:00:00Z
---

## Context

ShVautt targets portable Unix software, with particular attention to Linux, BSD and POSIX shell environments.

Shell scripts generated or modified during development must remain understandable, predictable and maintainable across different implementations.

Relying on Bash-specific syntax, GNU extensions, terminal-specific behavior or unnecessary dependencies can introduce portability problems and future maintenance costs.

AI-assisted development introduces an additional risk: generated code may silently introduce non-portable syntax, inconsistent quoting, unnecessary formatting or assumptions about the execution environment.

## Decision

The following engineering rules apply to shell scripts intended to be portable:

1. Use POSIX `/bin/sh` as the default interpreter, with the `#!/bin/sh` shebang.
2. Use POSIX shell syntax and standard utilities. Bash-specific syntax and non-portable extensions are prohibited in portable scripts.
3. Keep quoting, variable expansion, word splitting, pathname expansion, redirections and exit-status handling explicit and correct.
4. Prefer simple, readable and maintainable constructions over clever, compressed or implementation-specific syntax.
5. Avoid unnecessary terminal colors, ANSI escape sequences, decorative output and assumptions about terminal capabilities.
6. Avoid unnecessary external dependencies. Prefer POSIX utilities when they adequately solve the problem.
7. Do not assume GNU-specific utility options or behavior when portable alternatives exist.
8. Every script must have a clearly defined interpreter and portability scope. Scripts intentionally requiring Bash or another shell must declare that requirement explicitly and must not be presented as POSIX-portable.
9. AI-generated or AI-modified shell code is subject to the same rules and must not be accepted without technical review and verification.
10. Portable shell scripts must be checked with available independent implementations:
    - Dash.
    - POSH.
    - Bash in POSIX mode, as a complementary check.
11. Use `checkbashisms` as an additional static analysis tool. Its results do not replace execution tests or prove POSIX compliance.
12. Verify syntax and runtime behavior. Record relevant commands, environment details, failures and results when they form part of an experiment.
13. Do not claim POSIX compliance or cross-platform compatibility based solely on successful execution in one shell or operating system.

These rules apply to portable shell scripts developed within ShVautt. They do not automatically impose POSIX restrictions on software written in other programming languages.

## Consequences

Portable shell scripts will have a clearer compatibility target and a consistent review process.

Testing with independent shell implementations reduces the risk of accepting code that works only in one environment.

Static analysis and execution tests provide complementary evidence, but neither guarantees universal portability.

Some implementation-specific conveniences will be unavailable in portable scripts. This may require more explicit code and additional testing.

Projects that intentionally require Bash or another shell remain possible, provided their dependencies and portability limitations are documented.

The rules introduce a small verification cost in exchange for improved reliability, portability and maintainability.
