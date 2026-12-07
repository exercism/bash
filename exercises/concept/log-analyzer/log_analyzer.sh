#!/usr/bin/env bash

# This script helps you investigate the log file of a web service.
#
# The first argument names the task to perform.
# The remaining arguments are the data for that task.
# The first of those is always the name of the log file.
#
# Each line of the log file looks like this:
#
#     2024-03-01 08:00:05 ERROR db connection lost
#
# The fields are separated by spaces: the date, the time, the level,
# the name of the part of the service that wrote the entry,
# and then the words of the message.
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
    error-sources)
        # Task 1: print the name of each part of the service that logged an
        # ERROR entry, one name per line, in alphabetical order, with no repeats.
        # "$1" is the log file.

        ;;

    common-level)
        # Task 2: print the level that is used by the most entries.
        # "$1" is the log file.

        ;;

    recent-errors)
        # Task 3: print the source and message of the last ERROR entries.
        # "$1" is the log file, and "$2" is how many entries to print.

        ;;

    alert)
        # Task 4: if the log file has any CRITICAL entry, print
        # "page the on-call engineer". Otherwise, print nothing.
        # In both cases, the script must exit with status 0.
        # "$1" is the log file.

        ;;

    check)
        # Task 5: if the log file has any ERROR or CRITICAL entry, print
        # "problems found" and exit with status 1.
        # Otherwise, print nothing and exit with status 0.
        # "$1" is the log file.

        ;;
esac
