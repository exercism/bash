#!/usr/bin/env bash

# This script helps you keep track of the birds that visit your garden.
#
# The first argument names the task to perform.
# The remaining arguments are the data for that task.
#
# The `case` command below runs the code for the requested task.
# The `shift` command removes the first argument, so that "$@" holds the
# arguments that are left, and "$1" is the first of them.
#
# Add your code below each task comment.
# Keep the other lines as they are.

task=$1
shift

case $task in
    total)
        # Task 1: print the total number of birds.
        # "$@" holds the daily counts.

        ;;

    quiet-day)
        # Task 2: print the number of the first day without any birds.
        # "$@" holds the daily counts.

        ;;

    chart)
        # Task 3: print one bar of the chart.
        # "$1" is the number of birds.

        ;;

    goal)
        # Task 4: print the number of days needed to reach the goal.
        # "$1" is the goal, and "$2" is the number of birds on the first day.

        ;;

    log)
        # Task 5: print a summary of a log file.
        # "$1" is the name of the file.

        ;;
esac
