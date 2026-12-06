#!/usr/bin/env bash

readonly CARS_PER_SPEED_STEP=221

task=$1
shift

case $task in
    success-rate)
        speed=$1
        if (( speed <= 4 )); then
            echo 100
        elif (( speed <= 8 )); then
            echo 90
        elif (( speed == 9 )); then
            echo 80
        else
            echo 77
        fi
        ;;

    production)
        speed=$1
        echo $(( speed * CARS_PER_SPEED_STEP ))
        ;;

    working)
        speed=$1
        rate=$2
        echo $(( speed * CARS_PER_SPEED_STEP * rate / 100 ))
        ;;

    per-minute)
        speed=$1
        rate=$2
        echo $(( speed * CARS_PER_SPEED_STEP * rate / 100 / 60 ))
        ;;

    shipping)
        cars=$1
        capacity=$2
        echo "$(( cars / capacity )) $(( cars % capacity ))"
        ;;

    expanded)
        speed=$1
        expansions=$2
        echo $(( speed * CARS_PER_SPEED_STEP * 2 ** expansions ))
        ;;
esac
