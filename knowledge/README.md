# Portable POSIX Engineering Knowledge Base

This directory is a self-contained reference for engineering portable Unix software, with emphasis on POSIX shell and utilities.

Its purpose is to preserve reusable technical knowledge, test methods, portability findings and lessons from previous investigations so that future POSIX work does not repeat avoidable mistakes.

It is intentionally independent of any particular repository, project, laboratory, note-taking tool or development environment. Do not add project-specific status, repository paths, internal identifiers or administrative history here.

## Start here

1. [Agent context](AGENT-CONTEXT.md): how to use this knowledge safely and accurately.
2. [Engineering principles](DECISIONS.md): consolidated technical rules for portable shell and utility use.
3. [Workflow](WORKFLOW.md): a repeatable method for investigating and validating portability.
4. [Experiments and evidence](EXPERIMENTS.md): historical test baselines and their exact limits.
5. [Lessons](LESSONS.md): recurring test-design, shell and utility pitfalls.
6. [Knowledge map](PROJECT-MAP.md): structure and responsibilities of these documents.
7. [Current state](CURRENT-STATE.md): coverage, known open questions and maintenance status.

## Scope

The primary scope is:

- POSIX shell language and portable `/bin/sh` scripting.
- POSIX command-line utilities and their specified interfaces.
- Differences between shell builtins and external utilities.
- Test design for stdout, stderr, exit status and side effects.
- Reproducible portability investigations across independent implementations.
- Careful interpretation of standards, implementation behavior and test evidence.

Bash, GNU, BusyBox, BSD and other implementation-specific behavior may be discussed as comparisons. Such behavior must be labeled and must not be presented as portable POSIX behavior unless the applicable specification supports that conclusion.

## Authority and evidence

Use the applicable POSIX specification as the normative source for conformance claims. Identify the edition and relevant utility or shell-language section.

Implementation manuals and release documentation provide implementation-specific evidence. Executed tests provide observations for the exact versions, environments and inputs tested. Neither a test result nor this knowledge base replaces the normative specification.

When evidence conflicts:

1. Re-check the applicable normative text.
2. Verify the test oracle and test harness independently.
3. Reproduce the behavior with controlled inputs and environment.
4. Record the observation separately from its interpretation.
5. Leave the result unclassified when the evidence is insufficient.

## Maintenance

- Keep the material project-independent and portable between repositories.
- Preserve useful historical findings, but label their exact scope and date.
- Never turn a single implementation observation into a universal rule.
- Never classify an implementation as non-conforming until the normative requirement and test are both verified.
- Record test defects as test defects, not implementation failures.
- Update related documents together when a principle, finding or open question changes.
- Prefer concise reusable rules over a chronological diary.
