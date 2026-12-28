#!/bin/sh

TEST_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd) || exit 1
passed=0
failed=0
syntax_passed=0
syntax_failed=0
static_passed=0
static_failed=0

missing=0

for required_tool in dash posh bash checkbashisms; do
    if ! command -v "$required_tool" >/dev/null 2>&1; then
        printf 'ERROR: required tool not found: %s\n' "$required_tool" >&2
        missing=1
    fi
done

if [ "$missing" -ne 0 ]; then
    printf '%s\n' 'ERROR: portability suite prerequisites are incomplete' >&2
    exit 1
fi

base=${TMPDIR:-/tmp}
tmpdir=$base/shvautt-posix-shell-$$

umask 077
if ! mkdir "$tmpdir"; then
    printf '%s\n' "ERROR: cannot create temporary directory: $tmpdir" >&2
    exit 1
fi

cleanup()
{
    rm -rf "$tmpdir"
}

trap cleanup 0
trap 'exit 1' 1 2 3 15

run_one()
{
    shell_label=$1
    test_file=$2
    shift 2

    test_name=${test_file##*/}

    if ! "$@" -n "$test_file" >/dev/null 2>&1; then
        printf 'FAIL  %-12s syntax: %s\n' "$shell_label" "$test_name"
        syntax_failed=$((syntax_failed + 1))
        return
    fi

    printf 'PASS  %-12s syntax: %s\n' "$shell_label" "$test_name"
    syntax_passed=$((syntax_passed + 1))

    rm -f "$tmpdir/trap-exit" "$tmpdir/trap-term"

    if "$@" "$test_file" "$tmpdir"; then
        if [ "$test_name" = "traps.sh" ]; then
            if [ ! -f "$tmpdir/trap-exit" ] ||
                [ ! -f "$tmpdir/trap-term" ] ||
                [ "$(cat "$tmpdir/trap-exit")" != "exit trap" ] ||
                [ "$(cat "$tmpdir/trap-term")" != "signal trap" ]; then
                printf 'FAIL  %-12s runtime: %s (trap evidence missing)\n' "$shell_label" "$test_name"
                failed=$((failed + 1))
                return
            fi
        fi

        printf 'PASS  %-12s runtime: %s\n' "$shell_label" "$test_name"
        passed=$((passed + 1))
    else
        printf 'FAIL  %-12s runtime: %s\n' "$shell_label" "$test_name"
        failed=$((failed + 1))
    fi
}

run_suite()
{
    shell_label=$1
    shift

    for test_file in "$TEST_DIR"/*.sh; do
        [ "${test_file##*/}" = "run.sh" ] && continue
        run_one "$shell_label" "$test_file" "$@"
    done
}

run_suite Dash dash
run_suite POSH posh
run_suite 'Bash POSIX' bash --posix

for test_file in "$TEST_DIR"/*.sh; do
    if checkbashisms "$test_file" > "$tmpdir/checkbashisms.out" 2>&1; then
        printf 'PASS  checkbashisms: %s\n' "${test_file##*/}"
        static_passed=$((static_passed + 1))
    else
        printf 'FAIL  checkbashisms: %s\n' "${test_file##*/}"
        cat "$tmpdir/checkbashisms.out"
        static_failed=$((static_failed + 1))
    fi
done

printf '\n'
printf 'Runtime passed: %s\n' "$passed"
printf 'Runtime failed: %s\n' "$failed"
printf 'Syntax passed:  %s\n' "$syntax_passed"
printf 'Syntax failed:  %s\n' "$syntax_failed"
printf 'Static passed:  %s\n' "$static_passed"
printf 'Static failed:  %s\n' "$static_failed"

if [ "$failed" -ne 0 ] || [ "$syntax_failed" -ne 0 ] || [ "$static_failed" -ne 0 ]; then
    exit 1
fi

if [ "$passed" -eq 0 ] || [ "$syntax_passed" -eq 0 ] || [ "$static_passed" -eq 0 ]; then
    printf '%s\n' 'ERROR: no complete runtime, syntax or static test results were produced' >&2
    exit 1
fi

exit 0
