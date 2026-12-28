#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
expected_file=$workdir/expected

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

check_output()
{
    label=$1
    shift
    : > "$stdout_file"
    : > "$stderr_file"

    if "$@" >"$stdout_file" 2>"$stderr_file"; then
        :
    else
        status=$?
        fail "$label returned unexpected status $status"
    fi

    cmp -s "$expected_file" "$stdout_file" || fail "$label produced unexpected standard output"
    [ ! -s "$stderr_file" ] || fail "$label wrote unexpected standard error"
}

printf '%s|%s|%s\n' 'text' '42' '%' > "$expected_file"
check_output 'shell printf string, integer and percent formats' \
    printf '%s|%d|%%\n' 'text' 42

check_output 'external printf string, integer and percent formats' \
    env printf '%s|%d|%%\n' 'text' 42

printf '%s' 'one:1;two:2;' > "$expected_file"
check_output 'shell printf format reuse' \
    printf '%s:%d;' one 1 two 2

check_output 'external printf format reuse' \
    env printf '%s:%d;' one 1 two 2

printf 'first\nsecond\tend' > "$expected_file"
check_output 'shell printf percent-b escape processing' \
    printf '%b' 'first\nsecond\tend'

check_output 'external printf percent-b escape processing' \
    env printf '%b' 'first\nsecond\tend'

printf '%s' 'no-newline' > "$expected_file"
check_output 'shell printf without an implicit newline' \
    printf '%s' 'no-newline'

check_output 'external printf without an implicit newline' \
    env printf '%s' 'no-newline'

printf '%s\n' 'PASS: printf shell builtin and external utility formats, repeated operands, %b escapes and output boundaries'
