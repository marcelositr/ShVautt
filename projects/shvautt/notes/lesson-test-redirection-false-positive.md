---
created_at: 2026-12-27T20:22:24.278269826Z
id: 8e731dd7-5874-4c54-9596-64747324c5fa
project: shvautt
schema_version: 1
title: "# Lesson: False Positive in Standard Error Redirection Test"
type: project-note
updated_at: 2026-12-27T20:22:24.278269826Z
---

# Lesson: False Positive in Standard Error Redirection Test

## Incident

The initial POSIX shell portability suite reported all tests as passing, but the redirection test did not correctly verify the origin of standard error output.

## Symptom

The test passed even though the output was produced through standard output redirected into the standard error destination.

## Root cause

The redirection order and file descriptor duplication caused the test to verify the destination file without proving that the command actually wrote to file descriptor 2.

The test checked the resulting file content, but not the correctness of the descriptor behavior.

## Correction

The test must independently verify standard output and standard error.

Each stream must be redirected to a separate destination, and the test must confirm that each destination contains only its expected output.

## Preventive rule

Tests involving file descriptors must verify both:

1. The destination receiving the output.
2. The file descriptor responsible for producing it.

A passing test is not sufficient evidence unless the test actually verifies the intended behavior.

## Engineering lesson

Test correctness must be reviewed independently of test results.

A green test suite can contain false positives. AI-generated tests require the same technical scrutiny as AI-generated production code.

## Status

Corrected and verified. The revised redirection test passed under Dash, POSH and Bash in POSIX mode.
