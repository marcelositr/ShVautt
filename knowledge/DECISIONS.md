# Accepted Engineering Decisions

This page indexes the currently accepted ShVautt decisions. The linked decision records are canonical and contain the full rationale and consequences.

## 1. Engineering Workflow

[Canonical record](../projects/shvautt/decisions/engineering-workflow.md)  
ID: `bebf9ba1-d872-4313-bfc0-58763b88ee68`

Key commitments:

- One repository is the source of truth for all laboratory work.
- Evidence takes precedence over assumptions.
- Experiments should be reproducible when reasonably possible.
- Portability claims must match tested platforms.
- AI-generated work receives normal technical review.
- Commits and pushes require explicit owner authorization.

## 2. Experiment Lifecycle

[Canonical record](../projects/shvautt/decisions/experiment-lifecycle.md)  
ID: `45d68f92-4686-4820-8296-720fe71749aa`

Stages: Definition, Hypothesis, Environment, Execution, Verification, Evaluation and Conclusion.

Failed and inconclusive results remain valid records. Document environment, evidence, limitations and significant scope changes. Experiments do not automatically become products.

## 3. POSIX Shell Engineering Rules

[Canonical record](../projects/shvautt/decisions/posix-shell-engineering-rules.md)  
ID: `c776182d-ce04-4d9e-a0d1-d82a2ed31c42`

Key commitments:

- Default portable interpreter: `#!/bin/sh`.
- POSIX shell syntax and standard utilities; no Bash-only syntax or unmarked GNU assumptions.
- Explicit quoting, expansion, redirection and status handling.
- Prefer simple, maintainable code and minimal dependencies.
- Test with Dash, POSH and Bash POSIX mode as independent checks where available.
- Use `checkbashisms` as auxiliary static analysis, not proof.
- Never claim universal POSIX or cross-platform compatibility from a narrow test matrix.

## Decision governance

This index does not create or change decisions. A new or revised decision must be explicitly discussed, approved and recorded in the canonical decision directory. Update this index afterward.
