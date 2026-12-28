#!/bin/sh

workdir=$1

if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
target=$workdir/removable-file
second_target=$workdir/second-removable-file
missing=$workdir/nonexistent-file
forced_target=$workdir/forced-removal-file
tree=$workdir/removal-tree

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

if [ ! -d "$tree/child" ] || [ ! -f "$tree/child/file" ]; then
    printf '%s\n' 'ERROR: recursive-removal fixture was not prepared by the harness' >&2
    exit 1
fi

: > "$stdout_file"
: > "$stderr_file"
: > "$target"

if rm "$target" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'rm could not remove an existing file'
fi

[ ! -f "$target" ] || fail 'rm left the requested file in place'
[ ! -s "$stdout_file" ] || fail 'successful rm wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful rm wrote to standard error'

: > "$second_target"
: > "$target"
: > "$stdout_file"
: > "$stderr_file"

if rm "$second_target" "$target" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'rm failed for multiple file operands'
fi

[ ! -f "$second_target" ] || fail 'rm left the first multiple operand in place'
[ ! -f "$target" ] || fail 'rm left the second multiple operand in place'
[ ! -s "$stdout_file" ] || fail 'successful multiple-operand rm wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful multiple-operand rm wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"

if rm "$missing" >"$stdout_file" 2>"$stderr_file"; then
    fail 'rm unexpectedly succeeded for a nonexistent path without -f'
else
    status=$?
fi

[ "$status" -ne 0 ] || fail 'rm nonexistent-path failure returned status zero'
[ ! -s "$stdout_file" ] || fail 'failed rm wrote to standard output'
[ -s "$stderr_file" ] || fail 'failed rm produced no diagnostic on standard error'

: > "$stdout_file"
: > "$stderr_file"

if rm -f "$missing" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'rm -f failed for a nonexistent path'
fi

[ ! -s "$stdout_file" ] || fail 'successful rm -f wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful rm -f wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"

if rm -f >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'rm -f without operands returned failure'
fi

[ ! -s "$stdout_file" ] || fail 'rm -f without operands wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'rm -f without operands wrote to standard error'

: > "$forced_target"
: > "$stdout_file"
: > "$stderr_file"

if rm -f "$forced_target" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'rm -f could not remove an existing file'
fi

[ ! -f "$forced_target" ] || fail 'rm -f left the requested file in place'
[ ! -s "$stdout_file" ] || fail 'successful rm -f wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful rm -f wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"

if rm -r "$tree" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'rm -r could not remove the directory hierarchy'
fi

[ ! -d "$tree" ] || fail 'rm -r left the directory hierarchy in place'
[ ! -s "$stdout_file" ] || fail 'successful rm -r wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful rm -r wrote to standard error'

printf '%s\n' 'PASS: rm file removal, multiple operands, missing path, -f and recursive behavior'
