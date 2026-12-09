#!/usr/bin/env bash

task=$1
shift

case $task in
    poster)
        cat << END_POSTER
*****************************
*     YOU ARE INVITED!      *
*                           *
*    Cake, games and fun    *
*****************************
END_POSTER
        ;;

    invite)
        cat << END_INVITATION
Dear $1,

Please come to $2's party.
It starts at $3.

See you there!
END_INVITATION
        ;;

    template)
        cat << 'END_TEMPLATE'
Name: $guest
Number of people: $((adults + children))
Reply sent: $(date)
I can spend up to $20 on a present.
END_TEMPLATE
        ;;

    directions)
        cat << END_DIRECTIONS > "$1"
Directions for $2

Go to $3.
Look for the balloons on the gate.
END_DIRECTIONS
        ;;

    cheer)
        tr '[:lower:]' '[:upper:]' <<< "$1"
        ;;
esac
