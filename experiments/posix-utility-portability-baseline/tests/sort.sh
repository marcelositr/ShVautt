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
first=$workdir/first
second=$workdir/second

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

printf 'pear\napple\norange\napple\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if sort "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sort lexical ordering failed'; fi
printf 'apple\napple\norange\npear\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sort produced incorrect lexical order'
[ ! -s "$stderr_file" ] || fail 'sort lexical case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if sort -r "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sort reverse ordering failed'; fi
printf 'pear\norange\napple\napple\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sort -r produced incorrect reverse order'
[ ! -s "$stderr_file" ] || fail 'sort reverse case wrote standard error'

printf '10\n2\n1\n' > "$input"
: > "$stdout_file"
: > "$stderr_file"
if sort -n "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sort numeric ordering failed'; fi
printf '1\n2\n10\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sort -n produced incorrect numeric order'
[ ! -s "$stderr_file" ] || fail 'sort numeric case wrote standard error'

printf 'b\na\nb\nc\na\n' > "$input"
: > "$stdout_file"
: > "$stderr_file"
if sort -u "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sort unique failed'; fi
printf 'a\nb\nc\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sort -u did not emit sorted unique lines'
[ ! -s "$stderr_file" ] || fail 'sort unique case wrote standard error'

printf 'zeta\nalpha\n' > "$first"
printf 'gamma\nbeta\n' > "$second"
: > "$stdout_file"
: > "$stderr_file"
if sort "$first" "$second" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sort multiple operands failed'; fi
printf 'alpha\nbeta\ngamma\nzeta\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sort did not sort records across all operands'
[ ! -s "$stderr_file" ] || fail 'sort multiple-operands case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if printf 'delta\ncharlie\n' | sort >"$stdout_file" 2>"$stderr_file"; then :; else fail 'sort failed on standard input'; fi
printf 'charlie\ndelta\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'sort produced incorrect standard-input output'
[ ! -s "$stderr_file" ] || fail 'sort stdin case wrote standard error'

printf '%s\n' 'PASS: sort lexical, reverse, numeric, unique, multiple operands and stdin'
