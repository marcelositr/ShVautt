#!/bin/sh

result=$(printf '%s\n' 'portable shell' | tr '[:lower:]' '[:upper:]') || exit 1
[ "$result" = "PORTABLE SHELL" ] || exit 1

result=$(printf '%s\n' alpha beta | wc -l) || exit 1
[ "$result" -eq 2 ] || exit 1

false | true
[ "$?" -eq 0 ] || exit 1
