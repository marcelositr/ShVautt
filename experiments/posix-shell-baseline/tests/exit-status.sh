#!/bin/sh

true
status=$?
[ "$status" -eq 0 ] || exit 1

false
status=$?
[ "$status" -eq 1 ] || exit 1

sh -c 'exit 7'
status=$?
[ "$status" -eq 7 ] || exit 1
