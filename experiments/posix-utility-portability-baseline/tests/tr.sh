#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
expected=$workdir/expected

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

: > "$stdout_file"
: > "$stderr_file"
if printf 'abc cab\n' | tr 'abc' 'ABC' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tr character translation failed'; fi
printf 'ABC CAB\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tr translated characters incorrectly'
[ ! -s "$stderr_file" ] || fail 'successful tr translation wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'a1b2c3\n' | tr -d '0123456789' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tr deletion failed'; fi
printf 'abc\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tr -d did not delete selected characters'
[ ! -s "$stderr_file" ] || fail 'successful tr deletion wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'a   b\n\n\n' | tr -s ' ' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tr squeeze failed'; fi
printf 'a b\n\n\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tr -s changed characters other than repeated selected spaces'
[ ! -s "$stderr_file" ] || fail 'successful tr squeeze wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'abcXYZ123\n' | tr '[:lower:]' '[:upper:]' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tr POSIX character classes failed'; fi
printf 'ABCXYZ123\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tr character-class translation was incorrect'
[ ! -s "$stderr_file" ] || fail 'successful tr character-class translation wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'a1  2  b3   c\n' | tr -ds '0123456789' ' ' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tr combined delete and squeeze failed'; fi
printf 'a b c\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tr -ds did not delete digits and squeeze repeated spaces'
[ ! -s "$stderr_file" ] || fail 'successful tr -ds wrote standard error'

printf '%s\n' 'PASS: tr translation, deletion, squeezing, POSIX character classes and combined options'
