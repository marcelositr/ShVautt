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

printf 'alpha\nalpha\nbeta\nalpha\ngamma\ngamma\n' > "$input"

: > "$stdout_file"
: > "$stderr_file"
if uniq "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'uniq default operation failed'; fi
printf 'alpha\nbeta\nalpha\ngamma\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'uniq removed non-adjacent duplicates or retained adjacent duplicates'
[ ! -s "$stderr_file" ] || fail 'uniq default case wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if uniq -d "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'uniq -d failed'; fi
printf 'alpha\ngamma\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'uniq -d produced incorrect duplicate lines'
[ ! -s "$stderr_file" ] || fail 'uniq -d wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if uniq -u "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'uniq -u failed'; fi
printf 'beta\nalpha\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'uniq -u produced incorrect non-duplicate lines'
[ ! -s "$stderr_file" ] || fail 'uniq -u wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if uniq -c "$input" >"$stdout_file" 2>"$stderr_file"; then :; else fail 'uniq -c failed'; fi
[ ! -s "$stderr_file" ] || fail 'uniq -c wrote standard error'
count=0
while IFS=' \t' read -r occurrences value; do
    case $count in
        0) [ "$occurrences" = 2 ] && [ "$value" = alpha ] || fail 'uniq -c first count/value incorrect' ;;
        1) [ "$occurrences" = 1 ] && [ "$value" = beta ] || fail 'uniq -c second count/value incorrect' ;;
        2) [ "$occurrences" = 1 ] && [ "$value" = alpha ] || fail 'uniq -c third count/value incorrect' ;;
        3) [ "$occurrences" = 2 ] && [ "$value" = gamma ] || fail 'uniq -c fourth count/value incorrect' ;;
        *) fail 'uniq -c emitted too many lines' ;;
    esac
    count=$((count + 1))
done < "$stdout_file"
[ "$count" -eq 4 ] || fail 'uniq -c emitted an incorrect number of groups'

: > "$stdout_file"
: > "$stderr_file"
if printf 'one\none\ntwo\n' | uniq >"$stdout_file" 2>"$stderr_file"; then :; else fail 'uniq failed on standard input'; fi
printf 'one\ntwo\n' > "$expected"
cmp -s "$expected" "$stdout_file" || fail 'uniq produced incorrect standard-input output'
[ ! -s "$stderr_file" ] || fail 'uniq stdin case wrote standard error'

printf '%s\n' 'PASS: uniq adjacent duplicates, -c, -d, -u and stdin'
