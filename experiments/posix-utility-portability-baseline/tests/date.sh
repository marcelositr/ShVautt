#!/bin/sh

workdir=$1
if [ -z "$workdir" ] || [ ! -d "$workdir" ]; then
    printf '%s\n' 'ERROR: test working directory is missing' >&2
    exit 1
fi

stdout_file=$workdir/stdout
stderr_file=$workdir/stderr
expected_file=$workdir/expected
utc_file=$workdir/utc
explicit_utc_file=$workdir/explicit-utc

fail()
{
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

: > "$stdout_file"
: > "$stderr_file"
if date '+%Y|%m|%d|%H|%M|%S|fixed|%%' >"$stdout_file" 2>"$stderr_file"; then
    :
else
    fail 'date failed with POSIX format conversions'
fi
[ ! -s "$stderr_file" ] || fail 'date wrote standard error for a valid format'

exec 3< "$stdout_file"
IFS='|' read -r year month day hour minute second literal percent <&3 ||
    fail 'date output was not newline-terminated or could not be parsed'
if IFS= read -r extra <&3; then
    fail 'date output contained more than one line'
fi
exec 3<&-
case $year in
    ''|*[!0-9]*) fail 'date returned a non-numeric year' ;;
esac
[ "${#year}" -ge 4 ] || fail 'date year field was shorter than four digits'
case $month in
    0[1-9]|1[0-2]) ;;
    *) fail 'date returned a month outside 01..12' ;;
esac
case $day in
    0[1-9]|[12][0-9]|3[01]) ;;
    *) fail 'date returned a day outside 01..31' ;;
esac
case $hour in
    0[0-9]|1[0-9]|2[0-3]) ;;
    *) fail 'date returned an hour outside 00..23' ;;
esac
case $minute in
    [0-5][0-9]) ;;
    *) fail 'date returned a minute outside 00..59' ;;
esac
case $second in
    [0-5][0-9]) ;;
    *) fail 'date returned a second outside 00..59' ;;
esac
[ "$literal" = fixed ] || fail 'date did not preserve literal format text'
[ "$percent" = '%' ] || fail 'date did not convert %% to a literal percent sign'

TZ=XXX5
export TZ
: > "$utc_file"
: > "$stderr_file"
if date -u '+%Z' >"$utc_file" 2>"$stderr_file"; then
    :
else
    fail 'date -u failed'
fi
[ ! -s "$stderr_file" ] || fail 'date -u wrote standard error'

: > "$explicit_utc_file"
: > "$stderr_file"
if TZ=UTC0 date '+%Z' >"$explicit_utc_file" 2>"$stderr_file"; then
    :
else
    fail 'date failed with explicit TZ=UTC0'
fi
[ ! -s "$stderr_file" ] || fail 'date with TZ=UTC0 wrote standard error'
cmp -s "$utc_file" "$explicit_utc_file" || fail 'date -u did not match the explicit UTC0 timezone behavior'

printf '%s\n' 'PASS: date POSIX format fields, literal percent, newline, ranges and UTC mode'
