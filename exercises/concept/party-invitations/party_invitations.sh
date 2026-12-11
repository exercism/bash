#!/usr/bin/env bash

# This script helps you send out invitations to a party.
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
#
# Remember: the line that ends a here document must not be indented.

task=$1
shift

case $task in
    poster)
        # Task 1: print the poster.

        ;;

    invite)
        # Task 2: print a personal invitation.
        # "$1" is the guest, "$2" is the host, and "$3" is the time.

        ;;

    template)
        # Task 3: print the reply template, without expanding anything.

        ;;

    directions)
        # Task 4: write the directions to a file.
        # "$1" is the file, "$2" is the guest, and "$3" is the address.

        ;;

    cheer)
        # Task 5: print a reply in uppercase, using a here string.
        # "$1" is the reply.

        ;;
esac
