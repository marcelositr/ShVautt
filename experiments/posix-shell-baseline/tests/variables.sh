#!/bin/sh

unset SHVAUTT_UNSET
empty=

[ "${SHVAUTT_UNSET-fallback}" = "fallback" ] || exit 1
[ "${empty-fallback}" = "" ] || exit 1
[ "${SHVAUTT_UNSET+x}" = "" ] || exit 1
