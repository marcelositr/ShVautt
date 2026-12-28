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
| `experiments/` | Experiment definitions, test plans, scripts and records | Canonical experiment artifacts |
| `knowledge/` | Agent-oriented context and navigation | Derived summary; never overrides canonical records |
| `.github/workflows/` | GitHub Actions workflows | Executable CI configuration |

## Accepted decisions

- `projects/shvautt/decisions/engineering-workflow.md`
- `projects/shvautt/decisions/experiment-lifecycle.md`
- `projects/shvautt/decisions/posix-shell-engineering-rules.md`

## Known experiment locations

- POSIX Shell Portability Baseline: inspect the current directory name under `experiments/`; its records cover shell behavior, the runner, and the ten focused shell tests.
- POSIX Utility Portability Baseline: `experiments/posix-utility-portability-baseline/`; contains the 21 utility tests, runner, experiment record and test plan.

Use the paths present on the current branch as authoritative. Do not create duplicate experiment directories because a historical note uses a different label.

## Important project note

- `projects/shvautt/notes/lesson-test-redirection-false-positive.md`: test-oracle lesson.
- `projects/shvautt/notes/manual-portability-ci.md`: manual portability CI design, targets, execution history and limitations.
- `projects/shvautt/notes/posix-shell-baseline.md`: shell baseline supporting record.

## Local-only operational state

Engcrate instance metadata, caches, indexes and local Git state may be ignored or untracked. They are not automatically part of the remote repository. Do not delete or recreate local instance state based only on this knowledge directory. The user previously reported an accidental local `~/ShVautt/--help` Engcrate instance; preserve it unless the user explicitly authorizes cleanup.

## Navigation rule

Before changing an experiment, inspect its own `experiment.md`, `test-plan.md`, runner, tests and related project state. This map is only a starting point.
