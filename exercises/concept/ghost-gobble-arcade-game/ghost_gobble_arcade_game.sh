#!/usr/bin/env bash

# This script holds the rules of an arcade game.
#
# Write one function for each task in the instructions.
#
# The code at the bottom of this script checks that the requested function
# exists and runs it with the remaining arguments, so
#     bash ghost_gobble_arcade_game.sh eat_ghost true false
# calls your `eat_ghost` function with the arguments "true" and "false".
#
# Write your functions above that code, and keep it at the end of the script.

# Task 1: Implement the "eat_ghost" function.
# Succeed if Pac-Man can eat the ghost; print nothing.

# Task 2: Implement the "scored" function.
# Succeed if Pac-Man scores; print nothing.

# Task 3: Implement the "lost" function.
# Succeed if Pac-Man loses; print nothing.

# Task 4: Implement the "won" function.
# Succeed if Pac-Man wins; print nothing.

# Task 5: Implement the "points" function.
# Print the total number of points.

# Task 6: Implement the "scoreboard" function.
# Print "Score: " followed by the total number of points.


# Do not change anything below this line.
if declare -F "$1" > /dev/null; then
    "$@"
else
    echo "Function '$1' is not implemented" >&2
    exit 2
fi
