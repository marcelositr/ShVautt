#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
input=$workdir/input

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf 'one two\nthree\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if counts=$(wc -l < "$input" 2>"$stderr_file"); then :; else fail 'wc -l failed'; fi
set -- $counts
[ "$#" -eq 1 ] && [ "$1" -eq 2 ] || fail 'wc -l returned an incorrect line count'
[ ! -s "$stderr_file" ] || fail 'wc -l wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if counts=$(wc -w < "$input" 2>"$stderr_file"); then :; else fail 'wc -w failed'; fi
set -- $counts
[ "$#" -eq 1 ] && [ "$1" -eq 3 ] || fail 'wc -w returned an incorrect word count'
[ ! -s "$stderr_file" ] || fail 'wc -w wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if counts=$(wc -c < "$input" 2>"$stderr_file"); then :; else fail 'wc -c failed'; fi
set -- $counts
[ "$#" -eq 1 ] && [ "$1" -eq 14 ] || fail 'wc -c returned an incorrect byte count'
[ ! -s "$stderr_file" ] || fail 'wc -c wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if counts=$(wc -m < "$input" 2>"$stderr_file"); then :; else fail 'wc -m failed'; fi
set -- $counts
[ "$#" -eq 1 ] && [ "$1" -eq 14 ] || fail 'wc -m returned an incorrect character count in the C locale'
[ ! -s "$stderr_file" ] || fail 'wc -m wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if counts=$(wc -l -w < "$input" 2>"$stderr_file"); then :; else fail 'wc combined options failed'; fi
set -- $counts
[ "$#" -eq 2 ] && [ "$1" -eq 2 ] && [ "$2" -eq 3 ] || fail 'wc combined options returned incorrect counts'
[ ! -s "$stderr_file" ] || fail 'wc combined options wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if counts=$(printf 'red blue\n' | wc -w 2>"$stderr_file"); then :; else fail 'wc failed on standard input'; fi
set -- $counts
[ "$#" -eq 1 ] && [ "$1" -eq 2 ] || fail 'wc stdin returned an incorrect word count'
[ ! -s "$stderr_file" ] || fail 'wc stdin wrote standard error'

printf '%s\n' 'PASS: wc line, word, byte, character, combined-option and stdin counts'
