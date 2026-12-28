#!/bin/sh

workdir=$1

if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
tree=$workdir/find-tree
other=$workdir/find-other

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

if [ ! -d "$tree/sub dir" ] ||
   [ ! -f "$tree/root.txt" ] ||
   [ ! -f "$tree/sub dir/child file.txt" ] ||
   [ ! -f "$tree/sub dir/other.dat" ] ||
   [ ! -f "$other/second.txt" ]; then
    printf '%s\n' 'ERROR: find fixtures were not prepared by the harness' >&2
    exit 1
fi

: > "$stdout_file"
: > "$stderr_file"

if find "$tree" -name '*.txt' -print >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'find -name failed for an existing directory tree'
fi

found_root=0
found_child=0
line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
    case $line in
        "$tree/root.txt") found_root=1 ;;
        "$tree/sub dir/child file.txt") found_child=1 ;;
        *) fail 'find -name returned an unexpected path' ;;
    esac
done < "$stdout_file"

[ "$line_count" -eq 2 ] || fail 'find -name returned an unexpected number of paths'
[ "$found_root" -eq 1 ] || fail 'find -name omitted the root-level text file'
[ "$found_child" -eq 1 ] || fail 'find -name omitted the nested text file'
[ ! -s "$stderr_file" ] || fail 'successful find -name wrote standard error'

: > "$stdout_file"
: > "$stderr_file"

if find "$tree" -type f -print >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'find -type f failed for an existing directory tree'
fi

found_root=0
found_child=0
found_data=0
line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
    case $line in
        "$tree/root.txt") found_root=1 ;;
        "$tree/sub dir/child file.txt") found_child=1 ;;
        "$tree/sub dir/other.dat") found_data=1 ;;
        *) fail 'find -type f returned an unexpected path' ;;
    esac
done < "$stdout_file"

[ "$line_count" -eq 3 ] || fail 'find -type f returned an unexpected number of paths'
[ "$found_root" -eq 1 ] || fail 'find -type f omitted the root-level file'
[ "$found_child" -eq 1 ] || fail 'find -type f omitted the nested file'
[ "$found_data" -eq 1 ] || fail 'find -type f omitted the data file'
[ ! -s "$stderr_file" ] || fail 'successful find -type f wrote standard error'

: > "$stdout_file"
: > "$stderr_file"

if find "$tree" -type d -print >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'find -type d failed for an existing directory tree'
fi

found_root=0
found_child_dir=0
line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
    case $line in
        "$tree") found_root=1 ;;
        "$tree/sub dir") found_child_dir=1 ;;
        *) fail 'find -type d returned an unexpected path' ;;
    esac
done < "$stdout_file"

[ "$line_count" -eq 2 ] || fail 'find -type d returned an unexpected number of paths'
[ "$found_root" -eq 1 ] || fail 'find -type d omitted the starting directory'
[ "$found_child_dir" -eq 1 ] || fail 'find -type d omitted the nested directory'
[ ! -s "$stderr_file" ] || fail 'successful find -type d wrote standard error'

: > "$stdout_file"
: > "$stderr_file"

if find "$tree" -type f -name '*.txt' -print >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'find combined -type and -name predicates failed'
fi

line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
    case $line in
        "$tree/root.txt"|"$tree/sub dir/child file.txt") ;;
        *) fail 'combined find predicates returned an unexpected path' ;;
    esac
done < "$stdout_file"

[ "$line_count" -eq 2 ] || fail 'combined find predicates returned an unexpected number of paths'
[ ! -s "$stderr_file" ] || fail 'successful combined find predicates wrote standard error'

: > "$stdout_file"
: > "$stderr_file"

if find "$tree" >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'find without an expression failed'
fi

found_root=0
found_tree=0
line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
    case $line in
        "$tree") found_tree=1 ;;
        "$tree/root.txt") found_root=1 ;;
        "$tree/sub dir"|"$tree/sub dir/child file.txt"|"$tree/sub dir/other.dat") ;;
        *) fail 'find default print returned an unexpected path' ;;
    esac
done < "$stdout_file"

[ "$line_count" -eq 5 ] || fail 'find without an expression returned an unexpected number of paths'
[ "$found_tree" -eq 1 ] || fail 'find default print omitted the starting directory'
[ "$found_root" -eq 1 ] || fail 'find default print omitted a file'
[ ! -s "$stderr_file" ] || fail 'successful find default print wrote standard error'

: > "$stdout_file"
: > "$stderr_file"

if find "$tree" "$other" -name '*.txt' -print >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'find failed for multiple starting path operands'
fi

found_root=0
found_child=0
found_other=0
line_count=0
while IFS= read -r line; do
    line_count=$((line_count + 1))
    case $line in
        "$tree/root.txt") found_root=1 ;;
        "$tree/sub dir/child file.txt") found_child=1 ;;
        "$other/second.txt") found_other=1 ;;
        *) fail 'find with multiple starting paths returned an unexpected path' ;;
    esac
done < "$stdout_file"

[ "$line_count" -eq 3 ] || fail 'find with multiple starting paths returned an unexpected number of paths'
[ "$found_root" -eq 1 ] || fail 'find with multiple starting paths omitted the first tree'
[ "$found_child" -eq 1 ] || fail 'find with multiple starting paths omitted a nested path'
[ "$found_other" -eq 1 ] || fail 'find with multiple starting paths omitted the second tree'
[ ! -s "$stderr_file" ] || fail 'successful find with multiple starting paths wrote standard error'

: > "$stdout_file"
: > "$stderr_file"

if find "$workdir/nonexistent-root" -print >"$stdout_file" 2>"$stderr_file"; then
    fail 'find unexpectedly succeeded for a nonexistent starting path'
else
    status=$?
fi

[ "$status" -ne 0 ] || fail 'find nonexistent-path failure returned status zero'
[ ! -s "$stdout_file" ] || fail 'find nonexistent-path failure wrote standard output'
[ -s "$stderr_file" ] || fail 'find nonexistent-path failure produced no diagnostic'

printf '%s\n' 'PASS: find name/type predicates, traversal, default/explicit print, multiple roots, spaces and errors'
