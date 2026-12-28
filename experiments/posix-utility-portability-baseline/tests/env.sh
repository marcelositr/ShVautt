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

export SHVAUTT_INHERITED=keep

: > "$stdout_file"
: > "$stderr_file"
if env SHVAUTT_BATCH5=visible >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'env failed while displaying the environment'
fi
found_assignment=0
found_inherited=0
while IFS= read -r line; do
    case $line in
        SHVAUTT_BATCH5=visible) found_assignment=1 ;;
        SHVAUTT_INHERITED=keep) found_inherited=1 ;;
    esac
done < "$stdout_file"
[ "$found_assignment" -eq 1 ] || fail 'env did not display the supplied assignment'
[ "$found_inherited" -eq 1 ] || fail 'env did not preserve an unrelated inherited variable'
[ ! -s "$stderr_file" ] || fail 'env wrote standard error while displaying the environment'

: > "$stdout_file"
: > "$stderr_file"
if env -i SHVAUTT_ONLY=present >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'env -i failed without a utility operand'
fi
printf '%s\n' 'SHVAUTT_ONLY=present' > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'env -i did not print exactly the explicit assignment'
[ ! -s "$stderr_file" ] || fail 'env -i wrote unexpected standard error'

: > "$stdout_file"
: > "$stderr_file"
if env -i PATH="$PATH" SHVAUTT_ONLY=present sh -c 'printf "%s|%s|%s\n" "$PATH" "$SHVAUTT_ONLY" "${SHVAUTT_INHERITED+x}"' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'env -i failed to pass the explicit environment to the utility'
fi
printf '%s|present|\n' "$PATH" > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'env -i did not isolate inherited variables and preserve explicit assignments'
[ ! -s "$stderr_file" ] || fail 'env -i utility invocation wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if env SHVAUTT_BATCH5=changed sh -c 'printf "%s|%s\n" "$SHVAUTT_BATCH5" "$1"' sh argument >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'env failed to execute a utility with arguments'
fi
printf '%s\n' 'changed|argument' > "$expected_file"
cmp -s "$expected_file" "$stdout_file" || fail 'env did not pass the modified environment and utility argument'
[ ! -s "$stderr_file" ] || fail 'env utility invocation wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if env sh -c 'exit 37' >"$stdout_file" 2>"$stderr_file"; then
    fail 'env returned success instead of the utility exit status'
else
    status=$?
fi
[ "$status" -eq 37 ] || fail 'env did not propagate the utility exit status'
[ ! -s "$stdout_file" ] || fail 'non-output utility unexpectedly wrote standard output'
[ ! -s "$stderr_file" ] || fail 'non-output utility unexpectedly wrote standard error'

: > "$stdout_file"
: > "$stderr_file"
if env shvautt-command-that-does-not-exist >"$stdout_file" 2>"$stderr_file"; then
    fail 'env unexpectedly executed a nonexistent utility'
else
    status=$?
fi
[ "$status" -eq 127 ] || fail 'env did not return status 127 for a missing utility'
[ ! -s "$stdout_file" ] || fail 'env wrote standard output for a missing utility'
[ -s "$stderr_file" ] || fail 'env did not diagnose a missing utility'

printf '%s\n' 'PASS: env display, inherited and isolated assignments, utility arguments, status propagation and missing utility'
