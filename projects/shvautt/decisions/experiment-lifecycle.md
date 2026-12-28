---
created_at: 2026-12-27T19:31:43.164081552Z
id: 45d68f92-4686-4820-8296-720fe71749aa
project: shvautt
schema_version: 1
status: accepted
title: Experiment Lifecycle
type: decision
updated_at: 2026-12-27T19:31:43.164081552Z
---

## Context

ShVautt is a continuous engineering laboratory where experiments are used to investigate technical questions, evaluate approaches, build prototypes and produce practical evidence.

Experiments may vary significantly in size and complexity. The laboratory needs a consistent way to describe their objectives, execution and results without imposing unnecessary documentation overhead.

The process must support reproducibility, traceability and critical evaluation of both successful and unsuccessful outcomes.

## Decision

Adopt the following lifecycle for engineering experiments:

1. **Definition:** describe the problem, objective, scope and expected outcome.
2. **Hypothesis:** state what is expected to happen or what the experiment intends to verify. When no testable hypothesis applies, explicitly describe the investigative question.
3. **Environment:** record relevant operating systems, hardware, tools, dependencies and versions.
4. **Execution:** document the implementation approach, relevant procedures, configuration and significant changes.
5. **Verification:** define and perform checks appropriate to the experiment. Preserve relevant commands, test results, logs and other evidence.
6. **Evaluation:** compare actual observations with the original objective and hypothesis. Identify limitations, unexpected behavior and unresolved questions.
7. **Conclusion:** record findings, lessons learned and possible next steps.

Additional rules:

- Every experiment must have a clear objective.
- Documentation depth must be proportional to complexity and risk.
- Failed, inconclusive and abandoned experiments are valid laboratory outcomes and must not be hidden.
- Distinguish observed evidence from interpretation and speculation.
- Record enough environmental information to make meaningful reproduction possible.
- Do not claim reproducibility or compatibility beyond what was actually verified.
- Significant changes in scope or methodology must be documented.
- Experiments do not automatically become permanent projects or products. Their results must be evaluated before further adoption.

## Consequences

Experiments become easier to understand, reproduce, compare and review.

The laboratory gains a consistent historical record of technical investigations, including failures and inconclusive results.

The process introduces documentation overhead, but proportionality prevents small experiments from becoming bureaucratic exercises.

Not every experiment will be fully reproducible, particularly when hardware, external services or unavailable environments are involved. Such limitations must be recorded explicitly.
