#!/bin/sh

set -- 'two words' 'literal*' 'semi;colon' ''

[ "$#" -eq 4 ] || exit 1
[ "$1" = "two words" ] || exit 1
[ "$2" = "literal*" ] || exit 1
[ "$3" = "semi;colon" ] || exit 1
[ "$4" = "" ] || exit 1
