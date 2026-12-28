# Engineering Workflow

This is a concise operational rendering of the accepted decision [Engineering Workflow](../projects/shvautt/decisions/engineering-workflow.md) and [Experiment Lifecycle](../projects/shvautt/decisions/experiment-lifecycle.md). The accepted records take precedence.

## Standard work cycle

1. **Proposal:** state problem, objective, scope, constraints and expected outcome.
2. **Planning:** identify approach, dependencies, risks and acceptance criteria.
3. **Inspection:** read root agent instructions, accepted decisions, current state and all relevant code/tests/docs.
4. **Preparation:** announce planned files and prepare an isolated branch.
5. **Execution:** make the smallest coherent change; preserve unrelated content.
6. **Verification:** run appropriate tests and checks; record commands, environment and results.
7. **Evaluation:** compare evidence with the objective; separate facts from interpretation and unresolved questions.
8. **Synchronization:** update source, tests, experiment records, evidence and project state together.
9. **Review:** inspect the complete diff, consistency and repository status.
10. **Integration:** commit, push or merge only with explicit owner authorization.

## Experiment lifecycle

Every meaningful experiment follows:

- Definition
- Hypothesis or investigative question
- Environment
- Execution
- Verification
- Evaluation
- Conclusion

A failed, inconclusive or abandoned experiment is a valid result. Preserve it and explain what it establishes and what it does not.

## Evidence requirements

Record, as appropriate:

- Operating system, architecture, shell and tool versions.
- Exact commands and configuration.
- Test inventory and expected outcomes.
- Runtime and syntax results separately.
- Relevant logs or a clear statement that raw logs were not retained.
- Image identity/digest distinctions where containers are involved.
- Scope limitations and any deviations from the intended process.

Do not count a smoke check as Docker, CI or another platform's evidence. Do not merge results from different source revisions into one total.

## Shell test pre-validation

Immediately before creating new executable test files or artifacts, run the existing relevant test suite in these Docker environments using each image's native `/bin/sh`:

- `debian:trixie-slim`
- `alpine:latest`
- `busybox:latest`

Do not create new test files during this pre-validation pause. This requirement supplements, rather than replaces, the normal verification workflow.

## Completion criteria

Do not call a phase complete while known inconsistencies remain among implementation, tests, experiment records, evidence, project state and knowledge summaries. Distinguish current results from historical results for earlier revisions.
