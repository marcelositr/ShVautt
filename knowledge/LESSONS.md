# Engineering Lessons

Lessons here summarize incidents recorded in canonical project notes and experiment records. Add new lessons when an error could recur.

## Test correctness is independent of test success

**Incident:** the initial shell redirection test passed without proving that stderr actually came from file descriptor 2.

**Cause:** redirection order and descriptor duplication allowed stdout to reach the destination being checked.

**Correction:** capture stdout and stderr in separate files and assert both expected destinations and that the wrong destinations remain empty.

**Prevention:** every descriptor test must verify both the destination and the file descriptor responsible for producing the output. Review the oracle itself, not just the green result.

Canonical note: [False Positive in Standard Error Redirection Test](../projects/shvautt/notes/lesson-test-redirection-false-positive.md).

## Missing prerequisites must fail, not silently skip

**Incident:** the initial runner could skip unavailable mandatory tools and still finish successfully.

**Correction:** preflight every mandatory dependency, emit a clear error and return nonzero before executing the suite. Verify each missing-tool path independently.

**Verified negative cases:** `dash`, `posh`, `bash` and `checkbashisms` were each removed from the test PATH in separate cases. All four behaved as required.

## Keep test-oracle defects separate from implementation defects

The utility experiment exposed expectation defects in `tr`, `env`, `pwd` and `printf` test revisions. Each was corrected and rerun. Superseded failures remain historical evidence and must not be described as failures of the corrected source revision.

In particular:
- `tr -ds` needed repeated spaces after deletion to genuinely test squeezing.
- `env -i` tests must not treat a child shell's automatically maintained `PWD` as proof that an inherited variable leaked.
- The Bash POSIX `pwd` case had to run external logical-path checks before builtin `pwd -P` changed `PWD`.
- The `printf` expected fixture had an unintended final newline although the tested format emitted none.

## Separate the behavior under test from setup behavior

The initial NetBSD `pwd` test depended on how the preceding `cd` updated logical paths. The corrected test starts a fresh selected shell with a valid explicit logical `PWD`, isolating `pwd -L` from `cd` implementation behavior. The correction passed manual CI run #6.

## Record process deviations honestly

A limited assistant-container smoke check was performed before the required Docker pre-validation because Docker was unavailable in that environment. It was explicitly recorded as a workflow-order deviation, not counted as Docker or platform evidence. Future test-file changes must follow the required three-image pre-validation first.

## Do not overstate compatibility

A successful finite matrix is evidence only for the exact scripts, versions, inputs and environments tested. The supplemental POSH `pwd` result remains unclassified pending normative analysis. BSD CI results remain exploratory. Neither supports a broad compatibility claim.
