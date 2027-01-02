#!/usr/bin/env bash

# The variables assigned here are used outside these functions.
# shellcheck disable=SC2034

# This script is meant to be loaded with `source`, not run directly.

total_points() {
    local total=0 point

    for point in "$@"; do
        ((total += point))
    done
    echo "$total"
}

# Assigns to the caller's variables: name and score.
split_card() {
    IFS=: read -r name score <<< "$1"
}

cheer() {
    echo "Go, $team!"
}

cheer_for() {
    local team=$1
    cheer
}

crown() {
    declare -g winner=$1
}

set_rounds() {
    declare -gr rounds=$1
}

practice() {
    ("$@")
}
