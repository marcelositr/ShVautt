---
created_at: 2026-12-27T19:28:50.530740921Z
id: bebf9ba1-d872-4313-bfc0-58763b88ee68
project: shvautt
schema_version: 1
status: accepted
title: Engineering Workflow
type: decision
updated_at: 2026-12-27T19:28:50.530740921Z
---

## Context

ShVautt is a continuous software engineering laboratory. Its work may include software projects, prototypes, technical investigations, portability studies and experiments involving AI-assisted development.

The laboratory must preserve technical context, make decisions traceable, distinguish verified results from assumptions and keep all work within a single Git repository.

The workflow must remain practical and lightweight. It must not impose unnecessary bureaucracy or assume a specific programming language, build system or development platform.

## Decision

Adopt the following engineering workflow for laboratory activities:

1. **Proposal:** describe the problem, objective, scope, constraints and expected outcome before starting a significant experiment.
2. **Planning:** identify the implementation approach, relevant risks, dependencies and verification criteria.
3. **Execution:** keep source code, scripts, test data, documentation and experiment artifacts inside the ShVautt repository.
4. **Verification:** run appropriate tests and checks. Record the commands, environment, results and known limitations.
5. **Evaluation:** compare observed results with the original objective. Distinguish verified facts, assumptions and unresolved issues.
6. **Recording:** document relevant findings, technical decisions, failures and lessons learned in the appropriate project records.
7. **Integration:** review changes and repository state before committing. Commits and pushes require explicit authorization from the repository owner.

Apply these general principles:

- The Git repository is the single source of truth for laboratory work.
- Evidence takes precedence over assumptions and unsupported claims.
- Experiments should be reproducible whenever reasonably possible.
- Portability claims must identify the platforms and environments actually tested.
- Prefer POSIX interfaces and behavior when they satisfy the requirements.
- Preserve user-authored content and existing project history.
- Keep the workflow proportional to the complexity and risk of each activity.
- AI-generated contributions must be reviewed and verified like any other contribution.

## Consequences

The laboratory gains a consistent and traceable process for conducting engineering work.

Technical decisions, experiments and their outcomes can be reviewed independently of the original conversation or development session.

The workflow introduces some documentation and verification overhead, which should remain proportional to the work being performed.

The process does not guarantee correctness or universal portability. Those claims remain dependent on evidence produced by actual verification.
