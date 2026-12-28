# Project Map

## Repository role

`github.com/marcelositr/ShVautt` is the only ShVautt engineering laboratory and source of truth. Do not create or assume a parallel laboratory repository.

## Important locations

| Path | Purpose | Authority |
|---|---|---|
| `AGENTS.md` | Instructions for AI agents in this repository | Mandatory root instructions |
| `README.md` | Repository overview | User-maintained; do not modify without request |
| `projects/shvautt/state.md` | Current project state and summarized progress | Canonical project-state record |
| `projects/shvautt/decisions/` | Accepted engineering decisions | Canonical decision records |
| `projects/shvautt/notes/` | Lessons, operational notes and supporting records | Canonical project notes |
| `experiments/` | Experiment test scripts, plans and records | Canonical experiment artifacts |
| `knowledge/` | Agent-oriented context and navigation | Derived summary; never overrides canonical records |
| `.github/workflows/` | GitHub Actions workflows | Executable CI configuration |

## Accepted decisions

- `projects/shvautt/decisions/engineering-workflow.md`
- `projects/shvautt/decisions/experiment-lifecycle.md`
- `projects/shvautt/decisions/posix-shell-engineering-rules.md`

## Experiment 001: POSIX Shell Portability Baseline

- Test scripts and runner: `experiments/posix-shell-baseline/tests/`.
- Supporting baseline record: `projects/shvautt/notes/posix-shell-baseline.md`.
- Test-oracle lesson: `projects/shvautt/notes/lesson-test-redirection-false-positive.md`.
- Project-level result summary: `projects/shvautt/state.md`.

The current tree does not contain a separate `experiment.md` or `test-plan.md` in this experiment directory. Do not invent or assume those files exist.

## Experiment 002: POSIX Utility Portability Baseline

- Experiment record: `experiments/posix-utility-portability-baseline/experiment.md`.
- Test plan: `experiments/posix-utility-portability-baseline/test-plan.md`.
- Test scripts and runner: `experiments/posix-utility-portability-baseline/tests/`.

## Important project notes

- `projects/shvautt/notes/lesson-test-redirection-false-positive.md`: test-oracle lesson.
- `projects/shvautt/notes/manual-portability-ci.md`: manual portability CI design, targets, execution history and limitations.
- `projects/shvautt/notes/posix-shell-baseline.md`: shell baseline supporting record.

## Local-only operational state

Engcrate instance metadata, caches, indexes and local Git state may be ignored or untracked. They are not automatically part of the remote repository. Do not delete or recreate local instance state based only on this knowledge directory. The user previously reported an accidental local `~/ShVautt/--help` Engcrate instance; preserve it unless the user explicitly authorizes cleanup.

## Navigation rule

Before changing an experiment, inspect its own records, runner, tests and related project state. This map is only a starting point. Use the exact paths on the current branch as authoritative.
