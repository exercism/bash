#!/usr/bin/env bash

# This script helps you sort out the photos from your holiday.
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
    title)
        # Task 1: print the file name, without directories and extension.
        # "$1" is the path of a photo.

        ;;

    tidy)
        # Task 2: print the tidied up file name.
        # "$1" is a file name.

        ;;

    taken)
        # Task 3: print the date on which the photo was taken.
        # "$1" is a file name made by the camera.

        ;;

    caption)
        # Task 4: print a caption for the photo.
        # "$1" is the place and "$2" is the year. Both are optional.

        ;;

    untag)
        # Task 5: print the file name without the tag at its start.
        # "$1" is the tag, and "$2" is the file name.

        ;;

    store)
        # Task 6: print the path of the photo in an album.
        # "$1" is the album and "$2" is the file name.

        ;;
esac
