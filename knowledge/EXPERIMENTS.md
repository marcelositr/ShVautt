# Experiment Register

This register summarizes the known experiments. Their `experiment.md`, `test-plan.md`, test scripts and supporting records remain authoritative.

## Experiment 001: POSIX Shell Portability Baseline

**Status:** completed for its documented Linux scope.

**Purpose:** establish a focused baseline for POSIX shell behavior and test the suite under independent shell implementations.

**Test inventory:** ten focused scripts covering control flow, exit status, functions, parameters, pipelines, quoting, redirections, command substitution, traps and variables, plus the runner.

**Verified local matrix:**
- Dash: 10/10 runtime and syntax.
- POSH: 10/10 runtime and syntax.
- Bash POSIX mode: 10/10 runtime and syntax.
- `checkbashisms`: all ten test scripts and the runner passed the recorded static checks.

**Docker native-shell matrix:**
- Debian Trixie Slim / Dash: 10/10 runtime and syntax.
- Alpine / BusyBox ash: 10/10 runtime and syntax.
- BusyBox standalone / BusyBox sh: 10/10 runtime and syntax.
- Aggregate: 30/30 runtime and 30/30 syntax across the three image contexts.

**Additional runner negative tests:** missing each mandatory prerequisite (`dash`, `posh`, `bash`, `checkbashisms`) individually. All four cases correctly returned status 1, identified the missing tool, printed the incomplete-prerequisites summary, produced no stdout and stopped before running tests.

**Lessons:** an early stderr-redirection test was a false positive and was corrected to capture stdout and stderr independently. The runner was also corrected so missing mandatory tools fail preflight rather than being silently skipped.

**Scope boundary:** this evidence does not establish universal POSIX compliance or BSD compatibility. Consult the canonical experiment record for exact commands and environment details.

## Experiment 002: POSIX Utility Portability Baseline

**Status:** completed for the documented seven-context matrix; one later supplemental POSH observation remains unclassified.

**Inventory:** 21 utility test scripts: `cat`, `cmp`, `mkdir`, `rm`, `cut`, `grep`, `sed`, `tr`, `wc`, `sort`, `uniq`, `head`, `tail`, `find`, `basename`, `dirname`, `pwd`, `env`, `date`, `printf` and `test`.

**Corrected batch 6 matrix:** 21/21 runtime and 21/21 syntax checks in each of seven execution contexts, totaling **147/147 runtime and 147/147 syntax**, zero failures. Contexts: local `/bin/sh` (Dash), explicit Dash, POSH, Bash POSIX mode, Debian Trixie Slim native `/bin/sh`, Alpine native `/bin/sh` (BusyBox ash), and BusyBox standalone native `/bin/sh`.

These are seven contexts across four implementation families, not seven independent shell implementations.

**Manual CI:** workflow run #6 passed all eight selected targets: Debian Trixie, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD. Debian also passed the recorded shell/static checks. BSD results are exploratory and do not establish general BSD compatibility.

**Supplemental POSH observation:** a later local run of the same 21-test suite passed 20/21 runtime and 21/21 syntax under POSH. The only runtime failure was `pwd.sh`: POSH rewrote `PWD` from logical to physical during startup; builtin `pwd -L` returned physical while external `/bin/pwd -L` returned logical. This is observed but unclassified. It is not part of the original 147/147 matrix and must not be presented as a POSIX violation or test defect until checked against POSIX.1-2024.

**Evidence limitation:** raw stdout/stderr logs were not retained for the seven-context matrix; experiment records contain reproduction commands and user-supplied results.

## Historical-result rule

Every total applies only to the exact source revision and test inventory stated in its canonical record. Do not combine historical batch totals with the final matrix or use them to imply a broader compatibility claim.
