#!/usr/bin/env bash

# This script helps you keep the logbook of a lighthouse.
#
# The first argument names the task to perform.
# The remaining arguments are the data for that task.
#
# The `case` command below runs the code for the requested task.
# The `shift` command removes arguments from the front of the list,
# so that "$1" is the first of the arguments that are left.
#
# Add your code below each task comment.
# Keep the other lines as they are.

task=$1
shift

# The next line stops shellcheck warning about variables you have not used yet.
# shellcheck disable=SC2034
case $task in
    new-day)
        # Task 1: start a new logbook, replacing any old one.
        # "$1" is the logbook file, and "$2" is the date.

        ;;

    record)
        # Task 2: add an entry to the end of the logbook.
        # "$1" is the logbook file, and "$2" is the entry.

        ;;

    broadcast)
        # Task 3: write the text of the logbook in uppercase to another file.
        # "$1" is the logbook file, and "$2" is the broadcast file.

        ;;

    collect)
        report=$1
        faults=$2
        shift 2
        # Task 4: write the contents of the station files to the report file,
        # and add any error messages to the end of the faults file.
        # "$@" is the list of station files.

        ;;

    inspect)
        transcript=$1
        shift
        # Task 5: run a command, and write both its output and its error
        # messages to the transcript file.
        # "$@" is the command and its arguments.

        ;;

    quiet)
        # Task 6: run a command, and throw away its error messages.
        # "$@" is the command and its arguments.

        ;;

    alarm)
        # Task 7: print an alarm message to standard error.
        # "$1" is the message.

        ;;
esac
