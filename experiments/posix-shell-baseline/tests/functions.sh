#!/bin/sh

combine()
{
    printf '%s:%s' "$1" "$2"
}

result=$(combine alpha 'two words') || exit 1
[ "$result" = "alpha:two words" ] || exit 1

return_status()
{
    return 7
}

return_status
status=$?

[ "$status" -eq 7 ] || exit 1
