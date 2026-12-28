#!/bin/sh

workdir=$1

if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
first=$workdir/first
second=$workdir/second
empty=$workdir/empty
expected=$workdir/expected
missing=$workdir/missing

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf 'alpha\n' > "$first"
printf 'beta\n' > "$second"
: > "$empty"
printf 'alpha\n' > "$expected"

: > "$stdout_file"
: > "$stderr_file"
if cat "$first" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed for one file operand'
fi
cmp -s "$expected" "$stdout_file" || fail 'cat output differs for one file operand'
[ ! -s "$stderr_file" ] || fail 'successful cat wrote to standard error'

printf 'alpha\nbeta\n' > "$expected"
: > "$stdout_file"
: > "$stderr_file"
if cat "$first" "$second" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed for multiple file operands'
fi
cmp -s "$expected" "$stdout_file" || fail 'cat did not preserve operand order'
[ ! -s "$stderr_file" ] || fail 'successful multiple-operand cat wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'from-stdin\n' | cat >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed when reading standard input without operands'
fi
printf 'from-stdin\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cat did not copy standard input exactly'
[ ! -s "$stderr_file" ] || fail 'successful stdin cat wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'middle-stdin\n' | cat "$first" - "$second" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed with stdin between file operands'
fi
printf 'alpha\nmiddle-stdin\nbeta\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cat did not read stdin at the position of the hyphen operand'
[ ! -s "$stderr_file" ] || fail 'successful mixed-input cat wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'once\n' | cat - "$empty" - >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed with repeated hyphen operands'
fi
printf 'once\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cat did not accept repeated hyphen operands without reopening stdin'
[ ! -s "$stderr_file" ] || fail 'successful repeated-stdin cat wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"
if cat "$empty" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed for an empty file'
fi
[ ! -s "$stdout_file" ] || fail 'cat produced output for an empty file'
[ ! -s "$stderr_file" ] || fail 'successful empty-file cat wrote to standard error'

printf 'no-final-newline' > "$first"
: > "$stdout_file"
: > "$stderr_file"
if cat "$first" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat failed for a file without a final newline'
fi
cmp -s "$first" "$stdout_file" || fail 'cat changed data without a final newline'
[ ! -s "$stderr_file" ] || fail 'successful no-final-newline cat wrote to standard error'

printf 'option-data\n' > "$expected"
: > "$stdout_file"
: > "$stderr_file"
if cat -u "$expected" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'cat rejected the required -u option'
fi
cmp -s "$expected" "$stdout_file" || fail 'cat -u changed the input data'
[ ! -s "$stderr_file" ] || fail 'successful cat -u wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"
if cat "$missing" >"$stdout_file" 2>"$stderr_file"; then
    fail 'cat unexpectedly succeeded for a nonexistent file'
else
    status=$?
fi
[ "$status" -ne 0 ] || fail 'cat missing-file failure returned status zero'
[ ! -s "$stdout_file" ] || fail 'cat missing-file failure wrote unexpected standard output'
[ -s "$stderr_file" ] || fail 'cat missing-file failure produced no diagnostic'

printf '%s\n' 'PASS: cat file order, stdin, repeated -, empty input, byte preservation, -u and error status'
