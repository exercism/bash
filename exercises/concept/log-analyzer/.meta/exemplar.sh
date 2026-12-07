#!/usr/bin/env bash

task=$1
shift

case $task in
    error-sources)
        grep ' ERROR ' "$1" | cut -d ' ' -f 4 | sort -u
        ;;

    common-level)
        cut -d ' ' -f 3 "$1" \
        | sort \
        | uniq -c \
        | sort -rn \
        | head -n 1 \
        | tr -s ' ' \
        | cut -d ' ' -f 3
        ;;

    recent-errors)
        grep ' ERROR ' "$1" | tail -n "$2" | cut -d ' ' -f 4-
        ;;

    alert)
        grep -q ' CRITICAL ' "$1" && echo 'page the on-call engineer'
        exit 0
        ;;

    check)
        grep -q -E ' (ERROR|CRITICAL) ' "$1" || exit 0
        echo 'problems found'
        exit 1
        ;;
esac
