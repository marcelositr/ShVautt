#!/bin/sh

tmpdir=$1

[ -n "$tmpdir" ] || exit 1

trap 'printf "%s\n" "exit trap" > "$tmpdir/trap-exit"' 0
trap 'printf "%s\n" "signal trap" > "$tmpdir/trap-term"' TERM

kill -TERM "$$"

[ -f "$tmpdir/trap-term" ] || exit 1
exit 0
