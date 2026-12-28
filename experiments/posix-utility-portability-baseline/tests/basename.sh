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
    cmp -s "$expected_file" "$stdout_file" || fail 'basename output did not match the expected line'
    [ ! -s "$stderr_file" ] || fail 'basename wrote unexpected standard error'
}

: > "$stdout_file"
: > "$stderr_file"
if basename 'plain-name' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed for a name without directory components'
fi
check_output 'plain-name'

: > "$stdout_file"
: > "$stderr_file"
if basename '/usr/local/bin/tool' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed for an absolute path'
fi
check_output 'tool'

: > "$stdout_file"
: > "$stderr_file"
if basename 'relative/path/' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed for a path with trailing slashes'
fi
check_output 'path'

: > "$stdout_file"
: > "$stderr_file"
if basename '/usr/local/archive.tar' '.tar' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed to remove a matching suffix'
fi
check_output 'archive'

: > "$stdout_file"
: > "$stderr_file"
if basename '/usr/local/archive.tar' '.zip' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed when the suffix did not match'
fi
check_output 'archive.tar'

: > "$stdout_file"
: > "$stderr_file"
if basename 'file' 'file' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed when suffix equaled the complete name'
fi
check_output 'file'

: > "$stdout_file"
: > "$stderr_file"
if basename '/' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed for the root path'
fi
check_output '/'

: > "$stdout_file"
: > "$stderr_file"
if basename 'directory/name with spaces' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'basename failed for a path containing spaces'
fi
check_output 'name with spaces'

printf '%s\n' 'PASS: basename path extraction, trailing slashes, suffix handling, root and spaces'
