#!/usr/bin/env bash

task=$1
shift

case $task in
    new-day)
        echo "Log for $2" > "$1"
        ;;

    record)
        echo "$2" >> "$1"
        ;;

    broadcast)
        tr '[:lower:]' '[:upper:]' < "$1" > "$2"
        ;;

    collect)
        report=$1
        faults=$2
        shift 2
        cat "$@" > "$report" 2>> "$faults"
        ;;

    inspect)
        transcript=$1
        shift
        "$@" > "$transcript" 2>&1
        ;;

    quiet)
        "$@" 2> /dev/null
        ;;

    alarm)
        echo "ALARM: $1" >&2
        ;;
esac
