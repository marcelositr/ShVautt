# Knowledge Map

This directory is the complete scope of this portable POSIX reference. It does not depend on files or tools outside this directory.

| File | Responsibility |
|---|---|
| `README.md` | Purpose, scope, navigation and evidence authority |
| `AGENT-CONTEXT.md` | Operating context and review discipline for AI agents |
| `DECISIONS.md` | Stable engineering principles for portable shell and utilities |
| `WORKFLOW.md` | Investigation, implementation and verification process |
| `EXPERIMENTS.md` | Historical portability baselines and evidence limits |
| `LESSONS.md` | Reusable failure analysis and preventive guidance |
| `CURRENT-STATE.md` | Coverage, unresolved questions and maintenance state |
| `PROJECT-MAP.md` | This directory map |

## Topic boundaries

### Shell language

Covers POSIX shell syntax and semantics, quoting, expansion, functions, parameters, control flow, command substitution, pipelines, redirections, traps and exit status.

### POSIX utilities

Covers utility interfaces specified by POSIX, including standard input/output behavior, options, operands, diagnostics and status codes. Builtins and external commands must be identified separately.

### Portability testing

Covers test-oracle design, controlled environments, implementation matrices, prerequisite validation, static analysis and evidence classification.

### Implementation comparisons

Dash, POSH, Bash POSIX mode, BusyBox ash, GNU utilities and BSD systems may be used as test targets or comparison points. Their behavior must be labeled accurately. A comparison target is not automatically a normative authority.

## Reference policy

- Link to public normative specifications and implementation manuals when useful.
- Do not link to private project files or assume a particular repository path.
- If future material grows beyond this directory, add it only when it remains broadly reusable and update this map.
- Keep historical experiment descriptions in `EXPERIMENTS.md`; put recurring preventive rules in `LESSONS.md`.
- Keep stable engineering principles in `DECISIONS.md`; put the process for applying them in `WORKFLOW.md`.
