#!/bin/sh

case $0 in
    */*) TEST_DIR=${0%/*} ;;
    *) TEST_DIR=. ;;
esac

LC_ALL=C
TZ=UTC0
export LC_ALL TZ

test_shell=${TEST_SHELL:-/bin/sh}
test_shell_option=${TEST_SHELL_OPTION:-}

if ! command -v "$test_shell" >/dev/null 2>&1; then
    printf 'ERROR: test shell not found: %s\n' "$test_shell" >&2
    exit 1
fi

if [ -n "$test_shell_option" ]; then
    set -- "$test_shell" "$test_shell_option"
else
    set -- "$test_shell"
fi

test_shell_label=$test_shell
if [ -n "$test_shell_option" ]; then
    test_shell_label="$test_shell_label $test_shell_option"
fi

for required_tool in mkdir rm cmp ln; do
    if ! command -v "$required_tool" >/dev/null 2>&1; then
        printf 'ERROR: harness prerequisite not found: %s\n' "$required_tool" >&2
        exit 1
    fi
done

base=${TMPDIR:-/tmp}
tmpdir=$base/shvautt-posix-utility-$$

umask 077
if ! mkdir "$tmpdir"; then
    printf 'ERROR: cannot create temporary directory: %s\n' "$tmpdir" >&2
    exit 1
fi

cleanup()
{
    cleanup_status=$?
    trap - 0

    if ! rm -rf "$tmpdir"; then
        printf 'ERROR: could not remove temporary directory: %s\n' "$tmpdir" >&2
        cleanup_status=1
    elif [ -d "$tmpdir" ]; then
        printf 'ERROR: temporary directory remains after cleanup: %s\n' "$tmpdir" >&2
        cleanup_status=1
    fi

    exit "$cleanup_status"
}

trap cleanup 0
trap 'exit 1' 1 2 3 15

runtime_passed=0
runtime_failed=0
syntax_passed=0
syntax_failed=0
tests_found=0
tests_expected=21

printf 'Test shell: %s\n' "$test_shell_label"

for test_name in basename.sh cat.sh cmp.sh cut.sh date.sh dirname.sh env.sh find.sh grep.sh head.sh mkdir.sh printf.sh pwd.sh rm.sh sed.sh sort.sh tail.sh test.sh tr.sh uniq.sh wc.sh; do
    test_file=$TEST_DIR/$test_name
    workdir=$tmpdir/${test_name%.sh}

    if [ ! -f "$test_file" ]; then
        printf 'FAIL  missing required test: %s\n' "$test_name"
        runtime_failed=$((runtime_failed + 1))
        continue
    fi

    tests_found=$((tests_found + 1))

    if ! mkdir "$workdir"; then
        printf 'FAIL  harness setup: %s\n' "$test_name"
        runtime_failed=$((runtime_failed + 1))
        continue
    fi

    if [ "$test_name" = rm.sh ]; then
        if ! mkdir -p "$workdir/removal-tree/child"; then
            printf 'FAIL  harness fixture setup for rm.sh\n'
            runtime_failed=$((runtime_failed + 1))
            continue
        fi
        if ! : > "$workdir/removal-tree/child/file"; then
            printf 'FAIL  harness fixture file setup for rm.sh\n'
            runtime_failed=$((runtime_failed + 1))
            continue
        fi
    fi

    if [ "$test_name" = find.sh ]; then
        if ! mkdir -p "$workdir/find-tree/sub dir" "$workdir/find-other"; then
            printf 'FAIL  harness fixture setup for find.sh\n'
            runtime_failed=$((runtime_failed + 1))
            continue
        fi
        if ! : > "$workdir/find-tree/root.txt" ||
           ! : > "$workdir/find-tree/sub dir/child file.txt" ||
           ! : > "$workdir/find-tree/sub dir/other.dat" ||
           ! : > "$workdir/find-other/second.txt"; then
            printf 'FAIL  harness fixture file setup for find.sh\n'
            runtime_failed=$((runtime_failed + 1))
            continue
        fi
    fi

    if "$@" -n "$test_file"; then
        printf 'PASS  %s syntax: %s\n' "$test_shell_label" "$test_name"
        syntax_passed=$((syntax_passed + 1))
    else
        printf 'FAIL  %s syntax: %s\n' "$test_shell_label" "$test_name"
        syntax_failed=$((syntax_failed + 1))
        continue
    fi

    if "$@" "$test_file" "$workdir"; then
        printf 'PASS  %s runtime: %s\n' "$test_shell_label" "$test_name"
        runtime_passed=$((runtime_passed + 1))
    else
        printf 'FAIL  %s runtime: %s\n' "$test_shell_label" "$test_name"
        runtime_failed=$((runtime_failed + 1))
    fi
done

for test_file in "$TEST_DIR"/*.sh; do
    [ -f "$test_file" ] || continue
    test_name=${test_file##*/}

    case $test_name in
        run.sh|basename.sh|cat.sh|cmp.sh|cut.sh|date.sh|dirname.sh|env.sh|find.sh|grep.sh|head.sh|mkdir.sh|printf.sh|pwd.sh|rm.sh|sed.sh|sort.sh|tail.sh|test.sh|tr.sh|uniq.sh|wc.sh)
            ;;
        *)
            printf 'FAIL  unexpected shell test: %s\n' "$test_name"
            runtime_failed=$((runtime_failed + 1))
            ;;
    esac
done

printf '\n'
printf 'Tests expected: %s\n' "$tests_expected"
printf 'Tests found:    %s\n' "$tests_found"
printf 'Runtime passed: %s\n' "$runtime_passed"
printf 'Runtime failed: %s\n' "$runtime_failed"
printf 'Syntax passed:  %s\n' "$syntax_passed"
printf 'Syntax failed:  %s\n' "$syntax_failed"

if [ "$tests_found" -ne "$tests_expected" ] ||
   [ "$runtime_passed" -ne "$tests_expected" ] ||
   [ "$runtime_failed" -ne 0 ] ||
   [ "$syntax_passed" -ne "$tests_expected" ] ||
   [ "$syntax_failed" -ne 0 ]; then
    exit 1
fi

exit 0
