# ShVautt

**An independent engineering laboratory for portable Unix software and AI-assisted development.**

ShVautt is where ideas are explored, prototypes are built, technical decisions are tested, and engineering practices are evaluated through real implementation work. It is a laboratory, not a product: there is no predefined completion date and no fixed feature list. Experiments and scope change as new questions emerge.

## Purpose

Investigate how small software projects can remain portable, understandable, reliable, and maintainable as they evolve — and how AI-assisted development behaves over time: whether an agent can preserve project context, respect established constraints, explain its changes, and avoid regressions as the codebase and requirements change.

## Scope

- **Portability:** Unix-like systems, especially Linux and BSD, preferring POSIX interfaces where they are sufficient.
- **Shell correctness:** `/bin/sh` and POSIX shell behavior as portability constraints, never assuming Bash or GNU-specific extensions.
- **Explicit decisions:** requirements, constraints, trade-offs, and the reasons behind technical choices, recorded.
- **Reliability:** reproducible tests and regression checks after changes.
- **Maintainability:** clear, reviewable implementations over unnecessary complexity.
- **AI-assisted development:** context retention, instruction adherence, technical accuracy, and the quality of AI-produced changes.

## Working principles

- Evidence takes precedence over assumptions.
- Portability claims require tests or clearly documented limitations. The laboratory does not promise universal portability or perfect behavior; it makes assumptions visible and documents what works, what fails, and why.
- Experiments are reproducible whenever practical.
- Failures and rejected approaches are useful results and are documented.
- Existing constraints and accepted decisions are not silently changed.
- Changes remain reviewable, with purpose and validation made clear.

## Repository

Source code, experiments, tests, technical documentation, decisions, and recorded results live together in this single repository and evolve under version control. Git history is the record of how the work changes.

Current status, experiment results, and technical detail belong to the internal documentation under `projects/shvautt/` and `experiments/`, not to this README, which stays stable: purpose, scope, and principles.

---

*One repository. Continuous experimentation. Practical engineering.*
