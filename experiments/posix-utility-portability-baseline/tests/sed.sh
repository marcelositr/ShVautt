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

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf 'cat one\ndog two\ncat three\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if sed -n '2p' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sed address and print failed'; fi
printf 'dog two\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sed -n address selected incorrect line'
[ ! -s "$stderr_file" ] || fail 'successful sed address command wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if sed 's/cat/dog/g' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sed substitution failed'; fi
printf 'dog one\ndog two\ndog three\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sed substitution output was incorrect'
[ ! -s "$stderr_file" ] || fail 'successful sed substitution wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if sed '/^dog/d' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sed delete command failed'; fi
printf 'cat one\ncat three\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sed delete command removed incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful sed delete command wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if sed -n -e '1p' -e '3p' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sed multiple -e scripts failed'; fi
printf 'cat one\ncat three\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sed multiple scripts selected incorrect lines'
[ ! -s "$stderr_file" ] || fail 'successful sed multiple scripts wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'red\nblue\n' | sed 's/red/green/' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sed failed on standard input'; fi
printf 'green\nblue\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sed stdin substitution output was incorrect'
[ ! -s "$stderr_file" ] || fail 'successful sed stdin command wrote standard error'

printf '%s\n' 'PASS: sed address selection, substitution, deletion, -n, multiple scripts and stdin'
