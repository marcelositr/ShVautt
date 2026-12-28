# ShVautt Knowledge Base

This directory is the agent-oriented knowledge layer for the ShVautt engineering laboratory.

It exists to preserve working context across conversations, sessions and AI agents. It is an index and synthesis layer, not a replacement for source code, experiment artifacts, test plans, evidence, accepted decisions or the repository's root instructions.

## Start here

1. [Agent context](AGENT-CONTEXT.md): mandatory working rules and safety constraints.
2. [Project map](PROJECT-MAP.md): repository layout and authoritative record locations.
3. [Workflow](WORKFLOW.md): approved engineering process.
4. [Decisions](DECISIONS.md): accepted engineering decisions.
5. [Experiments](EXPERIMENTS.md): experiment summaries and evidence boundaries.
6. [Lessons](LESSONS.md): failures, causes, corrections and prevention.
7. [Current state](CURRENT-STATE.md): latest verified state and unresolved work.

## Source-of-truth hierarchy

When records differ, use this order:

1. Current repository contents and executable source/tests.
2. Accepted decision records and experiment records in their canonical locations.
3. Current project state and supporting notes.
4. This knowledge directory, which summarizes and links to those records.
5. Conversation recollections or agent memory.

This directory must never silently override a canonical record. Correct the canonical record first when it is wrong, then update this summary.

## Maintenance rules

- Update this knowledge base when a decision, experiment result, workflow rule or important lesson changes.
- Keep historical results labeled with the exact revision/scope they describe.
- Distinguish verified evidence, interpretation, assumptions and open questions.
- Never invent missing dates, outputs, commits, test results or approvals.
- Prefer links to canonical records over copying long technical content.
- Do not claim a task is complete while relevant code, tests, evidence and documentation disagree.
- Preserve failed and inconclusive results; they are part of the laboratory record.

## Project identity

ShVautt is the user's single engineering laboratory and single working repository. All laboratory source, experiments, decisions, documentation, tests and evidence belong here. Engcrate may be used as a local documentation-management tool, but it is not a separate ShVautt laboratory or the source of truth.
