#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
input=$workdir/input
expected=$workdir/expected
missing=$workdir/missing

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf 'alpha\nbeta\ngamma\nalpha beta\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if grep '^alpha' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'grep basic regular expression failed'; fi
printf 'alpha\nalpha beta\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'grep BRE selected incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful grep BRE wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if grep -E '^(alpha|gamma)$' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'grep extended regular expression failed'; fi
printf 'alpha\ngamma\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'grep ERE selected incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful grep ERE wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if grep -e '^beta$' -e '^gamma$' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'grep multiple patterns failed'; fi
printf 'beta\ngamma\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'grep multiple patterns selected incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful multiple-pattern grep wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if grep -v '^alpha' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'grep -v failed'; fi
printf 'beta\ngamma\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'grep -v selected incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful grep -v wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if grep 'beta' < "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'grep failed on standard input'; fi
printf 'beta\nalpha beta\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'grep stdin selected incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful grep stdin wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if grep 'absent-pattern' "$input" >"$stdout_file" 2>"$stderr_file"; then
    fail 'grep unexpectedly succeeded when no line matched'
else
    status=$?
fi
[ "$status" -eq 1 ] || fail 'grep no-match status was not 1'
[ ! -s "$stdout_file" ] || fail 'grep no-match wrote standard output'
[ ! -s "$stderr_file" ] || fail 'grep no-match wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if grep 'alpha' "$missing" >"$stdout_file" 2>"$stderr_file"; then
    fail 'grep unexpectedly succeeded for a missing file'
else
    status=$?
fi
[ "$status" -gt 1 ] || fail 'grep missing-file error did not return status greater than 1'
[ ! -s "$stdout_file" ] || fail 'grep missing-file error wrote standard output'
[ -s "$stderr_file" ] || fail 'grep missing-file error produced no diagnostic'

printf '%s\n' 'PASS: grep BRE, ERE, multiple patterns, inversion, stdin, no-match and error status'
