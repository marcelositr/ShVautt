# ShVautt

**An ongoing software engineering laboratory for portable Unix software and AI-assisted development.**

## Overview

ShVautt is an independent, continuously evolving software engineering laboratory. It is the place where ideas are explored, prototypes are built, technical decisions are tested, and engineering practices are evaluated through real implementation work.

The laboratory is organized around a single repository. Source code, experiments, tests, technical documentation, decisions, and recorded results live together and evolve under version control.

## Current state

Two experiments are complete for their documented scopes, and a manual portability matrix covers eight targets:

- **POSIX Shell Portability Baseline** (`experiments/posix-shell-baseline/`): ten shell tests passing runtime and syntax checks under Dash, POSH and Bash in POSIX mode, plus native-shell runs in Debian, Alpine and BusyBox images.
- **POSIX Utility Portability Baseline** (`experiments/posix-utility-portability-baseline/`): twenty-one utility tests, 147/147 runtime and syntax checks across seven Linux contexts.
- **Manual Portability CI**: a manually triggered workflow with selectable Debian, Alpine, BusyBox, Void glibc, Void musl, FreeBSD, OpenBSD and NetBSD targets. Run #6 passed all eight targets. BSD results are exploratory evidence for the tested revisions, not compatibility claims.

This repository is also an Engcrate instance: current state in `projects/shvautt/state.md`, accepted decisions in `projects/shvautt/decisions/`, notes and lessons in `projects/shvautt/notes/`. One observation remains open and unclassified: POSH rewriting `PWD` at startup, which makes builtin `pwd -L` return the physical path. The next experiment requires a separately defined and approved scope.

## Purpose

The goal is to investigate how small software projects can remain portable, understandable, reliable, and maintainable as they evolve.

ShVautt is also used to examine how AI-assisted development behaves over time: whether an agent can preserve project context, respect established constraints, explain its changes, and avoid introducing regressions as the codebase and requirements change.

## Engineering Focus

The laboratory places particular emphasis on:

- **Portability:** targeting Unix-like systems, especially Linux and BSD, and preferring POSIX interfaces where they are sufficient.
- **Shell correctness:** treating `/bin/sh` and POSIX shell behavior as portability constraints, not assuming Bash or GNU-specific extensions.
- **Explicit decisions:** recording relevant requirements, constraints, trade-offs, and reasons behind technical choices.
- **Reliability:** validating behavior with reproducible tests and checking for regressions after changes.
- **Maintainability:** favoring clear, reviewable implementations over unnecessary complexity.
- **AI-assisted development:** evaluating context retention, instruction adherence, technical accuracy, and the quality of changes produced with AI assistance.

## Working Principles

- Evidence takes precedence over assumptions.
- Portability claims must be supported by tests or clearly documented limitations.
- Experiments should be reproducible whenever practical.
- Failures and rejected approaches are useful results and should be documented.
- Existing constraints and accepted decisions must not be silently changed.
- Changes should remain reviewable, with their purpose and validation made clear.

## Repository as the Laboratory

ShVautt keeps the work in one place. The repository may contain implementation code, prototypes, test suites, scripts, design notes, engineering decisions, and experiment records.

These are parts of the same laboratory, not separate projects that require independent repositories or external knowledge stores. Git history provides the record of how the work changes.

## Project Nature

ShVautt is an ongoing laboratory, not a product with a predefined completion date or a fixed feature list. Its experiments and implementation scope may change as new questions and engineering challenges emerge.

The laboratory does not promise universal portability or perfect behavior. It aims to make its assumptions visible, test its claims, and document what works, what fails, and why.

---

*One repository. Continuous experimentation. Practical engineering.*
