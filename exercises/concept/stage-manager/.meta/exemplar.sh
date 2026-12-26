#!/usr/bin/env bash

check() {
    local name=$1

    if printenv "$name" > /dev/null; then
        echo "$name: exported"
    else
        echo "$name: not exported"
    fi
}

announce() {
    export SHOW=$1
    shift
    "$@"
}

cue() {
    local name=$1
    shift
    CUE=$name "$@"
    echo "after: ${CUE:-none}"
}

private() {
    export -n BUDGET
    "$@"
    echo "budget: ${BUDGET:-none}"
}

load() {
    local file=$1
    shift
    # shellcheck source=/dev/null
    source "$file"
    export THEATRE SEATS
    "$@"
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
