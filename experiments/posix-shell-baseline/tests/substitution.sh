#!/bin/sh

value=$(printf 'alpha\n\n') || exit 1
[ "$value" = "alpha" ] || exit 1

value=$(printf 'left\nright') || exit 1
expected='left
right'

[ "$value" = "$expected" ] || exit 1
