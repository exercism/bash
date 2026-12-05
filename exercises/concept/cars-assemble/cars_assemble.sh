#!/usr/bin/env bash

# This script helps you analyze the production of a car assembly line.
#
# The first argument names the task to perform.
# The remaining arguments are the data for that task.
#
# The `case` command below runs the code for the requested task.
# The `shift` command removes the first argument, so that "$1" is the first
# of the arguments that are left.
#
# Add your code below each task comment.
# Keep the other lines as they are.

task=$1
shift

case $task in
    success-rate)
        # Task 1: print the success rate, as a percentage.
        # "$1" is the speed of the line.

        ;;

    production)
        # Task 2: print the number of cars produced per hour.
        # "$1" is the speed of the line.

        ;;

    working)
        # Task 3: print the number of cars without faults produced per hour.
        # "$1" is the speed of the line, and "$2" is the success rate.

        ;;

    per-minute)
        # Task 4: print the number of cars without faults produced per minute.
        # "$1" is the speed of the line, and "$2" is the success rate.

        ;;

    shipping)
        # Task 5: print the number of full trains and of cars left over.
        # "$1" is the number of cars, and "$2" is the capacity of one train.

        ;;

    expanded)
        # Task 6: print the number of cars produced per hour by the whole factory.
        # "$1" is the speed of the lines, and "$2" is the number of expansions.

        ;;
esac
