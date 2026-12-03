#!/usr/bin/env bash

task=$1
shift

case $task in
    total)
        total=0
        for count in "$@"; do
            total=$(( total + count ))
        done
        echo "$total"
        ;;

    quiet-day)
        day=0
        quiet_day="none"
        for count in "$@"; do
            day=$(( day + 1 ))
            if (( count == 0 )); then
                quiet_day=$day
                break
            fi
        done
        echo "$quiet_day"
        ;;

    chart)
        count=$1
        bar=""
        for (( i = 0; i < count; i++ )); do
            bar="${bar}*"
        done
        echo "$bar"
        ;;

    goal)
        goal=$1
        birds=$2
        total=0
        days=0
        while (( total < goal )); do
            total=$(( total + birds ))
            birds=$(( birds + 1 ))
            days=$(( days + 1 ))
        done
        echo "$days"
        ;;

    log)
        logfile=$1
        total=0
        days=0
        while IFS= read -r line || [[ -n $line ]]; do
            if [[ $line == "rain" ]]; then
                continue
            fi
            total=$(( total + line ))
            days=$(( days + 1 ))
        done < "$logfile"
        echo "${total} birds in ${days} days"
        ;;
esac
