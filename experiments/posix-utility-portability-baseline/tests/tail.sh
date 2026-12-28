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
if tail -n 3 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tail -n 3 failed'; fi
printf 'ten\neleven\ntwelve\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tail -n 3 returned incorrect lines'
[ ! -s "$stderr_file" ] || fail 'tail -n 3 wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if tail -n 0 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tail -n 0 failed'; fi
[ ! -s "$stdout_file" ] || fail 'tail -n 0 produced output'
[ ! -s "$stderr_file" ] || fail 'tail -n 0 wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if tail "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tail default line count failed'; fi
printf 'three\nfour\nfive\nsix\nseven\neight\nnine\nten\neleven\ntwelve\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tail default did not return ten lines'
[ ! -s "$stderr_file" ] || fail 'tail default case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if tail -n 20 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tail count greater than input failed'; fi
cmp -s "$input" "$stdout_file" || fail 'tail count greater than input did not return all lines'
[ ! -s "$stderr_file" ] || fail 'tail oversized count wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if tail -n +3 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tail -n +3 failed'; fi
printf 'three\nfour\nfive\nsix\nseven\neight\nnine\nten\neleven\ntwelve\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tail -n +3 returned incorrect lines'
[ ! -s "$stderr_file" ] || fail 'tail -n +3 wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'red\nblue\ngreen\n' | tail -n 2 >"$stdout_file" 2>"$stderr_file"; then :; else fail 'tail failed on standard input'; fi
printf 'blue\ngreen\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'tail produced incorrect standard-input output'
[ ! -s "$stderr_file" ] || fail 'tail stdin case wrote standard error'

printf '%s\n' 'PASS: tail -n, zero lines, default count, oversized count, +N and stdin'
