#!/bin/sh

workdir=$1

if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
expected_file=$workdir/expected

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

check_output()
{
    expected=$1
    printf '%s\n' "$expected" > "$expected_file"
    cmp -s "$expected_file" "$stdout_file" || fail 'dirname output did not match the expected line'
    [ ! -s "$stderr_file" ] || fail 'dirname wrote unexpected standard error'
}

: > "$stdout_file"
: > "$stderr_file"
if dirname 'plain-name' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for a name without directory components'
fi
check_output '.'

: > "$stdout_file"
: > "$stderr_file"
if dirname 'relative/path/file' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for a relative path'
fi
check_output 'relative/path'

: > "$stdout_file"
: > "$stderr_file"
if dirname '/usr/local/bin/tool' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for an absolute path'
fi
check_output '/usr/local/bin'

: > "$stdout_file"
: > "$stderr_file"
if dirname 'relative/path///' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for a path with trailing slashes'
fi
check_output 'relative'

: > "$stdout_file"
: > "$stderr_file"
if dirname 'directory name/file name' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for a path containing spaces'
fi
check_output 'directory name'

: > "$stdout_file"
: > "$stderr_file"
if dirname '/' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for the root path'
fi
check_output '/'

: > "$stdout_file"
: > "$stderr_file"
if dirname '' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for an empty string operand'
fi
check_output '.'

: > "$stdout_file"
: > "$stderr_file"
if dirname 'single///' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'dirname failed for a single component with trailing slashes'
fi
check_output '.'

printf '%s\n' 'PASS: dirname path components, relative/absolute paths, trailing slashes, empty string, root and spaces'
