#!/bin/sh

tmpdir=$1

[ -n "$tmpdir" ] || exit 1

(
    printf '%s\n' 'standard output'
) > "$tmpdir/stdout" 2> "$tmpdir/stdout-stderr" || exit 1

(
    printf '%s\n' 'standard error' >&2
) > "$tmpdir/stderr-stdout" 2> "$tmpdir/stderr" || exit 1

[ "$(cat "$tmpdir/stdout")" = "standard output" ] || exit 1
[ ! -s "$tmpdir/stdout-stderr" ] || exit 1

[ "$(cat "$tmpdir/stderr")" = "standard error" ] || exit 1
[ ! -s "$tmpdir/stderr-stdout" ] || exit 1

result=$(cat < "$tmpdir/stdout") || exit 1
[ "$result" = "standard output" ] || exit 1
