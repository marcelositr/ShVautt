#!/bin/sh

workdir=$1

if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
same_one=$workdir/same-one
same_two=$workdir/same-two
different_one=$workdir/different-one
different_two=$workdir/different-two
multiple_two=$workdir/multiple-differences
longer=$workdir/longer
missing=$workdir/missing

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf 'same-content\n' > "$same_one"
printf 'same-content\n' > "$same_two"
printf 'abcde\n' > "$different_one"
printf 'abXde\n' > "$different_two"
printf 'aXcYe\n' > "$multiple_two"
printf 'abcde\nextra\n' > "$longer"

: > "$stdout_file"
: > "$stderr_file"
if cmp "$same_one" "$same_two" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cmp returned failure for identical files'
fi
[ ! -s "$stdout_file" ] || fail 'cmp wrote standard output for identical files'
[ ! -s "$stderr_file" ] || fail 'cmp wrote standard error for identical files'

: > "$stdout_file"
: > "$stderr_file"
if cmp "$different_one" "$different_two" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cmp returned success for different files'
else
    status=$?
fi
[ "$status" -eq 1 ] || fail 'cmp did not return status 1 for different files'
[ -s "$stdout_file" ] || fail 'cmp default mode did not report the first difference'
[ ! -s "$stderr_file" ] || fail 'cmp default difference wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cmp -l "$different_one" "$different_two" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cmp -l returned success for different files'
else
    status=$?
fi
[ "$status" -eq 1 ] || fail 'cmp -l did not return status 1 for different files'
[ -s "$stdout_file" ] || fail 'cmp -l did not report differing bytes'
[ ! -s "$stderr_file" ] || fail 'cmp -l difference wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cmp -l "$different_one" "$multiple_two" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cmp -l returned success for multiple differing bytes'
else
    status=$?
fi
[ "$status" -eq 1 ] || fail 'cmp -l multiple-difference case did not return status 1'
line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
done < "$stdout_file"
[ "$line_count" -eq 2 ] || fail 'cmp -l did not report each differing byte'
[ ! -s "$stderr_file" ] || fail 'cmp -l multiple-difference case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cmp -s "$different_one" "$different_two" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cmp -s returned success for different files'
else
    status=$?
fi
[ "$status" -eq 1 ] || fail 'cmp -s did not return status 1 for different files'
[ ! -s "$stdout_file" ] || fail 'cmp -s wrote standard output for different files'
[ ! -s "$stderr_file" ] || fail 'cmp -s wrote standard error for different files'

: > "$stdout_file"
: > "$stderr_file"
if cmp "$different_one" "$longer" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cmp returned success when one file was a prefix of the other'
else
    status=$?
fi
[ "$status" -eq 1 ] || fail 'cmp prefix comparison did not return status 1'
[ ! -s "$stdout_file" ] || fail 'cmp prefix comparison wrote unexpected standard output'
[ -s "$stderr_file" ] || fail 'cmp prefix comparison did not report the shorter file reaching EOF'

: > "$stdout_file"
: > "$stderr_file"
if printf 'same-content\n' | cmp - "$same_one" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cmp failed when the first operand selected standard input'
fi
[ ! -s "$stdout_file" ] || fail 'cmp stdin equality wrote standard output'
[ ! -s "$stderr_file" ] || fail 'cmp stdin equality wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cmp "$same_one" "$missing" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cmp unexpectedly succeeded for a nonexistent file'
else
    status=$?
fi
[ "$status" -gt 1 ] || fail 'cmp missing-file error did not return a status greater than 1'
[ -s "$stderr_file" ] || fail 'cmp missing-file error produced no diagnostic'

printf '%s\n' 'PASS: cmp equality, differences, -l, -s, prefix, stdin and error status'
