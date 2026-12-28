#!/bin/sh

set -- alpha 'two words' '*'

[ "$#" -eq 3 ] || exit 1

result=$(printf '<%s>' "$@") || exit 1
[ "$result" = '<alpha><two words><*>' ] || exit 1
