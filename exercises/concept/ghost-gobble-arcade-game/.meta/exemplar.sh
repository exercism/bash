#!/usr/bin/env bash

eat_ghost() {
    local power_pellet_active=$1 touching_ghost=$2
    [[ $power_pellet_active == true && $touching_ghost == true ]]
}

scored() {
    local touching_power_pellet=$1 touching_dot=$2
    [[ $touching_power_pellet == true || $touching_dot == true ]]
}

lost() {
    local power_pellet_active=$1 touching_ghost=$2
    [[ $touching_ghost == true ]] &&
        ! eat_ghost "$power_pellet_active" "$touching_ghost"
}

won() {
    local all_dots_eaten=$1 power_pellet_active=$2 touching_ghost=$3
    [[ $all_dots_eaten == true ]] &&
        ! lost "$power_pellet_active" "$touching_ghost"
}

points() {
    local total=0 event
    for event in "$@"; do
        case $event in
            dot)    (( total += 10 )) ;;
            pellet) (( total += 50 )) ;;
            ghost)  (( total += 200 )) ;;
        esac
    done
    echo "$total"
}

scoreboard() {
    local total
    total=$(points "$@")
    echo "Score: $total"
}

"$@"
