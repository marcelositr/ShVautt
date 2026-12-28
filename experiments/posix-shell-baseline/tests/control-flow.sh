#!/bin/sh

value=portable

if [ "$value" = "portable" ]; then
    result=yes
else
    result=no
fi

[ "$result" = "yes" ] || exit 1

case "$value" in
    portable) result=yes ;;
    *) result=no ;;
esac

[ "$result" = "yes" ] || exit 1

count=0
for item in one two three; do
    count=$((count + 1))
done

[ "$count" -eq 3 ] || exit 1

count=0
while [ "$count" -lt 3 ]; do
    count=$((count + 1))
done

[ "$count" -eq 3 ] || exit 1
