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

printf 'one\ntwo\nthree\nfour\nfive\nsix\nseven\neight\nnine\nten\neleven\ntwelve\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if head -n 3 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'head -n 3 failed'; fi
printf 'one\ntwo\nthree\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'head -n 3 returned incorrect lines'
[ ! -s "$stderr_file" ] || fail 'head -n 3 wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if head "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'head default line count failed'; fi
printf 'one\ntwo\nthree\nfour\nfive\nsix\nseven\neight\nnine\nten\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'head default did not return ten lines'
[ ! -s "$stderr_file" ] || fail 'head default case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if head -n 20 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'head count greater than input failed'; fi
cmp -s "$input" "$stdout_file" || fail 'head count greater than input did not return all lines'
[ ! -s "$stderr_file" ] || fail 'head oversized count wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'red\nblue\n' | head -n 1 >"$stdout_file" 2>"$stderr_file"; then :; else fail 'head failed on standard input'; fi
printf 'red\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'head produced incorrect standard-input output'
[ ! -s "$stderr_file" ] || fail 'head stdin case wrote standard error'

printf '%s\n' 'PASS: head -n, default count, oversized count and stdin'
