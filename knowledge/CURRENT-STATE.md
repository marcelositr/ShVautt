# Knowledge Base State

**Snapshot date:** 2026-12-28  
**Scope:** project-independent POSIX shell and utility engineering.

## Purpose

This reference preserves reusable engineering principles, portability test methods, historical evidence and preventive lessons for future POSIX work.

It is not the status record of any software project. It contains no project-specific roadmap, repository state, local environment state or administrative workflow.

## Coverage

- POSIX shell scripting principles and portability boundaries.
- POSIX utility interface testing.
- Shell builtin versus external utility distinctions.
- Test-oracle design for stdout, stderr, status and side effects.
- Environment control, prerequisite validation and implementation matrices.
- Conservative classification of observed behavior.
- Two historical portability case studies summarized in [EXPERIMENTS.md](EXPERIMENTS.md).

## Preserved baseline evidence

### Shell behavior

- Ten focused tests.
- Dash, POSH and Bash POSIX mode: 30/30 runtime and 30/30 syntax checks.
- Three native-container contexts: 30/30 runtime and 30/30 syntax checks.
- `checkbashisms`: 11/11 scripts passed.
- Missing-prerequisite negative tests: 4/4 passed.

### Utility behavior

- Twenty-one utility tests.
- Seven execution contexts: 147/147 runtime and 147/147 syntax checks.
- Four shell implementation families represented across those contexts.
- Manual cross-platform CI run passed eight selected targets.
- Supplemental POSH run: 20/21 runtime and 21/21 syntax. The single `pwd` runtime observation remains unclassified and is not part of the 147/147 matrix.

The detailed scope, context identities and limitations are in [EXPERIMENTS.md](EXPERIMENTS.md).

## Open technical question

The supplemental POSH `pwd` observation requires comparison with the applicable POSIX.1-2024 normative requirements for startup handling of `PWD` and `pwd -L`. Until that analysis is performed, do not call the result a POSIX violation or a test defect.

## Maintenance status

The knowledge base is organized around reusable POSIX engineering rather than a specific project. Its documents should be updated together when a technical principle, test finding or classification changes.

No claim is made that this knowledge base is a complete reference to POSIX.1-2024. Always consult the normative specification for the feature or utility being investigated.
