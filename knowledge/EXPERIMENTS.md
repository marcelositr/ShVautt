# POSIX Portability Baselines

This document preserves two completed historical investigations as reusable case studies. Their results apply only to the test suites, revisions, implementations and environments described here. They are not universal POSIX conformance certificates.

## Case study A: POSIX shell behavior

### Coverage

Ten focused test scripts exercised:

- Variables.
- Quoting.
- Positional parameters.
- Command substitution.
- Control flow.
- Functions.
- Redirections.
- Pipelines.
- Exit status.
- Traps.

The runner also checked mandatory tool availability and applied static analysis.

### Local shell matrix

The ten-test suite was run with Dash, POSH and Bash in POSIX mode.

- Runtime: 30/30 passed.
- Syntax: 30/30 passed.
- Static analysis: 11/11 scripts passed `checkbashisms` (ten test scripts and the runner).

These results describe three shell implementations in one Debian environment, not every POSIX shell.

### Native-container matrix

The same ten-test suite was run using each image's native `/bin/sh`:

| Environment | Native shell | Runtime | Syntax |
|---|---|---:|---:|
| Debian Trixie Slim | Dash | 10/10 | 10/10 |
| Alpine | BusyBox ash | 10/10 | 10/10 |
| BusyBox standalone | BusyBox sh | 10/10 | 10/10 |
| **Total** | Three execution contexts | **30/30** | **30/30** |

The Alpine and standalone images share the BusyBox implementation family. They are separate image contexts, not independent shell families.

### Negative prerequisite tests

The runner required `dash`, `posh`, `bash` and `checkbashisms`. Each prerequisite was removed individually from a controlled temporary `PATH`.

All four negative cases passed:

- Exit status was 1.
- The diagnostic named the missing tool.
- The incomplete-prerequisites summary appeared.
- Standard output remained empty.
- No test execution began.

This verified that an incomplete environment could not silently produce a successful suite result.

### Evidence boundary

The results establish the recorded tests on the named shell implementations and container contexts. They do not establish full POSIX shell conformance, universal Unix portability or BSD compatibility.

## Case study B: POSIX utility behavior

### Coverage

Twenty-one utility tests covered:

`cat`, `cmp`, `mkdir`, `rm`, `cut`, `grep`, `sed`, `tr`, `wc`, `sort`, `uniq`, `head`, `tail`, `find`, `basename`, `dirname`, `pwd`, `env`, `date`, `printf` and `test`.

The tests distinguished builtin and external forms for `printf` and `test`, and identified the tested form of `pwd`.

### Seven-context matrix

The corrected 21-test revision passed in seven execution contexts:

1. Local `/bin/sh` (Dash) with GNU utilities.
2. Explicit Dash with GNU utilities.
3. POSH with GNU utilities.
4. Bash POSIX mode with GNU utilities.
5. Debian Trixie Slim native `/bin/sh` (Dash).
6. Alpine native `/bin/sh` (BusyBox ash).
7. BusyBox standalone native `/bin/sh` (BusyBox sh).

Each context passed 21/21 runtime and 21/21 syntax checks.

- Runtime: **147/147 passed**.
- Syntax: **147/147 passed**.
- Failures in the corrected matrix: zero.

These seven contexts represent four implementation families: Dash, POSH, Bash POSIX mode and BusyBox. Local `/bin/sh` and explicit Dash share Dash; Alpine and BusyBox standalone share BusyBox.

### Manual cross-platform CI

A separate manual CI run passed all eight selected targets:

- Debian Trixie.
- Alpine.
- BusyBox standalone.
- Void Linux with glibc.
- Void Linux with musl.
- FreeBSD.
- OpenBSD.
- NetBSD.

The run also included shell and utility suites. BSD results are evidence for the tested revisions and targets only; they do not establish general BSD compatibility.

### Supplemental POSH observation

A later local execution of the same 21-test suite produced:

| Context | Runtime | Syntax |
|---|---:|---:|
| Local `/bin/sh` (Dash) | 21/21 | 21/21 |
| Explicit Dash | 21/21 | 21/21 |
| POSH | 20/21 | 21/21 |
| Bash POSIX mode | 21/21 | 21/21 |
| **Total** | **83/84** | **84/84** |

POSH's only runtime failure was the `pwd` test. POSH rewrote `PWD` from the logical symlink path to the physical path during startup; builtin `pwd -L` then returned the physical path, while external `pwd -L` returned the logical path.

**Classification: observed, unclassified.** This supplemental result is not part of the original 147/147 matrix. It does not yet prove POSIX non-conformance or a test defect. The applicable normative requirements for startup handling of `PWD` and `pwd -L` must be checked before changing the test or classifying the implementation.

## General conclusions

- Shell syntax and utility behavior require separate test coverage.
- Test output, diagnostics and status are part of the interface.
- A test runner must fail clearly when mandatory prerequisites are missing.
- Different images may share the same implementation family.
- Historical totals must remain attached to their exact suite revision and matrix.
- A successful matrix supports only a bounded claim about the tested cases and environments.
