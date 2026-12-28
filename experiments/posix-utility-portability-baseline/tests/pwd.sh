#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
expected_file=$workdir/expected
real_dir=$workdir/physical
link_dir=$workdir/logical-link

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

if ! mkdir "$real_dir"; then
    fail 'could not create the physical directory fixture'
fi
if ! ln -s "$real_dir" "$link_dir"; then
    fail 'symbolic links are unavailable; pwd logical/physical case is inconclusive'
fi

if ! cd "$link_dir"; then
    fail 'could not enter the symbolic-link directory'
fi

: > "$stdout_file"
: > "$stderr_file"
if pwd -L >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'shell pwd -L failed'
fi
printf '%s\n' "$link_dir" > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'shell pwd -L did not preserve the logical path'
[ ! -s "$stderr_file" ] || fail 'shell pwd -L wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if pwd >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'shell pwd default mode failed'
fi
printf '%s\n' "$link_dir" > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'shell pwd default mode did not behave as -L'
[ ! -s "$stderr_file" ] || fail 'shell pwd default mode wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if env pwd -L >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'external pwd -L through env failed'
fi
printf '%s\n' "$link_dir" > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'external pwd -L did not preserve the logical path'
[ ! -s "$stderr_file" ] || fail 'external pwd -L wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if pwd -P >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'shell pwd -P failed'
fi
printf '%s\n' "$real_dir" > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'shell pwd -P did not resolve the physical path'
[ ! -s "$stderr_file" ] || fail 'shell pwd -P wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if env pwd -P >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'external pwd -P through env failed'
fi
printf '%s\n' "$real_dir" > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'external pwd -P did not resolve the physical path'
[ ! -s "$stderr_file" ] || fail 'external pwd -P wrote standard error'

printf '%s\n' 'PASS: pwd shell builtin and external utility logical/physical paths through a symbolic link'
