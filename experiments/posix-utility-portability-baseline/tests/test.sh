#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
existing_file=$workdir/existing-file
directory=$workdir/existing-directory
missing_file=$workdir/missing-file

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

: > "$existing_file"
if ! mkdir "$directory"; then
    fail 'could not create the test directory fixture'
fi

check_status()
{
    label=$1
    expected_status=$2
    shift 2

    : > "$stdout_file"
    : > "$stderr_file"

    if "$@"; then
        status=0
    else
        status=$?
    fi

    [ "$status" -eq "$expected_status" ] || fail "$label returned status $status instead of $expected_status"
    [ ! -s "$stdout_file" ] || fail "$label wrote unexpected standard output"
    [ ! -s "$stderr_file" ] || fail "$label wrote unexpected standard error"
}

check_status 'shell test non-empty string' 0 test -n value
check_status 'shell test empty string' 0 test -z ''
check_status 'shell test string equality' 0 test value = value
check_status 'shell test string inequality' 0 test left != right
check_status 'shell test false string equality' 1 test left = right
check_status 'shell test integer equality' 0 test 7 -eq 7
check_status 'shell test integer inequality' 0 test 7 -ne 8
check_status 'shell test integer greater-than' 0 test 8 -gt 7
check_status 'shell test integer less-than' 0 test 7 -lt 8
check_status 'shell test regular file' 0 test -f "$existing_file"
check_status 'shell test directory' 0 test -d "$directory"
check_status 'shell test missing file' 0 test ! -f "$missing_file"
check_status 'shell test false predicate' 1 test -f "$missing_file"

check_status 'external test non-empty string' 0 env test -n value
check_status 'external test empty string' 0 env test -z ''
check_status 'external test string equality' 0 env test value = value
check_status 'external test string inequality' 0 env test left != right
check_status 'external test false string equality' 1 env test left = right
check_status 'external test integer equality' 0 env test 7 -eq 7
check_status 'external test integer inequality' 0 env test 7 -ne 8
check_status 'external test integer greater-than' 0 env test 8 -gt 7
check_status 'external test integer less-than' 0 env test 7 -lt 8
check_status 'external test regular file' 0 env test -f "$existing_file"
check_status 'external test directory' 0 env test -d "$directory"
check_status 'external test missing file' 0 env test ! -f "$missing_file"
check_status 'external test false predicate' 1 env test -f "$missing_file"

printf '%s\n' 'PASS: test shell builtin and external utility string, integer, file predicates and exit statuses'
