#!/usr/bin/env bash

# Usage: bash stage_manager.sh <command> [args...]
#
# Commands:
#   check NAME                Report whether the variable NAME is exported
#   announce TITLE COMMAND... Run a command that can see the title of the show
#   cue NAME COMMAND...       Give one command the name of the cue
#   private COMMAND...        Run a command without showing it the budget
#   load FILE COMMAND...      Run a command with the theatre's settings

check() {
    # "$1" is the name of a variable.
    :
}

announce() {
    # "$1" is the title, the rest is the command to run.
    :
}

cue() {
    # "$1" is the name of the cue, the rest is the command to run.
    :
}

private() {
    # "$@" is the command to run.
    :
}

load() {
    # "$1" is the settings file, the rest is the command to run.
    :
}

main() {
    local command=$1
    shift

    case $command in
        check | announce | cue | private | load)
            "$command" "$@"
            ;;
        *)
            echo "unknown command: $command" >&2
            return 1
            ;;
    esac
}

main "$@"
