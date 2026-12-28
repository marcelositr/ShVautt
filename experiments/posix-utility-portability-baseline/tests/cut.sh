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

printf 'red:green:blue\nplain\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if cut -b 1-3 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'cut -b failed'; fi
printf 'red\npla\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cut -b selected incorrect bytes'
[ ! -s "$stderr_file" ] || fail 'cut -b wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cut -c 1,3 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'cut -c failed'; fi
printf 'rd\npa\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cut -c selected incorrect characters'
[ ! -s "$stderr_file" ] || fail 'cut -c wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cut -f 1,3 -d ':' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'cut -f with delimiter failed'; fi
printf 'red:blue\nplain\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cut -f selected incorrect fields or changed delimiter-free lines'
[ ! -s "$stderr_file" ] || fail 'cut -f wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cut -s -f 1,3 -d ':' "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'cut -s failed'; fi
printf 'red:blue\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cut -s did not suppress lines without the delimiter'
[ ! -s "$stderr_file" ] || fail 'cut -s wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if cut -c 3,1-2,2 "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'cut with overlapping unordered list failed'; fi
printf 'red\npla\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cut did not emit selected positions once in input order'
[ ! -s "$stderr_file" ] || fail 'cut overlapping-list case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'first:second\n' | cut -f 2 -d ':' >"$stdout_file" 2>"$stderr_file"; then :; else fail 'cut failed on standard input'; fi
printf 'second\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'cut produced incorrect standard-input output'
[ ! -s "$stderr_file" ] || fail 'cut stdin case wrote standard error'

printf '%s\n' 'PASS: cut byte/character/field selection, delimiter, -s, list ordering and stdin'
