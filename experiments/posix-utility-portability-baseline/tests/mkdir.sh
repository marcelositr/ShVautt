#!/bin/sh

workdir=$1

if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
target=$workdir/created
existing_file=$workdir/existing-file
multiple_one=$workdir/multiple-one
multiple_two=$workdir/multiple-two
nested=$workdir/parent/child
missing_parent=$workdir/absent/child

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

: > "$stdout_file"
: > "$stderr_file"

if mkdir "$target" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'mkdir could not create a directory'
fi

[ -d "$target" ] || fail 'mkdir did not create the requested directory'
[ ! -s "$stdout_file" ] || fail 'successful mkdir wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful mkdir wrote to standard error'

if mkdir "$target" >"$stdout_file" 2>"$stderr_file"; then
    fail 'mkdir unexpectedly succeeded for an existing directory'
else
    status=$?
fi

[ "$status" -ne 0 ] || fail 'mkdir existing-directory failure returned status zero'
[ ! -s "$stdout_file" ] || fail 'failed mkdir wrote to standard output'
[ -s "$stderr_file" ] || fail 'failed mkdir produced no diagnostic on standard error'

: > "$existing_file"
: > "$stdout_file"
: > "$stderr_file"

if mkdir "$existing_file" >"$stdout_file" 2>"$stderr_file"; then
    fail 'mkdir unexpectedly succeeded when the destination was an existing file'
else
    status=$?
fi

[ "$status" -ne 0 ] || fail 'mkdir existing-file failure returned status zero'
[ -f "$existing_file" ] || fail 'mkdir changed the existing file'
[ ! -s "$stdout_file" ] || fail 'failed mkdir for existing file wrote to standard output'
[ -s "$stderr_file" ] || fail 'failed mkdir for existing file produced no diagnostic'

: > "$stdout_file"
: > "$stderr_file"

if mkdir "$multiple_one" "$multiple_two" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'mkdir failed for multiple directory operands'
fi

[ -d "$multiple_one" ] || fail 'mkdir did not create the first operand'
[ -d "$multiple_two" ] || fail 'mkdir did not create the second operand'
[ ! -s "$stdout_file" ] || fail 'successful multiple-operand mkdir wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful multiple-operand mkdir wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"

if mkdir -p "$target" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'mkdir -p failed for an existing directory'
fi

[ -d "$target" ] || fail 'mkdir -p failed to preserve the existing directory'
[ ! -s "$stdout_file" ] || fail 'successful mkdir -p wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful mkdir -p wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"

if mkdir -p "$nested" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'mkdir -p could not create a missing parent hierarchy'
fi

[ -d "$workdir/parent" ] || fail 'mkdir -p did not create the parent directory'
[ -d "$nested" ] || fail 'mkdir -p did not create the child directory'
[ ! -s "$stdout_file" ] || fail 'successful nested mkdir -p wrote to standard output'
[ ! -s "$stderr_file" ] || fail 'successful nested mkdir -p wrote to standard error'

: > "$stdout_file"
: > "$stderr_file"

if mkdir "$missing_parent" >"$stdout_file" 2>"$stderr_file"; then
    fail 'mkdir unexpectedly succeeded when its parent was absent'
else
    status=$?
fi

[ "$status" -ne 0 ] || fail 'mkdir missing-parent failure returned status zero'
[ ! -d "$workdir/absent" ] || fail 'failed mkdir created an unexpected parent directory'
[ ! -s "$stdout_file" ] || fail 'failed mkdir with missing parent wrote to standard output'
[ -s "$stderr_file" ] || fail 'failed mkdir with missing parent produced no diagnostic'

printf '%s\n' 'PASS: mkdir creation, existing directory/file, multiple operands, -p and failure behavior'
