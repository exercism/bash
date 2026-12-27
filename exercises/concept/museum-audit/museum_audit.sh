#!/usr/bin/env bash

# Usage: bash museum_audit.sh <command> [args...]
#
# Commands:
#   label PATH                Print "GALLERY: ITEM" for the path of an exhibit
#   check COMMAND [ARG...]    Run a command and report whether it succeeded
#   problems COMMAND [ARG...] Run a command and report only its error messages
#   missing CATALOGUE SHELF   Print the items in CATALOGUE that are not in SHELF
#   duplicates SHELF          Report the items listed more than once in SHELF

label() {
    # "$1" is the path of an exhibit.
    :
}

check() {
    # "$@" is the command to run, along with its arguments.
    :
}

problems() {
    # "$@" is the command to run, along with its arguments.
    :
}

missing() {
    # "$1" is the catalogue file, "$2" is the shelf file.
    :
}

duplicates() {
    # "$1" is the shelf file.
    :
}

main() {
    local command=$1
    shift

    case $command in
        label | check | problems | missing | duplicates)
            "$command" "$@"
            ;;
        *)
            echo "unknown command: $command" >&2
            return 1
            ;;
    esac
}

main "$@"
