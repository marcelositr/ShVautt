# Reusable Engineering Lessons

These lessons come from concrete shell and utility portability investigations. They are written as preventive rules so the same classes of failure are less likely to recur.

## 1. A passing redirection test can be a false positive

**Symptom:** A test appeared to verify standard error but passed even when output originated on standard output.

**Cause:** The test checked a destination file without proving which file descriptor produced the content. Redirection order and descriptor duplication can make an incorrect test look successful.

**Prevention:**
- Capture stdout and stderr independently.
- Assert the expected content in the correct destination.
- Assert that the wrong destination is empty.
- Trace redirections from left to right.
- Verify the descriptor being tested, not merely the final file contents.

## 2. Mandatory prerequisites must fail before the suite starts

**Symptom:** A test runner could skip a missing shell or static-analysis tool and still report success.

**Cause:** Missing tools were treated as optional skips and the final status did not require every mandatory check to execute.

**Prevention:**
- Define mandatory tools explicitly.
- Check all prerequisites before running tests.
- Exit nonzero with a precise diagnostic when any mandatory tool is absent.
- Test every missing-prerequisite path independently.
- Ensure no test output is produced after a failed preflight.

## 3. Review the test oracle independently

**Symptom:** A suite reported success or failure for reasons unrelated to the behavior under test.

**Cause:** The expected output, fixture or assertion did not model the actual command semantics precisely.

**Examples:**
- A `printf` fixture expected a final newline although the tested format did not emit one.
- A `tr` expected result did not match the semantics of the selected delete/squeeze operations.
- An environment test treated a child shell's own `PWD` variable as evidence that a supposedly cleared variable had leaked.
- A path test allowed an earlier `pwd -P` call to change `PWD` before the logical-path assertion.

**Prevention:**
- Derive expectations from the specification.
- Check exact bytes, including final newline.
- Separate shell-generated environment state from inherited environment.
- Avoid setup operations that mutate the state being tested.
- Correct the oracle, then rerun the full affected matrix.

## 4. Separate shell builtins from external utilities

**Symptom:** A test appeared to test a utility but actually invoked a shell builtin, or compared different command forms without noticing.

**Cause:** Names such as `printf`, `test` and `pwd` may refer to builtins or external commands.

**Prevention:**
- State explicitly which form is under test.
- Use a controlled invocation method to reach the external utility.
- Record both forms when their behavior is relevant.
- Do not infer external utility behavior from a builtin result.

## 5. Separate logical and physical path behavior

**Symptom:** A logical-path assertion failed after a prior operation or on a particular shell.

**Cause:** The shell may update or normalize `PWD`; `cd`, builtin `pwd -L`, builtin `pwd -P` and external `pwd` are distinct behaviors.

**Prevention:**
- Test logical and physical paths independently.
- Use a fresh child shell when startup state matters.
- Supply a valid logical `PWD` only when the test is specifically about that behavior.
- Check the applicable POSIX requirement before calling an implementation non-conforming.
- Keep observations such as the supplemental POSH result unclassified until normative analysis is complete.

## 6. Do not confuse a missing test dependency with a utility defect

**Symptom:** A shell test failed because a command used by the test was unavailable in a minimal image.

**Cause:** The test environment lacked a required external utility, even though the test's target behavior was unrelated to that dependency.

**Prevention:**
- Inventory harness dependencies separately from the behavior under test.
- Install or provide only declared prerequisites.
- Report missing dependencies as unavailable or environment failures, not as target utility failures.
- Do not weaken the test to conceal a missing prerequisite.

## 7. Keep implementation families distinct from execution contexts

**Symptom:** A report overstated the number of independent implementations because it counted every container or invocation separately.

**Cause:** Multiple contexts used the same shell or utility implementation family.

**Prevention:**
- Report both execution-context count and implementation-family count.
- Identify shared implementations explicitly.
- Treat Alpine BusyBox ash and BusyBox standalone as separate contexts within the BusyBox family.
- Treat local `/bin/sh` and explicit Dash as separate invocations of Dash.

## 8. Inspect generated source after serialization

**Symptom:** Generated shell files contained escaped text that was not intended to appear in the final source.

**Cause:** Escaping required by an intermediate generation layer was preserved literally in the output.

**Prevention:**
- Inspect the exact resulting file or diff.
- Look for unintended backslashes, altered quotes and missing newlines.
- Run syntax checks against the serialized file, not a template or prompt.
- Review the committed bytes before trusting generated source.

## 9. Do not classify surprising behavior by intuition

**Symptom:** An implementation difference looked like a standards violation or a test defect.

**Cause:** The normative requirement, unspecified behavior or test setup had not been examined closely enough.

**Prevention:**
- Read the applicable normative clause.
- Inspect implementation documentation for relevant behavior.
- Reproduce the observation with a minimal test.
- Review whether the test isolates the intended behavior.
- Keep the classification open until evidence supports a conclusion.

## 10. A test matrix is not a universal guarantee

**Symptom:** A finite set of passing tests was described as proof of general POSIX or cross-platform compatibility.

**Cause:** The conclusion exceeded the tested inputs, versions, implementations or operating systems.

**Prevention:**
- State the exact matrix and test inventory.
- Keep historical and supplemental results separate.
- Name untested platforms and known exclusions.
- Describe results as evidence for tested cases, not universal proof.
