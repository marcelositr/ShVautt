# ShVautt

**An ongoing software engineering laboratory for portable Unix software and AI-assisted development.**

## Overview

ShVautt is an independent, continuously evolving software engineering laboratory. It is the place where ideas are explored, prototypes are built, technical decisions are tested, and engineering practices are evaluated through real implementation work.

The laboratory is organized around a single repository. Source code, experiments, tests, technical documentation, decisions, and recorded results live together and evolve under version control.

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
