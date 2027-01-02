#!/usr/bin/env bash

# This script is meant to be loaded with `source`, not run directly.

total_points() {
    # "$@" are the scores. Print their total.
    :
}

split_card() {
    # "$1" is a score card, like "Ada Lovelace:42".
    # Assign to the caller's variables: name and score.
    :
}

cheer() {
    # Print the cheer for the current team.
    :
}

cheer_for() {
    # "$1" is the name of a team. Use cheer to cheer for it.
    :
}

crown() {
    # "$1" is the name of the winner. Assign it to the global variable: winner.
    :
}

set_rounds() {
    # "$1" is the number of rounds. Assign it to the global, read-only variable: rounds.
    :
}

practice() {
    # "$@" is the command to run. Forget any changes it makes to variables.
    :
}
