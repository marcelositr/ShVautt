# Current State

**Last reconstructed from repository records:** 2026-12-28.  
**Baseline revision inspected:** `main` at `c2aeeceb344ff46e754bdcc57d6abd4def42a207`.  
**Important:** this file is a snapshot. Recheck the repository before relying on it as the live state.

## Laboratory

ShVautt is initialized as the user's single engineering laboratory and repository. Its engineering workflow and experiment lifecycle are established. The current initial direction emphasizes portable Unix software, POSIX shell correctness, reliability, maintainability and AI-assisted development.

## Accepted decisions

Three accepted decisions are recorded:
1. Engineering Workflow.
2. Experiment Lifecycle.
3. POSIX Shell Engineering Rules.

See [DECISIONS.md](DECISIONS.md) and the canonical records.

## Experiment status

- Experiment 001, POSIX Shell Portability Baseline: completed for the documented scope. Ten tests passed in Dash, POSH and Bash POSIX mode; the three Docker native-shell contexts passed 10/10 runtime and syntax. Four missing-prerequisite negative tests passed.
- Experiment 002, POSIX Utility Portability Baseline: corrected 21-test revision passed 147/147 runtime and 147/147 syntax in the original seven-context matrix. Manual CI run #6 passed all eight configured targets. One later supplemental POSH runtime observation in `pwd.sh` remains unclassified; it is separate from the original matrix.

## Active unresolved technical item

Investigate the POSH startup handling of `PWD` and builtin `pwd -L` against the normative POSIX.1-2024 requirements. Do not modify the test expectation or classify the behavior until that analysis is complete. Preserve the current recorded observation and distinguish it from CI evidence.

## Manual portability CI

The workflow is manual-only (`workflow_dispatch`). It supports Debian, Alpine, BusyBox standalone, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD, with shell/utilities/both suite selection. It has no automatic push, pull-request or scheduled trigger. Run #6 passed all eight jobs. BSD results are exploratory, not a general compatibility claim.

## Local Engcrate state (historical, preserve carefully)

The user previously confirmed a healthy Engcrate registry with two valid entries. The second entry is an accidental `~/ShVautt/--help` instance created by interpreting `engcrate init --help` as a destination. The user explicitly had not authorized deleting that directory or registry entry. Do not clean it up without renewed explicit approval. Local `.engcrate/` metadata and `.gitignore` may be untracked/ignored and are not part of the remote source of truth.

## Current work represented by this knowledge branch

A separate branch `docs/shvautt-second-brain` was created from `main` to add this knowledge directory. It is not merged into `main`. Check the branch head and review all files before any merge. Do not assume the user's local clone has pulled it.
